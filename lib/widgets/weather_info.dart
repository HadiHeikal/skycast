import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycast/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:skycast/cubits/get_weather_cubit/get_weather_status.dart';

class GetWeatherInfo extends StatelessWidget {
  const GetWeatherInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetWeatherCubit, WeatherState>(
      builder: (context, state) {
        if (state is WeatherLoadedState) {
          final weatherModel = state.weatherModel;
          return Column(
            children: [
              Center(
                child: Column(
                  children: [
                    Text(
                      weatherModel.cityName,
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Updated at: ${weatherModel.date.hour}:${weatherModel.date.minute.toString().padLeft(2, '0')}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // some weather APIs return icon urls starting with "//" so we
                  // add the protocol only when necessary, and guard against null
                  // values with a placeholder.
                  Image.network(
                    weatherModel.imageUrl != null
                        ? (weatherModel.imageUrl!.startsWith('//')
                              ? 'https:${weatherModel.imageUrl}'
                              : weatherModel.imageUrl!)
                        : 'https://via.placeholder.com/100',
                    width: 100,
                    height: 100,
                  ),

                  Text(
                    '18°',
                    style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
                  ),

                  Column(
                    children: [
                      Text(
                        'max temp: ${weatherModel.maxTemperature.round()}°',
                        style: TextStyle(fontSize: 16),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'min temp: ${weatherModel.minTemperature.round()}°',
                        style: TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ],
              ),
              Center(
                child: Text(
                  weatherModel.weatherCondition,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          );
        } else if (state is WeatherErrorState) {
          return Center(
            child: Text('Error loading weather:\n${state.message}'),
          );
        }

        // initial/loading
        return const SizedBox.shrink();
      },
    );
  }
}

