import '../models/mandi.dart';
import '../models/market_price.dart';
import '../models/transport_estimate.dart';
import 'calculation_service.dart';

/// Data class encapsulating a complete market opportunity record for the Explorer.
class MarketExplorerItem {
  final Mandi mandi;
  final MarketPrice price;
  final String cropName;
  final String cropEmoji;
  final TransportEstimate estimate;

  const MarketExplorerItem({
    required this.mandi,
    required this.price,
    required this.cropName,
    required this.cropEmoji,
    required this.estimate,
  });
}

/// Available sorting modes for Market Explorer.
enum MarketSortOption {
  highestNetReturn,
  highestPrice,
  nearestDistance,
}

extension MarketSortOptionExtension on MarketSortOption {
  String get label {
    switch (this) {
      case MarketSortOption.highestNetReturn:
        return 'Highest Estimated Net Return';
      case MarketSortOption.highestPrice:
        return 'Highest Mandi Price';
      case MarketSortOption.nearestDistance:
        return 'Nearest Mandi';
    }
  }
}

/// Local demo dataset service for Phase 6 Market Explorer.
class MarketExplorerService {
  MarketExplorerService._();

  /// Default demo quantity in quintals for explorer net return calculations.
  static const double defaultQuantityQtl = 10.0;

  /// Raw simulated market dataset (12 records).
  static List<MarketExplorerItem> getDemoItems({
    double quantityQtl = defaultQuantityQtl,
  }) {
    final rawData = <Map<String, dynamic>>[
      {
        'id': 'm_dewas_wheat',
        'mandiName': 'Dewas Main Mandi',
        'city': 'Dewas',
        'district': 'Dewas',
        'state': 'Madhya Pradesh',
        'crop': 'Wheat',
        'cropEmoji': '🌾',
        'modalPrice': 2540.0,
        'distanceKm': 38.0,
        'trend': 1.8,
        'openingTime': '06:00',
        'closingTime': '18:00',
      },
      {
        'id': 'm_ujjain_wheat',
        'mandiName': 'Ujjain Grain Mandi',
        'city': 'Ujjain',
        'district': 'Ujjain',
        'state': 'Madhya Pradesh',
        'crop': 'Wheat',
        'cropEmoji': '🌾',
        'modalPrice': 2580.0,
        'distanceKm': 65.0,
        'trend': 2.1,
        'openingTime': '06:00',
        'closingTime': '18:00',
      },
      {
        'id': 'm_indore_wheat',
        'mandiName': 'Indore Laxmibai Nagar Mandi',
        'city': 'Indore',
        'district': 'Indore',
        'state': 'Madhya Pradesh',
        'crop': 'Wheat',
        'cropEmoji': '🌾',
        'modalPrice': 2420.0,
        'distanceKm': 8.0,
        'trend': 0.8,
        'openingTime': '06:00',
        'closingTime': '18:00',
      },
      {
        'id': 'm_sanwer_wheat',
        'mandiName': 'Sanwer Agriculture Mandi',
        'city': 'Sanwer',
        'district': 'Indore',
        'state': 'Madhya Pradesh',
        'crop': 'Wheat',
        'cropEmoji': '🌾',
        'modalPrice': 2480.0,
        'distanceKm': 24.0,
        'trend': 1.2,
        'openingTime': '06:30',
        'closingTime': '17:30',
      },
      {
        'id': 'm_dhar_wheat',
        'mandiName': 'Dhar Produce Mandi',
        'city': 'Dhar',
        'district': 'Dhar',
        'state': 'Madhya Pradesh',
        'crop': 'Wheat',
        'cropEmoji': '🌾',
        'modalPrice': 2500.0,
        'distanceKm': 64.0,
        'trend': -0.5,
        'openingTime': '06:00',
        'closingTime': '18:00',
      },
      {
        'id': 'm_azadpur_wheat',
        'mandiName': 'Azadpur Mandi',
        'city': 'Delhi',
        'district': 'North Delhi',
        'state': 'Delhi',
        'crop': 'Wheat',
        'cropEmoji': '🌾',
        'modalPrice': 2650.0,
        'distanceKm': 805.0,
        'trend': 3.2,
        'openingTime': '04:00',
        'closingTime': '20:00',
      },
      {
        'id': 'm_indore_mustard',
        'mandiName': 'Indore Grain Hub Mandi',
        'city': 'Indore',
        'district': 'Indore',
        'state': 'Madhya Pradesh',
        'crop': 'Mustard',
        'cropEmoji': '🌼',
        'modalPrice': 5180.0,
        'distanceKm': 12.0,
        'trend': 1.5,
        'openingTime': '07:00',
        'closingTime': '17:00',
      },
      {
        'id': 'm_dewas_mustard',
        'mandiName': 'Dewas Agriculture Produce Mandi',
        'city': 'Dewas',
        'district': 'Dewas',
        'state': 'Madhya Pradesh',
        'crop': 'Mustard',
        'cropEmoji': '🌼',
        'modalPrice': 5240.0,
        'distanceKm': 38.0,
        'trend': 2.8,
        'openingTime': '06:30',
        'closingTime': '18:00',
      },
      {
        'id': 'm_indore_tomato',
        'mandiName': 'Indore Vegetable Mandi',
        'city': 'Indore',
        'district': 'Indore',
        'state': 'Madhya Pradesh',
        'crop': 'Tomato',
        'cropEmoji': '🍅',
        'modalPrice': 1920.0,
        'distanceKm': 10.0,
        'trend': 0.0,
        'openingTime': '05:00',
        'closingTime': '19:00',
      },
      {
        'id': 'm_azadpur_tomato',
        'mandiName': 'Azadpur Vegetable Mandi',
        'city': 'Delhi',
        'district': 'North Delhi',
        'state': 'Delhi',
        'crop': 'Tomato',
        'cropEmoji': '🍅',
        'modalPrice': 1850.0,
        'distanceKm': 805.0,
        'trend': -2.3,
        'openingTime': '04:00',
        'closingTime': '20:00',
      },
      {
        'id': 'm_ujjain_potato',
        'mandiName': 'Ujjain Vegetable & Fruit Mandi',
        'city': 'Ujjain',
        'district': 'Ujjain',
        'state': 'Madhya Pradesh',
        'crop': 'Potato',
        'cropEmoji': '🥔',
        'modalPrice': 1540.0,
        'distanceKm': 55.0,
        'trend': 1.2,
        'openingTime': '06:00',
        'closingTime': '18:00',
      },
      {
        'id': 'm_indore_rice',
        'mandiName': 'Indore Central Grain Market',
        'city': 'Indore',
        'district': 'Indore',
        'state': 'Madhya Pradesh',
        'crop': 'Rice',
        'cropEmoji': '🍚',
        'modalPrice': 3220.0,
        'distanceKm': 14.0,
        'trend': 1.9,
        'openingTime': '06:00',
        'closingTime': '18:30',
      },
    ];

    return rawData.map((map) {
      final modalPrice = map['modalPrice'] as double;
      final distanceKm = map['distanceKm'] as double;

      final mandi = Mandi(
        id: map['id'],
        name: map['mandiName'],
        district: map['district'],
        state: map['state'],
        latitude: 22.7196,
        longitude: 75.8577,
        distanceKm: distanceKm,
        openingTime: map['openingTime'],
        closingTime: map['closingTime'],
      );

      final price = MarketPrice(
        mandiId: map['id'],
        cropId: (map['crop'] as String).toLowerCase(),
        minPrice: modalPrice * 0.95,
        modalPrice: modalPrice,
        maxPrice: modalPrice * 1.05,
        percentChange: map['trend'] as double,
        lastUpdated: DateTime.now().toIso8601String(),
      );

      final estimate = CalculationService.calculate(
        modalPrice: modalPrice,
        quantityQtl: quantityQtl,
        distanceKm: distanceKm,
      );

      return MarketExplorerItem(
        mandi: mandi,
        price: price,
        cropName: map['crop'],
        cropEmoji: map['cropEmoji'],
        estimate: estimate,
      );
    }).toList();
  }

