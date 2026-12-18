import '../../../models/weather_model.dart';

abstract class HomeState {}

class HomeLoadingState extends HomeState {}

class HomeLoadedState extends HomeState {
  final WeatherData weather;
  final List<WeatherData> history;

  HomeLoadedState({required this.weather, required this.history});
}

class HomeErrorState extends HomeState {
  final String message;

  HomeErrorState({required this.message});
}