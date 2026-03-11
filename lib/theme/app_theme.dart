import 'package:flutter/material.dart';
import 'package:skycast/cubits/get_weather_cubit/get_weather_status.dart';

/// Central place to build the app Theme based on the current weather state.
class AppTheme {
  const AppTheme._();

  // Fallback seed color used before we have real weather data.
  static const Color _defaultSeedColor = Color(0xFF1D4ED8);

  /// Build a `ThemeData` instance that reacts to the current [WeatherState].
  static ThemeData buildTheme(WeatherState state) {
    final Color seed = _seedColorFromState(state);

    final ColorScheme scheme = ColorScheme.fromSeed(
      seedColor: seed,
      brightness: Brightness.dark,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      // In Material 3, prefer surface-based backgrounds over the deprecated
      // background color property on ColorScheme.
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: scheme.onSurface,
        centerTitle: true,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        // Slightly translucent surface using alpha channel instead of withOpacity.
        fillColor: scheme.surface.withAlpha((0.08 * 255).round()),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        // Derive hint color from onSurface with reduced alpha.
        hintStyle: TextStyle(
          color: scheme.onSurface.withAlpha((0.6 * 255).round()),
        ),
      ),
    );
  }

  /// Standard app background gradient derived from the active [ColorScheme].
  static LinearGradient backgroundGradient(ColorScheme scheme) {
    return LinearGradient(
      colors: [
        scheme.primary,
        scheme.primaryContainer,
      ],
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
    );
  }

  // Choose a seed color for the current state.
  static Color _seedColorFromState(WeatherState state) {
    if (state is WeatherLoadedState) {
      return _colorForCondition(state.weatherModel.weatherCondition);
    }
    return _defaultSeedColor;
  }

  // Map backend weather condition text to a representative color.
  static Color _colorForCondition(String weatherCondition) {
    final normalized = weatherCondition.toLowerCase();
    switch (normalized) {
      case 'sunny': // code 1000
        // Bright warm yellow for clear, sunny skies.
        return const Color(0xFFFFC107);
      case 'partly cloudy': // code 1003
      case 'cloudy': // code 1006
      case 'overcast': // code 1009
        // Soft desaturated blue for cloudy conditions.
        return const Color(0xFF60A5FA);
      case 'mist': // code 1030
      case 'fog': // code 1135
      case 'freezing fog': // code 1147
        // Neutral gray for low-visibility conditions.
        return const Color(0xFF9CA3AF);
      case 'patchy rain possible': // code 1063
      case 'light rain': // code 1183
      case 'moderate rain': // code 1189
      case 'heavy rain': // code 1195
      case 'patchy light rain': // code 1180
      case 'moderate rain at times': // code 1186
      case 'heavy rain at times': // code 1192
      case 'light rain shower': // code 1240
      case 'moderate or heavy rain shower': // code 1243
      case 'torrential rain shower': // code 1246
      case 'patchy light rain with thunder': // code 1273
      case 'moderate or heavy rain with thunder': // code 1276
        // Vivid blue for rainy conditions.
        return const Color(0xFF0EA5E9);
      case 'patchy snow possible': // code 1066
      case 'light snow': // code 1213
      case 'moderate snow': // code 1219
      case 'heavy snow': // code 1225
      case 'patchy light snow': // code 1210
      case 'patchy moderate snow': // code 1216
      case 'patchy heavy snow': // code 1222
      case 'light snow showers': // code 1255
      case 'moderate or heavy snow showers': // code 1258
      case 'patchy light snow with thunder': // code 1279
      case 'moderate or heavy snow with thunder': // code 1282
        // Cool, light blue for snowy scenes.
        return const Color(0xFF93C5FD);
      case 'patchy sleet possible': // code 1069
      case 'light sleet': // code 1204
      case 'moderate or heavy sleet': // code 1207
      case 'light sleet showers': // code 1249
      case 'moderate or heavy sleet showers': // code 1252
        // Deeper indigo for icy/sleet conditions.
        return const Color(0xFF6366F1);
      case 'patchy freezing drizzle possible': // code 1072
      case 'freezing drizzle': // code 1168
      case 'heavy freezing drizzle': // code 1171
      case 'light freezing rain': // code 1198
      case 'moderate or heavy freezing rain': // code 1201
      case 'light showers of ice pellets': // code 1261
      case 'moderate or heavy showers of ice pellets': // code 1264
      case 'ice pellets': // code 1237
        // Teal accent for freezing drizzle and ice pellets.
        return const Color(0xFF14B8A6);
      case 'thundery outbreaks possible': // code 1087
        // Strong orange for stormy, thundery conditions.
        return const Color(0xFFF97316);
      case 'blowing snow': // code 1114
      case 'blizzard': // code 1117
        // Dark blue for harsh snowstorms.
        return const Color(0xFF1D4ED8);
      case 'patchy light drizzle': // code 1150
      case 'light drizzle': // code 1153
        // Lighter blue for drizzle.
        return const Color(0xFF38BDF8);
      default:
        debugPrint('unmapped weather condition: "$weatherCondition"');
        // Vivid violet fallback for any unmapped condition.
        return const Color(0xFF7C3AED);
    }
  }
}

