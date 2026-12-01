// ---------------------------------------------------------------------------
// home_screen.dart  -  WHAT THE USER SEES
//
// In Flutter, everything on screen is a "widget": text, buttons, cards,
// even the spacing between them. We build a screen by stacking widgets
// inside each other, like building with LEGO bricks.
//
// This screen has three possible looks:
//   - LOADING: a spinner while we wait for the API
//   - ERROR:   a friendly message and a "Try again" button
//   - DATA:    the weather, the advice, farm alerts, pest reports from
//              your region and your field notes
// ---------------------------------------------------------------------------

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../logic/farm_advice.dart';
import '../models/farm_location.dart';
import '../models/weather.dart';
import '../services/auth_service.dart';
import '../services/weather_service.dart';
import 'alerts_card.dart';
import 'field_notes_section.dart';
import 'pest_reports_section.dart';

class HomeScreen extends StatefulWidget {
  // The signed-in person, or null when Firebase is not set up yet.
  final User? user;

  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _service = WeatherService();

  // The "state": things that can change while the app is open.
  FarmLocation _location = farmLocations.first;
  late Future<Weather> _weather;

  @override
  void initState() {
    super.initState();
    // Ask the API for the weather as soon as the screen opens.
    _weather = _service.fetchWeather(_location);
  }

