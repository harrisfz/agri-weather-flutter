// ---------------------------------------------------------------------------
// weather.dart  -  THE SHAPE OF OUR DATA
//
// The API answers with a long piece of text called JSON.
// This file turns that text into tidy Dart objects that are easy to use.
//
// Think of it like sorting a mixed harvest into labelled crates.
// ---------------------------------------------------------------------------

/// The weather for ONE day in the forecast.
class DailyForecast {
  final DateTime date;
  final double maxTemp; // °C
  final double minTemp; // °C
  final double rainMm; // total rain expected, in millimetres
  final int rainChance; // chance of rain, 0-100 %
  final int weatherCode; // a number that means "sunny", "rain", etc.

  const DailyForecast({
    required this.date,
    required this.maxTemp,
    required this.minTemp,
    required this.rainMm,
    required this.rainChance,
    required this.weatherCode,
  });
}

/// Everything we show on screen: the weather now + the next few days.
class Weather {
  final double temperature; // °C, right now
  final int humidity; // %, right now
  final double windSpeed; // km/h, right now
  final double rainNow; // mm, right now
  final int weatherCode; // right now
  final List<DailyForecast> days; // today first, then the following days

  const Weather({
    required this.temperature,
    required this.humidity,
    required this.windSpeed,
    required this.rainNow,
    required this.weatherCode,
    required this.days,
  });

  /// Today's forecast is always the first item in the list.
  DailyForecast get today => days.first;

  /// Builds a Weather object from the JSON the API sent back.
  ///
  /// The JSON looks like this (shortened):
  /// {
  ///   "current": { "temperature_2m": 29.4, "relative_humidity_2m": 78, ... },
  ///   "daily":   { "time": ["2026-11-13", ...],
  ///                "temperature_2m_max": [32.1, ...], ... }
  /// }
  factory Weather.fromJson(Map<String, dynamic> json) {
    final current = json['current'] as Map<String, dynamic>;
    final daily = json['daily'] as Map<String, dynamic>;

    // In "daily", each value is a LIST with one entry per day.
    final dates = daily['time'] as List<dynamic>;
    final maxTemps = daily['temperature_2m_max'] as List<dynamic>;
    final minTemps = daily['temperature_2m_min'] as List<dynamic>;
    final rainSums = daily['precipitation_sum'] as List<dynamic>;
    final rainChances = daily['precipitation_probability_max'] as List<dynamic>;
    final codes = daily['weather_code'] as List<dynamic>;

    final days = <DailyForecast>[];
    for (var i = 0; i < dates.length; i++) {
      days.add(
        DailyForecast(
          date: DateTime.parse(dates[i] as String),
          maxTemp: _toDouble(maxTemps[i]),
          minTemp: _toDouble(minTemps[i]),
          rainMm: _toDouble(rainSums[i]),
          rainChance: _toInt(rainChances[i]),
          weatherCode: _toInt(codes[i]),
        ),
      );
    }

    return Weather(
      temperature: _toDouble(current['temperature_2m']),
      humidity: _toInt(current['relative_humidity_2m']),
      windSpeed: _toDouble(current['wind_speed_10m']),
      rainNow: _toDouble(current['precipitation']),
      weatherCode: _toInt(current['weather_code']),
      days: days,
    );
  }
}

// Small helpers: the API sometimes sends 30 instead of 30.0, or leaves a
// value empty (null). These make sure the app never crashes because of that.
double _toDouble(dynamic value) => value == null ? 0.0 : (value as num).toDouble();

int _toInt(dynamic value) => value == null ? 0 : (value as num).round();

/// Turns the API's weather code number into words and an emoji.
/// (These codes are an international standard called "WMO weather codes".)
String describeWeather(int code) {
  if (code == 0) return 'Clear sky';
  if (code <= 2) return 'Partly cloudy';
  if (code == 3) return 'Cloudy';
  if (code == 45 || code == 48) return 'Fog';
  if (code >= 51 && code <= 57) return 'Drizzle';
  if (code >= 61 && code <= 67) return 'Rain';
  if (code >= 71 && code <= 77) return 'Snow';
  if (code >= 80 && code <= 82) return 'Rain showers';
  if (code >= 95) return 'Thunderstorm';
  return 'Unknown';
}

String weatherEmoji(int code) {
  if (code == 0) return '☀️';
  if (code <= 2) return '⛅';
  if (code == 3) return '☁️';
  if (code == 45 || code == 48) return '🌫️';
  if (code >= 51 && code <= 67) return '🌧️';
  if (code >= 71 && code <= 77) return '❄️';
  if (code >= 80 && code <= 82) return '🌦️';
  if (code >= 95) return '⛈️';
  return '🌡️';
}
