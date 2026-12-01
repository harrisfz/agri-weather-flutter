// ---------------------------------------------------------------------------
// weather_service.dart  -  THE PART THAT TALKS TO THE API
//
// This is the most important file for today's lesson.
//
// It does 4 steps, the same 4 steps EVERY app does when it uses an API:
//   1. Build the address (URL) of what we want.
//   2. Send the request and wait for the answer.
//   3. Check the answer is OK.
//   4. Turn the answer (JSON text) into data our app can use.
//
// We use Open-Meteo (https://open-meteo.com): a free weather API that needs
// no account and no API key for non-commercial use.
// ---------------------------------------------------------------------------

import 'dart:convert'; // gives us jsonDecode()

import 'package:http/http.dart' as http;

import '../models/farm_location.dart';
import '../models/weather.dart';

class WeatherService {
  /// Asks the API for the weather at [location].
  ///
  /// "Future" and "async/await" mean: this takes time (the internet is slow
  /// compared with a phone), so the app keeps running while it waits.
  Future<Weather> fetchWeather(FarmLocation location) async {
    // STEP 1 - Build the address. Everything after "?" is our order:
    //          WHERE (latitude, longitude) and WHAT we want back.
    final url = Uri.https('api.open-meteo.com', '/v1/forecast', {
      'latitude': location.latitude.toString(),
      'longitude': location.longitude.toString(),
      'current':
          'temperature_2m,relative_humidity_2m,precipitation,wind_speed_10m,weather_code',
      'daily':
          'weather_code,temperature_2m_max,temperature_2m_min,precipitation_sum,precipitation_probability_max',
      'timezone': 'auto',
      'forecast_days': '5',
    });

    // STEP 2 - Send the request and wait (at most 15 seconds).
    final response = await http.get(url).timeout(const Duration(seconds: 15));

    // STEP 3 - Check the answer. Status code 200 means "OK".
    //          (404 = not found, 500 = the server had a problem.)
    if (response.statusCode != 200) {
      throw Exception('The weather service answered with code '
          '${response.statusCode}. Please try again.');
    }

    // STEP 4 - Turn the JSON text into a Weather object.
    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return Weather.fromJson(json);
  }
}
