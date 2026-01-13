import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather Model - fromJson', () {
    test('should return a valid Weather model when given a Manila OpenWeatherMap JSON', () {
      // 1. Arrange: This JSON structure matches exactly what OpenWeatherMap returns
      final Map<String, dynamic> manilaJson = {
        "coord": {"lon": 120.9822, "lat": 14.6042},
        "weather": [
          {
            "id": 803,
            "main": "Clouds", // This maps to mainCondition
            "description": "broken clouds",
            "icon": "04d"
          }
        ],
        "main": {
          "temp": 31.2,
          "feels_like": 35.5,
          "temp_min": 30.0,
          "temp_max": 32.5,
          "pressure": 1010,
          "humidity": 65
        },
        "name": "Manila",
        "cod": 200
      };

      // 2. Act: Call your fromJson factory
      final result = Weather.fromJson(manilaJson);

      // 3. Assert: Verify the model parsed the JSON correctly
      // IMPORTANT: If 'cityName' or 'mainCondition' show red lines,
      // check lib/models/weather.dart for the correct variable names.
      expect(result.city, 'Manila');
      expect(result.temperature, 31.2);
      expect(result.description, 'Clouds');
      expect(result.humidity, 65);
      expect(result.windSpeed, 0.0);


    });
  });
}
