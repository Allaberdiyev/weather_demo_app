import 'package:flutter/material.dart';
import '../../data/models/weather.dart';
import '../../data/repositories/weather_repository.dart';
import '../../shared_ui/widgets/weather_card.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final repo = WeatherRepository();
  Weather? weather;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  Future<void> _loadWeather() async {
    setState(() {
      loading = true;
    });
    try {
      final w = await repo.fetchWeather();
      setState(() {
        weather = w;
      });
    } catch (e) {
    } finally {
      setState(() {
        loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal,
      body: Center(
        child: loading
            ? const CircularProgressIndicator()
            : (weather != null
                  ? WeatherCard(weather: weather!)
                  : const Text("Error")),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _loadWeather,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
