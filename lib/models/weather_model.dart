class WeatherModel {
  final String cityName;
  final DateTime date;
  final String? imageUrl;
  final double temperature;
  final double minTemperature;
  final double maxTemperature;
  final String weatherCondition;

  WeatherModel({
    required this.cityName,
    required this.date,
    required this.imageUrl,
    required this.temperature,
    required this.minTemperature,
    required this.maxTemperature,
    required this.weatherCondition,
  });

  // Factory constructor to create a WeatherModel from JSON data.
  // This assumes the JSON structure matches the expected format from the weather API.
  // You may need to adjust the keys based on the actual API response.
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['location']['name'],
      date: DateTime.parse(json['current']['last_updated']),
      imageUrl: json['forecast']['forecastday'][0]['day']['condition']['icon'],
      temperature: json['forecast']['forecastday'][0]['day']['avgtemp_c'],
      minTemperature: json['forecast']['forecastday'][0]['day']['mintemp_c'],
      maxTemperature: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
      weatherCondition:
          json['forecast']['forecastday'][0]['day']['condition']['text'],
    );
  }
}

