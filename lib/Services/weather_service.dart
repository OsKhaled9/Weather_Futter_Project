import 'dart:convert';
import 'package:http/http.dart' as http;
import '../Models/weather_model.dart';

class WeatherService {
  String baseUrl = 'http://api.weatherapi.com/v1';
  String apiKey = '1f3dc1ea2d224870bec33931262904';

  Future<WeatherModel?> getWeather(String cityName) async {
    try {
      final url = Uri.parse('$baseUrl/current.json?key=$apiKey&q=$cityName');

      http.Response response = await http.get(url);

      Map<String, dynamic> data = jsonDecode(response.body);

      return WeatherModel.fromJson(data);
    } catch (e) {
      return null;
    }
  }
}
