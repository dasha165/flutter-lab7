import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'cubit/home_cubit.dart';
import 'cubit/home_state.dart';
import '../developer_screen/developer_screen.dart';
import '../calc_screen/calc_screen.dart';
import '../../services/url_service.dart';
import '../camera_screen/camera_screen.dart';
import '../gallery_screen/gallery_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Погода — Чита'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(Icons.person),
            tooltip: 'О разработчике',
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => DeveloperScreen()));
            },
          ),
          IconButton(
            icon: Icon(Icons.calculate),
            tooltip: 'Расчеты',
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => CalcScreen()));
            },
            
          ),
          IconButton(
            icon: Icon(Icons.camera_alt),
            tooltip: 'Сфотографировать небо',
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => CameraScreen()));
            },
          ),
          IconButton(
            icon: Icon(Icons.photo_library),
            tooltip: 'Мои фото',
            onPressed: () {
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => GalleryScreen()));
            },
          ),
        ],
      ),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoadingState) {
            return Center(child: CircularProgressIndicator());
          }
          if (state is HomeErrorState) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.error_outline, size: 60, color: Colors.red),
                    SizedBox(height: 16),
                    Text('Ошибка: ${state.message}',
                        textAlign: TextAlign.center),
                  ],
                ),
              ),
            );
          }
          if (state is HomeLoadedState) {
            return ListView(
              padding: EdgeInsets.all(16),
              children: [
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.orange.shade400,
                        Colors.deepOrange.shade300
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${state.weather.temperature.toStringAsFixed(1)}°C',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 42,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 4),
                      Text(
                        state.weather.weatherDescription,
                        style: TextStyle(color: Colors.white70, fontSize: 18),
                      ),
                      SizedBox(height: 20),
                      _buildInfoRow(Icons.water_drop, 'Влажность',
                          '${state.weather.humidity.toStringAsFixed(0)}%'),
                      SizedBox(height: 12),
                      _buildInfoRow(Icons.air, 'Ветер',
                          '${state.weather.windSpeed.toStringAsFixed(1)} м/с'),
                      SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            context.read<HomeCubit>().loadWeather();
                          },
                          icon: Icon(Icons.refresh),
                          label: Text('Обновить'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.deepOrange,
                            padding: EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => UrlService.openWeatherWebsite(),
                          icon: Icon(Icons.open_in_browser,
                              color: Colors.white),
                          label: Text('Открыть сайт с прогнозом',
                              style: TextStyle(color: Colors.white)),
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: Colors.white),
                            padding: EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 24),
                Text('История запросов:',
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                ...state.history.reversed.take(5).map((w) => Card(
                      elevation: 2,
                      margin: EdgeInsets.symmetric(vertical: 4),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.orange.shade100,
                          child: Icon(Icons.history, color: Colors.orange),
                        ),
                        title: Text('${w.date}'),
                        subtitle: Text(
                            '${w.temperature.toStringAsFixed(1)}°C, ${w.weatherDescription}'),
                      ),
                    )),
              ],
            );
          }
          return Container();
        },
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        SizedBox(width: 8),
        Text('$label:',
            style: TextStyle(color: Colors.white70, fontSize: 16)),
        Spacer(),
        Text(value,
            style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold)),
      ],
    );
  }
}