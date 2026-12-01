// ---------------------------------------------------------------------------
// farm_advice.dart  -  WHERE AGRICULTURE KNOWLEDGE GOES
//
// The API gives us NUMBERS. A farmer needs DECISIONS.
// This file turns one into the other with simple "if ... then ..." rules.
//
// IMPORTANT: these rules are simplified teaching examples, not official
// agronomic recommendations. YOU are the agriculture experts in the room -
// improve the numbers below using what you learn in your own courses!
// ---------------------------------------------------------------------------

import '../models/weather.dart';

/// How good or bad the situation is. The screen uses this to pick a colour.
enum AdviceLevel { good, caution, warning }

/// One piece of advice shown as a card on screen.
class Advice {
  final String topic; // e.g. "Watering"
  final String message; // e.g. "Rain is likely - skip watering today."
  final AdviceLevel level;

  const Advice(this.topic, this.message, this.level);
}

// The thresholds live here so they are easy to find and change.
const heavyRainMm = 5.0; // mm of rain that replaces a watering
const highRainChance = 70; // % chance we treat as "rain is likely"
const hotDayTemp = 32.0; // °C
const maxSprayWind = 15.0; // km/h - above this, spray drifts away
const sprayRainChance = 50; // % - rain would wash the spray off
const humidForFungus = 85; // % humidity where fungal disease spreads
const dryDayRainChance = 30; // % - below this it is safe to sun-dry grain

/// Looks at the weather and returns a list of advice for the farmer.
List<Advice> buildAdvice(Weather weather) {
  final today = weather.today;
  final advice = <Advice>[];

  // --- 1. WATERING -------------------------------------------------------
  if (today.rainMm >= heavyRainMm || today.rainChance >= highRainChance) {
    advice.add(const Advice(
      'Watering',
      'Rain is likely today. Skip watering and save water.',
      AdviceLevel.good,
    ));
  } else if (today.maxTemp >= hotDayTemp) {
    advice.add(const Advice(
      'Watering',
      'Hot and dry. Water early in the morning or late in the afternoon.',
      AdviceLevel.warning,
    ));
  } else {
    advice.add(const Advice(
      'Watering',
      'No significant rain expected. Water as usual.',
      AdviceLevel.caution,
    ));
  }

  // --- 2. SPRAYING (pesticide / foliar fertiliser) ------------------------
  if (weather.windSpeed > maxSprayWind) {
    advice.add(const Advice(
      'Spraying',
      'Too windy. Spray would drift away from the crop.',
      AdviceLevel.warning,
    ));
  } else if (today.rainChance >= sprayRainChance) {
    advice.add(const Advice(
      'Spraying',
      'Rain may wash the spray off. Better to wait.',
      AdviceLevel.caution,
    ));
  } else {
    advice.add(const Advice(
      'Spraying',
      'Calm and dry. Good conditions for spraying.',
      AdviceLevel.good,
    ));
  }

  // --- 3. DISEASE RISK -----------------------------------------------------
  final warmEnough = weather.temperature >= 20 && weather.temperature <= 30;
  if (weather.humidity >= humidForFungus && warmEnough) {
    advice.add(const Advice(
      'Disease risk',
      'Warm and very humid. Check leaves for fungal disease.',
      AdviceLevel.warning,
    ));
  } else {
    advice.add(const Advice(
      'Disease risk',
      'Conditions are not especially favourable for fungal disease.',
      AdviceLevel.good,
    ));
  }

  // --- 4. DRYING THE HARVEST ----------------------------------------------
  if (today.rainChance < dryDayRainChance) {
    advice.add(const Advice(
      'Drying harvest',
      'Low chance of rain. A good day to sun-dry grain.',
      AdviceLevel.good,
    ));
  } else {
    advice.add(const Advice(
      'Drying harvest',
      'Rain is possible. Keep drying grain under cover.',
      AdviceLevel.caution,
    ));
  }

  // TRY IT: add your own rule here! For example, a frost warning for
  // highland vegetables when today.minTemp is below 5.

  return advice;
}
