/// Commercial pricing rules for JAYTAYER V1.
class JaytayerQuote {
  const JaytayerQuote({required this.distanceKm, required this.customerTotalCents, required this.platformCommissionCents, required this.driverEarningCents});
  final double distanceKm;
  final int customerTotalCents;
  final int platformCommissionCents;
  final int driverEarningCents;
  double get customerTotalDh => customerTotalCents / 100;
  double get platformCommissionDh => platformCommissionCents / 100;
  double get driverEarningDh => driverEarningCents / 100;
}
class JaytayerPricing {
  static const double pricePerKmDh = 5.0;
  static const double minimumPriceDh = 15.0;
  static const double commissionRate = 0.20;
  const JaytayerPricing();
  JaytayerQuote calculate(double roadDistanceKm) {
    if (!roadDistanceKm.isFinite || roadDistanceKm <= 0) throw ArgumentError.value(roadDistanceKm, 'roadDistanceKm', 'Distance must be a positive finite number.');
    final distance = (roadDistanceKm * 10).ceil() / 10;
    final rawPriceDh = distance * pricePerKmDh;
    final totalCents = ((rawPriceDh < minimumPriceDh ? minimumPriceDh : rawPriceDh) * 100).round();
    final commissionCents = (totalCents * commissionRate).round();
    return JaytayerQuote(distanceKm: distance, customerTotalCents: totalCents, platformCommissionCents: commissionCents, driverEarningCents: totalCents - commissionCents);
  }
}