  /// Filter & Sort local explorer items.
  static List<MarketExplorerItem> filterAndSort({
    required List<MarketExplorerItem> items,
    required String searchQuery,
    required String selectedCrop,
    required String selectedLocation,
    required MarketSortOption sortOption,
  }) {
    final query = searchQuery.trim().toLowerCase();

    var filtered = items.where((item) {
      // Search text match (mandi name, city, crop)
      if (query.isNotEmpty) {
        final nameMatch = item.mandi.name.toLowerCase().contains(query);
        final cityMatch = item.mandi.district.toLowerCase().contains(query) ||
            item.mandi.state.toLowerCase().contains(query);
        final cropMatch = item.cropName.toLowerCase().contains(query);
        if (!nameMatch && !cityMatch && !cropMatch) {
          return false;
        }
      }

      // Crop filter match
      if (selectedCrop != 'All Crops' &&
          item.cropName.toLowerCase() != selectedCrop.toLowerCase()) {
        return false;
      }

      // Location filter match
      if (selectedLocation != 'All Locations' &&
          !item.mandi.district.toLowerCase().contains(selectedLocation.toLowerCase()) &&
          !item.mandi.name.toLowerCase().contains(selectedLocation.toLowerCase())) {
        return false;
      }

      return true;
    }).toList();

    // Sort items
    switch (sortOption) {
      case MarketSortOption.highestNetReturn:
        filtered.sort((a, b) => b.estimate.netReturn.compareTo(a.estimate.netReturn));
        break;
      case MarketSortOption.highestPrice:
        filtered.sort((a, b) => b.price.modalPrice.compareTo(a.price.modalPrice));
        break;
      case MarketSortOption.nearestDistance:
        filtered.sort((a, b) => a.mandi.distanceKm.compareTo(b.mandi.distanceKm));
        break;
    }

    return filtered;
  }
}
