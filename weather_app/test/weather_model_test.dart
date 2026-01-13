import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/models/weather.dart';

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a valid JSON response from OpenWeatherMap API', () {
      // 1. Arrange: Realistic Manila sample
      final manilaJsonResponse = '''
      {
        "coord": {"lon": 120.9842, "lat": 14.5995},
        "weather": [
          {"id": 803, "main": "Clouds", "description": "broken clouds", "icon": "04d"}
        ],
        "main": {
          "temp": 30.9,
          "humidity": 74
        },
        "wind": {
          "speed": 2.57
        },
        "name": "Manila"
      }
      ''';

      // 2. Act
      final Map<String, dynamic> jsonMap = json.decode(manilaJsonResponse);
      final weather = Weather.fromJson(jsonMap);

      // 3. Assert
      expect(weather, isA<Weather>());
      expect(weather.city, 'Manila'); // Fixed: was .city
      expect(weather.temperature, 30.9);
      expect(weather.humidity, 74);
      expect(weather.windSpeed, 2.57);
    });
  });
}