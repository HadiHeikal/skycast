import 'package:skycast/models/weather_model.dart';

// Cubit states for GetWeatherCubit.
class WeatherState {}

class WeatherInitialState extends WeatherState {}

class WeatherLoadedState extends WeatherState {
  final WeatherModel weatherModel;
  WeatherLoadedState({required this.weatherModel});
}

class WeatherErrorState extends WeatherState {
  // Optional error message describing what went wrong.
  final String message;

  WeatherErrorState({this.message = ''});
}

