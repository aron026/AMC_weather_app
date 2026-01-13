class Weather {
  final String city;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;

  Weather({
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    final main = json['main'] as Map<String, dynamic>?; // safe cast
    final wind = json['wind'] as Map<String, dynamic>?; // safe cast
    final weatherList = json['weather'] as List<dynamic>?; // safe cast

    return Weather(
      city: json['name'] ?? 'Unknown',
      temperature: (main?['temp'] ?? 0).toDouble(),
      description: weatherList != null && weatherList.isNotEmpty
          ? weatherList[0]['main'] ?? 'Unknown'
          : 'Unknown',
      humidity: (main?['humidity'] ?? 0) as int,
      windSpeed: (wind?['speed'] ?? 0).toDouble(),
    );
  }
}
