class WeatherData {
  final String sunrise;
  final String sunset;
  final String dayLength;
  final String date;
  final double lat;
  final double lng;
  final double temperature;
  final double humidity;
  final double windSpeed;
  final int weatherCode;

  WeatherData({
    required this.sunrise,
    required this.sunset,
    required this.dayLength,
    required this.date,
    required this.lat,
    required this.lng,
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
    required this.weatherCode,
  });

  factory WeatherData.fromJson(
      Map<String, dynamic> sunJson,
      Map<String, dynamic> weatherJson,
      double lat,
      double lng,
      String date) {
    final sun = sunJson['results'];
    final current = weatherJson['current'];
    return WeatherData(
      sunrise: sun['sunrise'] ?? '',
      sunset: sun['sunset'] ?? '',
      dayLength: sun['day_length']?.toString() ?? '',
      date: date,
      lat: lat,
      lng: lng,
      temperature: (current['temperature_2m'] ?? 0).toDouble(),
      humidity: (current['relative_humidity_2m'] ?? 0).toDouble(),
      windSpeed: (current['wind_speed_10m'] ?? 0).toDouble(),
      weatherCode: current['weather_code'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'sunrise': sunrise,
      'sunset': sunset,
      'dayLength': dayLength,
      'date': date,
      'lat': lat,
      'lng': lng,
      'temperature': temperature,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'weatherCode': weatherCode,
    };
  }

  String get weatherDescription {
    const codes = {
      0: 'Ясно',
      1: 'Преимущественно ясно',
      2: 'Переменная облачность',
      3: 'Пасмурно',
      45: 'Туман',
      48: 'Иней',
      51: 'Морось',
      61: 'Дождь',
      71: 'Снег',
      80: 'Ливень',
      95: 'Гроза',
    };
    return codes[weatherCode] ?? 'Погода';
  }

  String get weatherIcon {
    if (weatherCode == 0) return '☀️';
    if (weatherCode <= 3) return '⛅';
    if (weatherCode >= 45 && weatherCode <= 48) return '🌫️';
    if (weatherCode >= 51 && weatherCode <= 67) return '🌧️';
    if (weatherCode >= 71 && weatherCode <= 77) return '❄️';
    if (weatherCode >= 80 && weatherCode <= 82) return '🌦️';
    if (weatherCode >= 95) return '⛈️';
    return '🌤️';
  }
}