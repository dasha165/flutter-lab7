import 'package:url_launcher/url_launcher.dart';

class UrlService {
  static Future<void> openWeatherWebsite() async {
    final url = Uri.parse('https://yandex.ru/pogoda/chita');
    final result = await launchUrl(url, mode: LaunchMode.externalApplication);
    if (!result) {
      print('Не удалось открыть ссылку');
    }
  }
}