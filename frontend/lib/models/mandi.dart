/// MandiMitra — Mandi model
class Mandi {
  final String id;
  final String name;
  final String district;
  final String state;
  final double latitude;
  final double longitude;
  final double distanceKm; // demo distance from selected farmer location
  final String openingTime;
  final String closingTime;

  const Mandi({
    required this.id,
    required this.name,
    required this.district,
    required this.state,
    required this.latitude,
    required this.longitude,
    required this.distanceKm,
    required this.openingTime,
    required this.closingTime,
  });

  factory Mandi.fromJson(Map<String, dynamic> json) => Mandi(
        id: json['id'] as String,
        name: json['name'] as String,
        district: json['district'] as String,
        state: json['state'] as String,
        latitude: (json['latitude'] as num).toDouble(),
        longitude: (json['longitude'] as num).toDouble(),
        distanceKm: (json['distanceKm'] as num).toDouble(),
        openingTime: json['openingTime'] as String? ?? '06:00',
        closingTime: json['closingTime'] as String? ?? '18:00',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'district': district,
        'state': state,
        'latitude': latitude,
        'longitude': longitude,
        'distanceKm': distanceKm,
        'openingTime': openingTime,
        'closingTime': closingTime,
      };
}
