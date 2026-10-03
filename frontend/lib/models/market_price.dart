/// MandiMitra — Market price model
/// Represents the price of a crop at a specific mandi on a given date.
class MarketPrice {
  final String mandiId;
  final String cropId;
  final double minPrice;
  final double modalPrice;
  final double maxPrice;
  final double percentChange;
  final String lastUpdated; // ISO 8601 string

  const MarketPrice({
    required this.mandiId,
    required this.cropId,
    required this.minPrice,
    required this.modalPrice,
    required this.maxPrice,
    required this.percentChange,
    required this.lastUpdated,
  });

  factory MarketPrice.fromJson(Map<String, dynamic> json) => MarketPrice(
        mandiId: json['mandiId'] as String,
        cropId: json['cropId'] as String,
        minPrice: (json['minPrice'] as num).toDouble(),
        modalPrice: (json['modalPrice'] as num).toDouble(),
        maxPrice: (json['maxPrice'] as num).toDouble(),
        percentChange: (json['percentChange'] as num).toDouble(),
        lastUpdated: json['lastUpdated'] as String,
      );

  Map<String, dynamic> toJson() => {
        'mandiId': mandiId,
        'cropId': cropId,
        'minPrice': minPrice,
        'modalPrice': modalPrice,
        'maxPrice': maxPrice,
        'percentChange': percentChange,
        'lastUpdated': lastUpdated,
      };
}

/// A single data point in a historical price chart.
class PriceDataPoint {
  final DateTime date;
  final double modalPrice;

  const PriceDataPoint({required this.date, required this.modalPrice});

  factory PriceDataPoint.fromJson(Map<String, dynamic> json) => PriceDataPoint(
        date: DateTime.parse(json['date'] as String),
        modalPrice: (json['modalPrice'] as num).toDouble(),
      );
}
