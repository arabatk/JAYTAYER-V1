import 'package:flutter_test/flutter_test.dart';
import 'package:jaytayer_v1/pricing.dart';
void main() {
  const pricing = JaytayerPricing();
  test('minimum fare applies to short trips', () {
    final quote = pricing.calculate(2);
    expect(quote.customerTotalDh, 15);
    expect(quote.platformCommissionDh, 3);
    expect(quote.driverEarningDh, 12);
  });
  test('five kilometre trip is split 20/80', () {
    final quote = pricing.calculate(5);
    expect(quote.customerTotalDh, 25);
    expect(quote.platformCommissionDh, 5);
    expect(quote.driverEarningDh, 20);
  });
  test('distance rounds upward to next tenth', () {
    final quote = pricing.calculate(5.01);
    expect(quote.distanceKm, 5.1);
    expect(quote.customerTotalDh, 25.5);
  });
  test('rejects invalid distance', () {
    expect(() => pricing.calculate(0), throwsArgumentError);
    expect(() => pricing.calculate(double.nan), throwsArgumentError);
  });
}