  // Called when the user picks another location or taps refresh.
  void _reload([FarmLocation? newLocation]) {
    // setState tells Flutter: "something changed, redraw the screen".
    setState(() {
      _location = newLocation ?? _location;
      _weather = _service.fetchWeather(_location);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Farm Weather'),
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: () => _reload(),
          ),
          if (widget.user != null)
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: 'Sign out',
              onPressed: () => AuthService().signOut(),
            ),
        ],
      ),
      body: SafeArea(
        child: Center(
          // Keeps the layout tidy on wide screens (web, tablet).
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _LocationPicker(selected: _location, onChanged: _reload),
                const SizedBox(height: 16),

                // FutureBuilder watches our API call and rebuilds the screen
                // when the answer arrives.
                FutureBuilder<Weather>(
                  future: _weather,
                  builder: (context, snapshot) {
                    // LOOK 1 - still waiting for the API
                    if (snapshot.connectionState != ConnectionState.done) {
                      return const Padding(
                        padding: EdgeInsets.all(48),
                        child: Center(child: CircularProgressIndicator()),
                      );
                    }

                    // LOOK 2 - something went wrong (no internet, etc.)
                    if (snapshot.hasError || !snapshot.hasData) {
                      return _ErrorMessage(onRetry: () => _reload());
                    }

                    // LOOK 3 - we have data!
                    final weather = snapshot.data!;
                    final advice = buildAdvice(weather);

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _CurrentWeatherCard(weather: weather),
                        const SizedBox(height: 24),
                        Text(
                          'Advice for today',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        for (final item in advice) _AdviceCard(advice: item),
                        const SizedBox(height: 24),
                        Text(
                          'Next days',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        for (final day in weather.days) _ForecastRow(day: day),
                        const SizedBox(height: 24),

                        // Your own notes from Firebase, or a short message
                        // when Firebase has not been set up yet.
                        if (widget.user != null) ...[
                          const AlertsCard(),
                          const SizedBox(height: 24),
                          PestReportsSection(
                            // A new key per region: start listening afresh.
                            key: ValueKey('pests-${_location.name}'),
                            userId: widget.user!.uid,
                            location: _location,
                          ),
                          const SizedBox(height: 24),
                          FieldNotesSection(
                            userId: widget.user!.uid,
                            location: _location,
                            weather: weather,
                          ),
                        ] else
                          const _FirebaseNotReady(),
                        const SizedBox(height: 16),
                        Text(
                          'Weather data by Open-Meteo.com. '
                          'Advice rules are simplified examples for learning.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Small building blocks used by the screen above.
// Each one is its own widget so the code stays short and readable.
// ---------------------------------------------------------------------------

/// The drop-down menu to choose a farming region.
class _LocationPicker extends StatelessWidget {
  final FarmLocation selected;
  final void Function(FarmLocation?) onChanged;

  const _LocationPicker({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: const InputDecoration(
        labelText: 'Farm location',
        border: OutlineInputBorder(),
        prefixIcon: Icon(Icons.place),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<FarmLocation>(
          value: selected,
          isExpanded: true,
          isDense: true,
          items: [
            for (final location in farmLocations)
              DropdownMenuItem(
                value: location,
                child: Text('${location.name}  (${location.knownFor})'),
              ),
          ],
          onChanged: onChanged,
        ),
      ),
    );
  }
}

/// The big card with the weather right now.
class _CurrentWeatherCard extends StatelessWidget {
  final Weather weather;

  const _CurrentWeatherCard({required this.weather});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      color: colors.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              weatherEmoji(weather.weatherCode),
              style: const TextStyle(fontSize: 56),
            ),
            Text(
              '${weather.temperature.toStringAsFixed(1)} °C',
              style: Theme.of(context).textTheme.displaySmall,
            ),
            Text(
              describeWeather(weather.weatherCode),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _Fact(
                  icon: Icons.water_drop,
                  label: 'Humidity',
                  value: '${weather.humidity} %',
                ),
                _Fact(
                  icon: Icons.air,
                  label: 'Wind',
                  value: '${weather.windSpeed.toStringAsFixed(0)} km/h',
                ),
                _Fact(
                  icon: Icons.umbrella,
                  label: 'Rain today',
                  value: '${weather.today.rainChance} %',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// One small "icon + number + label" used inside the weather card.
class _Fact extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _Fact({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon),
        const SizedBox(height: 4),
        Text(value, style: Theme.of(context).textTheme.titleMedium),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

/// One advice card. Its colour and icon depend on the advice level.
class _AdviceCard extends StatelessWidget {
  final Advice advice;

  const _AdviceCard({required this.advice});

  @override
  Widget build(BuildContext context) {
    late final Color color;
    late final IconData icon;

    switch (advice.level) {
      case AdviceLevel.good:
        color = Colors.green.shade700;
        icon = Icons.check_circle;
      case AdviceLevel.caution:
        color = Colors.orange.shade800;
        icon = Icons.info;
      case AdviceLevel.warning:
        color = Colors.red.shade700;
        icon = Icons.warning;
    }

    return Card(
      child: ListTile(
        leading: Icon(icon, color: color, size: 32),
        title: Text(advice.topic),
        subtitle: Text(advice.message),
      ),
    );
  }
}

/// One line of the multi-day forecast.
class _ForecastRow extends StatelessWidget {
  final DailyForecast day;

  const _ForecastRow({required this.day});

  static const _dayNames = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  @override
  Widget build(BuildContext context) {
    final dayName = _dayNames[day.date.weekday - 1];

    return Card(
      child: ListTile(
        leading: Text(
          weatherEmoji(day.weatherCode),
          style: const TextStyle(fontSize: 28),
        ),
        title: Text('$dayName ${day.date.day}/${day.date.month}'),
        subtitle: Text(
          'Rain ${day.rainChance} %  ·  ${day.rainMm.toStringAsFixed(1)} mm',
        ),
        trailing: Text(
          '${day.minTemp.round()}° / ${day.maxTemp.round()}°',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}

/// Shown when the API call fails, e.g. when there is no internet.
class _ErrorMessage extends StatelessWidget {
  final VoidCallback onRetry;

  const _ErrorMessage({required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        children: [
          const Icon(Icons.cloud_off, size: 56),
          const SizedBox(height: 12),
          const Text(
            'Could not load the weather.\n'
            'Please check your internet connection.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('Try again'),
          ),
        ],
      ),
    );
  }
}

/// Shown instead of the field notes when Firebase is not set up yet.
class _FirebaseNotReady extends StatelessWidget {
  const _FirebaseNotReady();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: ListTile(
        leading: Icon(Icons.cloud_off),
        title: Text('Field notes and alerts are switched off'),
        subtitle: Text(
          'Firebase is not set up yet. See the README to connect it.',
        ),
      ),
    );
  }
}
