import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../Models/weather_model.dart';
import '../Services/weather_service.dart';

final weatherProvider = AsyncNotifierProvider<WeatherNotifier, WeatherModel?>(
  WeatherNotifier.new,
);

class WeatherNotifier extends AsyncNotifier<WeatherModel?> {
  final service = WeatherService();
  String? cityName;

  @override
  Future<WeatherModel?> build() async {
    return null;
  }

  Future<void> fetchWeather(String city) async {
    state = const AsyncLoading();

    final weather = await service.getWeather(city);

    cityName = city;
    state = AsyncData(weather);
  }
}
