import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherRepository {
  final _cities = [
    {"name": "Amsterdam", "lat": 52.3676, "lon": 4.9041},
    {"name": "London", "lat": 51.5072, "lon": -0.1276},
    {"name": "New York", "lat": 40.7128, "lon": -74.0060},
    {"name": "Tokyo", "lat": 35.6762, "lon": 139.6503},
    {"name": "Tashkent", "lat": 41.2995, "lon": 69.2401},
    {"name": "Paris", "lat": 48.8566, "lon": 2.3522},
  ];

  Future<Weather> fetchWeather() async {
    final random = Random();
    final city = _cities[random.nextInt(_cities.length)];

    final url =
        'https://api.open-meteo.com/v1/forecast?latitude=${city["lat"]}&longitude=${city["lon"]}&current_weather=true';

    final res = await http.get(Uri.parse(url));
    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final cw = data['current_weather'];
      return Weather(
        city: city["name"] as String,
        temperature: cw['temperature'].toDouble(),
        condition: cw['weathercode'].toString(),
      );
    } else {
      throw Exception("Failed to load weather");
    }
  }
}
