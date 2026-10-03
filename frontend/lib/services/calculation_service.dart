import '../models/transport_estimate.dart';

/// MandiMitra — Calculation service
/// Contains the core business calculations for the prototype.
/// All values are clearly labelled as ESTIMATED.
///
/// Formulae (from PRD §21):
///   Gross Return     = Modal Price × Quantity
///   Transport Cost   = Distance × Transport Rate
///   Net Return       = Gross Return − Transport Cost
class CalculationService {
  CalculationService._();

  /// Demo transport rate: ₹ per km for a medium-sized vehicle load.
  static const double _defaultRatePerKm = 20.0; // ₹20/km — configurable

  /// Calculate estimated return for a given mandi.
  ///
  /// [modalPrice]  — price per quintal (₹)
  /// [quantityQtl] — quantity in quintals
  /// [distanceKm]  — distance to mandi in km
  /// [ratePerKm]   — optional override for transport rate
  static TransportEstimate calculate({
    required double modalPrice,
    required double quantityQtl,
    required double distanceKm,
    double ratePerKm = _defaultRatePerKm,
  }) {
    final grossReturn = modalPrice * quantityQtl;
    final transportCost = distanceKm * ratePerKm;
    final netReturn = grossReturn - transportCost;

    return TransportEstimate(
      distanceKm: distanceKm,
      ratePerKm: ratePerKm,
      transportCost: transportCost,
      grossReturn: grossReturn,
      netReturn: netReturn,
      note: 'Estimated — actual transportation costs may vary.',
    );
  }
}
