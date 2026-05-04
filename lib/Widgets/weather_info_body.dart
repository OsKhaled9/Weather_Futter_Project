import 'package:flutter/material.dart';
import '../Models/weather_model.dart';

class WeatherInfoBody extends StatelessWidget {
  final WeatherModel weather;
  final String cityName;

  const WeatherInfoBody(this.weather, this.cityName, {super.key});

  String formatTime(DateTime date) {
    return "${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}";
  }

  @override
  Widget build(BuildContext context) {
    final themeColor = weather.getThemeColor();

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [themeColor, themeColor[300]!, themeColor[100]!],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),

      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 🏙️ المدينة + الوقت
              Column(
                children: [
                  Text(
                    "$cityName, ${weather.country}",
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Updated at ${formatTime(weather.date)}",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // 🌤️ صورة + درجة الحرارة
              Column(
                children: [
                  Image.asset(
                    weather.getImage(), // 🔥 نفس مشروعك
                    width: 120,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "${weather.temp.toInt()}°",
                    style: const TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    weather.weatherStateName,
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),

              const Spacer(),

              // 📦 كارد المعلومات
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 16,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _infoItem(
                      icon: Icons.water_drop,
                      title: "Humidity",
                      value: "${weather.humidity}%",
                    ),
                    _divider(),
                    _infoItem(
                      icon: Icons.visibility,
                      title: "Visibility",
                      value: "${weather.visibility} km",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoItem({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Column(
      children: [
        Icon(icon, size: 28, color: Colors.grey.shade700),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontSize: 14)),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _divider() {
    return Container(height: 40, width: 1, color: Colors.grey.shade300);
  }
}
