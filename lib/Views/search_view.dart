import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../Providers/weather_provider.dart';

class SearchView extends ConsumerWidget {
  const SearchView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    String cityName = "";

    return Scaffold(
      appBar: AppBar(title: const Text("Search a City")),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Center(
          child: TextField(
            onChanged: (value) {
              cityName = value;
            },

            onSubmitted: (value) async {
              cityName = value;

              await ref.read(weatherProvider.notifier).fetchWeather(cityName);

              Navigator.pop(context);
            },

            decoration: InputDecoration(
              contentPadding: const EdgeInsets.symmetric(
                vertical: 32,
                horizontal: 24,
              ),
              labelText: "Search",
              hintText: "Enter a City",
              border: const OutlineInputBorder(),

              suffixIcon: IconButton(
                icon: const Icon(Icons.search),
                onPressed: () async {
                  if (cityName.isEmpty) return;

                  await ref
                      .read(weatherProvider.notifier)
                      .fetchWeather(cityName);

                  Navigator.pop(context);
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
