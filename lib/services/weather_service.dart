import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';

class WeatherService {
  static const String _sunUrl = 'https://api.sunrise-sunset.org/json';
  static const String _weatherUrl = 'https://api.open-meteo.com/v1/forecast';

  Future<WeatherData> getSunTimes({
    required double lat,
    required double lng,
    String? date,
  }) async {
    final sunParams = {
      'lat': lat.toString(),
      'lng': lng.toString(),
      'formatted': '0',
      if (date != null) 'date': date,
    };
    final sunUri = Uri.parse(_sunUrl).replace(queryParameters: sunParams);
    final sunResponse = await http.get(sunUri);

    final weatherParams = {
      'latitude': lat.toString(),
      'longitude': lng.toString(),
      'current': 'temperature_2m,relative_humidity_2m,wind_speed_10m,weather_code',
    };
    final weatherUri =
        Uri.parse(_weatherUrl).replace(queryParameters: weatherParams);
    final weatherResponse = await http.get(weatherUri);

    if (sunResponse.statusCode == 200 && weatherResponse.statusCode == 200) {
      final sunJson = jsonDecode(sunResponse.body);
      final weatherJson = jsonDecode(weatherResponse.body);
      return WeatherData.fromJson(
          sunJson, weatherJson, lat, lng, date ?? 'today');
    } else {
      throw Exception('Ошибка загрузки');
    }
  }
}