import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import '../../../services/weather_service.dart';
import '../../../models/weather_model.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeLoadingState());

  final WeatherService _service = WeatherService();
  final Box _historyBox = Hive.box('weather_history');

  Future<void> loadWeather({double lat = 52.0340, double lng = 113.4994}) async {
    emit(HomeLoadingState());
    try {
      final weather = await _service.getSunTimes(lat: lat, lng: lng);
      await _saveToHistory(weather);
      final history = _loadHistory();
      emit(HomeLoadedState(weather: weather, history: history));
    } catch (e) {
      emit(HomeErrorState(message: e.toString()));
    }
  }

  Future<void> _saveToHistory(WeatherData weather) async {
    final List<dynamic> raw = _historyBox.get('history', defaultValue: []);
    final list = raw.map((e) => Map<String, dynamic>.from(e)).toList();
    list.add(weather.toMap());
    await _historyBox.put('history', list);
  }

  List<WeatherData> _loadHistory() {
    final List<dynamic> raw = _historyBox.get('history', defaultValue: []);
    return raw.map((e) {
      final m = Map<String, dynamic>.from(e);
      return WeatherData(
        sunrise: m['sunrise'] ?? '',
        sunset: m['sunset'] ?? '',
        dayLength: m['dayLength'] ?? '',
        date: m['date'] ?? '',
        lat: (m['lat'] ?? 0).toDouble(),
        lng: (m['lng'] ?? 0).toDouble(),
        temperature: (m['temperature'] ?? 0).toDouble(),
        humidity: (m['humidity'] ?? 0).toDouble(),
        windSpeed: (m['windSpeed'] ?? 0).toDouble(),
        weatherCode: m['weatherCode'] ?? 0,
      );
    }).toList();
  }
}