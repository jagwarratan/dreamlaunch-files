/// MandiMitra — Crop model
class Crop {
  final String id;
  final String name;
  final String nameHindi;
  final String unit; // e.g. "Quintal"
  final String iconEmoji;

  const Crop({
    required this.id,
    required this.name,
    required this.nameHindi,
    required this.unit,
    required this.iconEmoji,
  });

  factory Crop.fromJson(Map<String, dynamic> json) => Crop(
        id: json['id'] as String,
        name: json['name'] as String,
        nameHindi: json['nameHindi'] as String? ?? '',
        unit: json['unit'] as String? ?? 'Quintal',
        iconEmoji: json['iconEmoji'] as String? ?? '🌾',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'nameHindi': nameHindi,
        'unit': unit,
        'iconEmoji': iconEmoji,
      };
}
