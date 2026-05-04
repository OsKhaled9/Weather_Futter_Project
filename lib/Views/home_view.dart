import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_app/Providers/weather_provider.dart';
import 'package:weather_app/Views/search_view.dart';
import 'package:weather_app/Widgets/no_weather_body.dart';
import 'package:weather_app/Widgets/weather_info_body.dart';

class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherAsync = ref.watch(weatherProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather App"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SearchView()),
              );
            },
          ),
        ],
      ),
      body: weatherAsync.value == null
          ? const NoWeatherBody()
          : WeatherInfoBody(
              weatherAsync.value!,
              ref.read(weatherProvider.notifier).cityName!,
            ),
    );
  }
}
