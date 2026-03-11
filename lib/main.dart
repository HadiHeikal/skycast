import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycast/cubits/get_weather_cubit/get_weather_status.dart';
import 'package:skycast/views/home_page.dart';
import 'cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:skycast/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: Builder(
        builder: (context) => BlocBuilder<GetWeatherCubit, WeatherState>(
          builder: (context, state) {
            return MaterialApp(
              title: 'SkyCast',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.buildTheme(state),
              home: const WeatherHomePage(),
            );
          },
        ),
      ),
    );
  }
}