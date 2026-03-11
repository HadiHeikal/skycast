import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycast/cubits/get_weather_cubit/get_weather_status.dart';
import 'package:skycast/models/weather_model.dart';
import 'package:skycast/services/get_weather_service.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit() : super(WeatherInitialState());

  // Hold the latest weather data internally and expose it via a getter.
  WeatherModel? _weatherModel;
  WeatherModel? get weatherModel => _weatherModel;

  // Fetch weather data for a given city.
  Future<void> getWeather({required String cityName}) async {
    emit(WeatherInitialState());
    try {
      _weatherModel = await WeatherService(
        dio: Dio(),
      ).getCurrentWeather(cityName);
      emit(WeatherLoadedState(weatherModel: _weatherModel!));
    } catch (e) {
      emit(WeatherErrorState(message: e.toString()));
    }
  }
}

