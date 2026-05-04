import 'package:flutter/material.dart';

class WeatherModel {
  DateTime date;
  double temp;
  String weatherStateName;
  int humidity;
  double visibility;
  String country;

  WeatherModel({
    required this.date,
    required this.temp,
    required this.weatherStateName,
    required this.humidity,
    required this.visibility,
    required this.country,
  });

  factory WeatherModel.fromJson(dynamic data) {
    return WeatherModel(
      date: DateTime.parse(data['location']['localtime']),
      temp: data['current']['temp_c'],
      weatherStateName: data['current']['condition']['text'],
      humidity: data['current']['humidity'],
      visibility: data['current']['vis_km'],
      country: data['location']['country'],
    );
  }

  String getImage() {
    if (weatherStateName == 'Clear' || weatherStateName == 'Light Cloud') {
      return 'assets/images/clear.png';
    } else if (weatherStateName == 'Sleet' ||
        weatherStateName == 'Snow' ||
        weatherStateName == "Hail") {
      return 'assets/images/snow.png';
    } else if (weatherStateName == 'Heavy Cloud' ||
        weatherStateName == 'Cloudy') {
      return 'assets/images/cloudy.png';
    } else if (weatherStateName == 'Light Rain' ||
        weatherStateName == 'Heavy Rain' ||
        weatherStateName == "Showers") {
      return 'assets/images/rainy.png';
    } else if (weatherStateName == "Thunderstorm" ||
        weatherStateName == 'Thunder') {
      return 'assets/images/thunderstorm.png';
    } else {
      return 'assets/images/clear.png';
    }
  }

  MaterialColor getThemeColor() {
    if (weatherStateName == 'Clear' || weatherStateName == 'Light Cloud') {
      return Colors.orange;
    } else if (weatherStateName == 'Sleet' ||
        weatherStateName == 'Snow' ||
        weatherStateName == "Hail") {
      return Colors.blue;
    } else if (weatherStateName == 'Heavy Cloud' ||
        weatherStateName == 'Cloudy') {
      return Colors.blueGrey;
    } else if (weatherStateName == 'Light Rain' ||
        weatherStateName == 'Heavy Rain' ||
        weatherStateName == "Showers" ||
        weatherStateName == 'Patchy rain nearby') {
      return Colors.blueGrey;
    } else if (weatherStateName == "Thunderstorm" ||
        weatherStateName == 'Thunder') {
      return Colors.blue;
    } else {
      return Colors.orange;
    }
  }
}
