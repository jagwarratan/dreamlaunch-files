/// MandiMitra — Transport estimate result model
class TransportEstimate {
  final double distanceKm;
  final double ratePerKm;      // demo configurable rate
  final double transportCost;
  final double grossReturn;
  final double netReturn;
  final String note;

  const TransportEstimate({
    required this.distanceKm,
    required this.ratePerKm,
    required this.transportCost,
    required this.grossReturn,
    required this.netReturn,
    required this.note,
  });
}
