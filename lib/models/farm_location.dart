// ---------------------------------------------------------------------------
// farm_location.dart  -  THE PLACES THE USER CAN CHOOSE
//
// The weather API needs a position on the map: latitude and longitude.
// TRY IT: add your own village or campus field to the list below.
// (Find the numbers by right-clicking a place in Google Maps.)
// ---------------------------------------------------------------------------

class FarmLocation {
  final String name;
  final String knownFor;
  final double latitude;
  final double longitude;

  const FarmLocation({
    required this.name,
    required this.knownFor,
    required this.latitude,
    required this.longitude,
  });
}

const farmLocations = <FarmLocation>[
  FarmLocation(
    name: 'Karawang, West Java',
    knownFor: 'Rice',
    latitude: -6.32,
    longitude: 107.34,
  ),
  FarmLocation(
    name: 'Lembang, West Java',
    knownFor: 'Vegetables',
    latitude: -6.81,
    longitude: 107.62,
  ),
  FarmLocation(
    name: 'Brebes, Central Java',
    knownFor: 'Shallots',
    latitude: -6.87,
    longitude: 109.04,
  ),
  FarmLocation(
    name: 'Malang, East Java',
    knownFor: 'Apples and vegetables',
    latitude: -7.98,
    longitude: 112.63,
  ),
  FarmLocation(
    name: 'Berastagi, North Sumatra',
    knownFor: 'Highland vegetables',
    latitude: 3.19,
    longitude: 98.51,
  ),
  FarmLocation(
    name: 'Sidrap, South Sulawesi',
    knownFor: 'Rice',
    latitude: -3.93,
    longitude: 119.80,
  ),
];
