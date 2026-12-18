import 'package:material_ui/material_ui.dart';
import '../../services/weather_service.dart';

class CalcScreen extends StatefulWidget {
  @override
  State<CalcScreen> createState() => _CalcScreenState();
}

class _CalcScreenState extends State<CalcScreen> {
  final _latController = TextEditingController(text: '52.0340');
  final _lngController = TextEditingController(text: '113.4994');
  String _result = '';
  bool _loading = false;

  Future<void> _calculate() async {
    setState(() {
      _loading = true;
      _result = '';
    });
    try {
      final lat = double.parse(_latController.text);
      final lng = double.parse(_lngController.text);
      final weather = await WeatherService().getSunTimes(lat: lat, lng: lng);

      // Переводим длину дня из секунд в часы и минуты
      final seconds = int.tryParse(weather.dayLength) ?? 0;
      final hours = seconds ~/ 3600;
      final minutes = (seconds % 3600) ~/ 60;

      // Переводим UTC в местное время Читы (UTC+9)
      final sunrise = DateTime.parse(weather.sunrise).add(Duration(hours: 9));
      final sunset = DateTime.parse(weather.sunset).add(Duration(hours: 9));

      String formatTime(DateTime dt) {
        return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
      }

      setState(() {
        _result =
            'Восход: ${formatTime(sunrise)}\nЗакат: ${formatTime(sunset)}\nДлина дня: $hours ч $minutes мин';
      });
    } catch (e) {
      setState(() {
        _result = 'Ошибка: $e';
      });
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Расчет продолжительности дня'),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Icon(Icons.calculate, size: 50, color: Colors.deepOrange),
                    SizedBox(height: 16),
                    Text('Введите координаты для расчета:',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    SizedBox(height: 16),
                    TextField(
                      controller: _latController,
                      decoration: InputDecoration(
                        labelText: 'Широта (lat)',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.public),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 12),
                    TextField(
                      controller: _lngController,
                      decoration: InputDecoration(
                        labelText: 'Долгота (lng)',
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.map),
                      ),
                      keyboardType: TextInputType.number,
                    ),
                    SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _loading ? null : _calculate,
                        icon: _loading
                            ? SizedBox(
                                width: 16,
                                height: 16,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2, color: Colors.white),
                              )
                            : Icon(Icons.calculate),
                        label: Text('Рассчитать'),
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
            if (_result.isNotEmpty)
              Card(
                color: Colors.deepOrange.shade50,
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(_result, style: TextStyle(fontSize: 16)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}