import 'package:flutter/material.dart';
import '../../data/models/weather.dart';

class WeatherCard extends StatelessWidget {
  final Weather weather;
  const WeatherCard({super.key, required this.weather});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              weather.city,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              "${weather.temperature} °C",
              style: const TextStyle(fontSize: 32),
            ),
            const SizedBox(height: 12),
            Text("Code: ${weather.condition}"),
          ],
        ),
      ),
    );
  }
}
