import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycast/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:skycast/theme/app_theme.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: AppTheme.backgroundGradient(
            Theme.of(context).colorScheme,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search for a city...',
                      // other properties (filled, border, colors) come from the theme
                      suffixIcon: Icon(
                        Icons.search_rounded,
                        color: Theme.of(context).colorScheme.onSurface.withAlpha(
                              (0.7 * 255).round(),
                            ),
                      ),
                    ),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),

                    onSubmitted: (value) async {
                      // Fetch weather data for the entered city and navigate back to the home page
                      BlocProvider.of<GetWeatherCubit>(
                        context,
                      ).getWeather(cityName: value);
                      Navigator.pop(context);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
