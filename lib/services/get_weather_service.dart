import 'package:skycast/models/weather_model.dart';
import 'package:dio/dio.dart';

class WeatherService {
  final Dio dio;
  // Base URL and API key for the weather API
  // You should replace these with your actual API endpoint and key
  final String baseurl = 'https://api.weatherapi.com/v1';
  final String apiKey = '5e665db9ab214190888191419260203';
  WeatherService({required this.dio});
  // Get current weather data for a specific city

  Future<WeatherModel> getCurrentWeather(String city) async {
    try {
      if (city.isEmpty) {
        throw Exception('City name cannot be empty');
      }

      final Response response = await dio.get(
        '$baseurl/forecast.json?key=$apiKey&q=$city&days=14',
      );

      // لو عايز تفحص الـ status code (optional):
      if (response.statusCode == 200) {
        return WeatherModel.fromJson(response.data);
      } else {
        throw Exception('Unexpected status code: ${response.statusCode}');
      }
    } on DioException catch (e) {
      // هنا بتمسك كل أخطاء Dio
      final errorMessage = switch (e.type) {
        DioExceptionType.connectionTimeout => 'Connection timeout',
        DioExceptionType.receiveTimeout => 'Receive timeout',
        DioExceptionType.badResponse =>
          'Server error: ${e.response?.statusCode}',
        DioExceptionType.connectionError => 'No internet connection',
        _ => 'Failed to load weather data: ${e.message}',
      };
      throw Exception(errorMessage);
    } catch (e) {
      // أي خطأ تاني (مثلاً في الـ JSON parsing)
      throw Exception('Unexpected error: $e');
    }
  }
}
