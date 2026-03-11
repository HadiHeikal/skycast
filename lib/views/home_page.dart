import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skycast/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:skycast/cubits/get_weather_cubit/get_weather_status.dart';
import 'package:skycast/theme/app_theme.dart';
import 'package:skycast/views/search_view.dart';
import 'package:skycast/widgets/weather_info.dart';
import 'package:skycast/widgets/no_weather_data.dart';

class WeatherHomePage extends StatelessWidget {
  const WeatherHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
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
                // header row shows current city and date; rebuild when weather state changes
                BlocBuilder<GetWeatherCubit, WeatherState>(
                  builder: (context, state) {
                    // default placeholders
                    String cityText = 'Cairo, Egypt';
                    String dateText = 'Today, Mon 2 Mar';
                    if (state is WeatherLoadedState) {
                      cityText = state.weatherModel.cityName;
                      final dt = state.weatherModel.date;
                      // simple formatting: weekday and day/month
                      const weekdays = [
                        '',
                        'Mon',
                        'Tue',
                        'Wed',
                        'Thu',
                        'Fri',
                        'Sat',
                        'Sun',
                      ];
                      const months = [
                        '',
                        'Jan',
                        'Feb',
                        'Mar',
                        'Apr',
                        'May',
                        'Jun',
                        'Jul',
                        'Aug',
                        'Sep',
                        'Oct',
                        'Nov',
                        'Dec',
                      ];
                      final weekday = weekdays[dt.weekday];
                      final month = months[dt.month];
                      dateText = 'Today, $weekday ${dt.day} $month';
                    }

                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.location_on_rounded,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(width: 8),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  cityText,
                                  style: TextStyle(
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onPrimary,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  dateText,
                                  style: TextStyle(
                                    // Use a secondary/on-variant color instead of manual opacity.
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onPrimaryContainer,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return SearchView();
                                },
                              ),
                            );
                          },
                          icon: Icon(
                            Icons.search_rounded,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 200),
                // BlocBuilder to listen to the GetWeatherCubit and display weather information or no data message
                BlocBuilder<GetWeatherCubit, WeatherState>(
                  builder: (context, state) {
                    if (state is WeatherInitialState) {
                      return NoWeatherData();
                    } else if (state is WeatherLoadedState) {
                      return GetWeatherInfo();
                    } else {
                      return Text('OPPs something went wrong');
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
