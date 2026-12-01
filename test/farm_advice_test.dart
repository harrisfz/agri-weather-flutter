// A "test" is a small program that checks our code gives the right answer.
// Run all tests with:  flutter test

import 'dart:convert';

import 'package:farm_weather/logic/farm_advice.dart';
import 'package:farm_weather/models/weather.dart';
import 'package:flutter_test/flutter_test.dart';

// A shortened example of what the Open-Meteo API answers, saved as text.
const sampleJson = '''
{
  "latitude": -6.25,
  "longitude": 107.375,
  "timezone": "Asia/Jakarta",
  "current": {
    "time": "2026-11-13T10:00",
    "temperature_2m": 29.4,
    "relative_humidity_2m": 78,
    "precipitation": 0.0,
    "wind_speed_10m": 6.5,
    "weather_code": 2
  },
  "daily": {
    "time": ["2026-11-13", "2026-11-14"],
    "weather_code": [80, 3],
    "temperature_2m_max": [31.8, 32],
    "temperature_2m_min": [24.1, 24.6],
    "precipitation_sum": [7.2, 0.0],
    "precipitation_probability_max": [85, null]
  }
}
''';

Weather makeWeather({
  double temperature = 28,
  int humidity = 60,
  double windSpeed = 5,
  double maxTemp = 30,
  double rainMm = 0,
  int rainChance = 10,
}) {
  return Weather(
    temperature: temperature,
    humidity: humidity,
    windSpeed: windSpeed,
    rainNow: 0,
    weatherCode: 0,
    days: [
      DailyForecast(
        date: DateTime(2026, 11, 13),
        maxTemp: maxTemp,
        minTemp: 22,
        rainMm: rainMm,
        rainChance: rainChance,
        weatherCode: 0,
      ),
    ],
  );
}

Advice adviceFor(Weather weather, String topic) {
  return buildAdvice(weather).firstWhere((a) => a.topic == topic);
}

void main() {
  test('reads the API answer (JSON) correctly', () {
    final weather = Weather.fromJson(
      jsonDecode(sampleJson) as Map<String, dynamic>,
    );

    expect(weather.temperature, 29.4);
    expect(weather.humidity, 78);
    expect(weather.days.length, 2);
    expect(weather.today.rainChance, 85);
    expect(weather.days[1].maxTemp, 32.0); // whole number still works
    expect(weather.days[1].rainChance, 0); // empty value becomes 0
  });

  test('rainy day: skip watering', () {
    final weather = makeWeather(rainMm: 8, rainChance: 90);
    expect(adviceFor(weather, 'Watering').level, AdviceLevel.good);
  });

  test('hot dry day: watering warning', () {
    final weather = makeWeather(maxTemp: 34);
    expect(adviceFor(weather, 'Watering').level, AdviceLevel.warning);
  });

  test('windy: do not spray', () {
    final weather = makeWeather(windSpeed: 25);
    expect(adviceFor(weather, 'Spraying').level, AdviceLevel.warning);
  });

  test('warm and humid: disease warning', () {
    final weather = makeWeather(temperature: 26, humidity: 92);
    expect(adviceFor(weather, 'Disease risk').level, AdviceLevel.warning);
  });

  test('dry day: good for drying grain', () {
    final weather = makeWeather(rainChance: 10);
    expect(adviceFor(weather, 'Drying harvest').level, AdviceLevel.good);
  });
}
