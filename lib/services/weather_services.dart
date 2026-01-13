import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../models/weather.dart';

class WeatherServices {

  static const String apiKey = '94d1dbed24d2211584c5daf7ebec410c';

  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    try {
      String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

      if (kIsWeb) {
        url = 'https://corsproxy.io/?' + Uri.encodeComponent(url);
      }

      final http.Response response = await http.get(
        Uri.parse(url),
        headers: {'Content-type': 'application/json'},
      );


      if (response.statusCode == 200) {

        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('City not found');
      } else {
        throw Exception('Failed to load weather');
      }
    } catch (e) {

      throw Exception('Error fetching weather: $e');
    }
  }
}