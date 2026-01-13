import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../services/weather_services.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({Key? key}) : super(key: key);

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  final TextEditingController _cityController = TextEditingController();
  late Future<Weather> weatherFuture;

  @override
  void initState() {
    super.initState();
    weatherFuture = WeatherServices.getWeather('Manila');
  }

  void _searchWeather() {
    final String city = _cityController.text.trim();
    if (city.isEmpty) return;
    setState(() {
      weatherFuture = WeatherServices.getWeather(city);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // Para isagad ang background sa taas
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF08203E), // Deep Blue
              Color(0xFF557C93), // Light Steel Blue
            ],
          ),
        ),
        child: SafeArea(
          bottom: false, // Isagad hanggang baba kung kailangan
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                const SizedBox(height: 20),

                // 1. Modern Search Bar (Isinagad ang style)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: Colors.white.withOpacity(0.2)),
                  ),
                  child: TextField(
                    controller: _cityController,
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      hintText: 'Search city...',
                      hintStyle: TextStyle(color: Colors.white.withOpacity(0.6)),
                      border: InputBorder.none,
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.search, color: Colors.white),
                        onPressed: _searchWeather,
                      ),
                    ),
                    onSubmitted: (_) => _searchWeather(),
                  ),
                ),

                const SizedBox(height: 60),

                FutureBuilder<Weather>(
                  future: weatherFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(
                        child: CircularProgressIndicator(color: Colors.white),
                      );
                    }

                    if (snapshot.hasError) {
                      return _buildErrorWidget(snapshot.error.toString());
                    }

                    if (snapshot.hasData) {
                      final weather = snapshot.data!;
                      return Column(
                        children: [
                          // 2. Icon na Malaki at Isinagad ang Visibility
                          _getWeatherIcon(weather.description), // Gamitin ang mainCondition

                          const SizedBox(height: 20),

                          // 3. Isinagad na Temperature Text
                          Text(
                            '${weather.temperature.round()}°',
                            style: const TextStyle(
                              fontSize: 110,
                              fontWeight: FontWeight.w100, // Light and modern
                              color: Colors.white,
                              height: 1,
                            ),
                          ),

                          Text(
                            weather.city.toUpperCase(), // Gamitin ang cityName
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w500,
                              letterSpacing: 5,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            weather.description.toUpperCase(),
                            style: TextStyle(
                              fontSize: 16,
                              letterSpacing: 2,
                              color: Colors.white.withOpacity(0.7),
                            ),
                          ),

                          const SizedBox(height: 80),

                          // 4. Isinagad na Info Card (Glassmorphism Effect)
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 30),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(30),
                              border: Border.all(color: Colors.white.withOpacity(0.1)),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _bottomDetailColumn(Icons.water_drop_outlined,
                                    '${weather.humidity}%', 'Humidity'),
                                Container(width: 1, height: 40, color: Colors.white10),
                                _bottomDetailColumn(Icons.air_rounded,
                                    '${weather.windSpeed}m/s', 'Wind'),
                              ],
                            ),
                          ),
                          const SizedBox(height: 40),
                        ],
                      );
                    }
                    return const Text("No Data", style: TextStyle(color: Colors.white));
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _bottomDetailColumn(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 30),
        const SizedBox(height: 10),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white54, fontSize: 12)),
      ],
    );
  }

  Widget _getWeatherIcon(String condition) {
    IconData iconData;
    Color iconColor = Colors.white;

    switch (condition.toLowerCase()) {
      case 'clouds':
        iconData = Icons.cloud_outlined;
        break;
      case 'clear':
        iconData = Icons.wb_sunny_outlined;
        iconColor = Colors.orangeAccent;
        break;
      case 'rain':
        iconData = Icons.umbrella_outlined;
        break;
      case 'thunderstorm':
        iconData = Icons.flash_on_outlined;
        break;
      default:
        iconData = Icons.wb_cloudy_outlined;
    }

    return Icon(iconData, size: 120, color: iconColor);
  }

  Widget _buildErrorWidget(String error) {
    return Column(
      children: [
        const Icon(Icons.error_outline, color: Colors.redAccent, size: 60),
        const SizedBox(height: 20),
        Text(
          "City not found. Please try again.",
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ],
    );
  }
}