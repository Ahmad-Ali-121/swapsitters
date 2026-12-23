import 'package:family_app/features/wallet/domain/models/points.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Points', () {
    test('stores the value it is given', () {
      expect(Points(20).value, 20);
    });

    test('rejects a negative value', () {
      expect(() => Points(-1), throwsArgumentError);
    });

    test('Points.zero has the value 0', () {
      expect(Points.zero.value, 0);
    });

    test('adding two amounts gives the sum', () {
      expect(Points(20) + Points(30), Points(50));
    });

    test('subtracting gives the difference', () {
      expect(Points(50) - Points(30), Points(20));
    });

    test('subtracting more than you have throws', () {
      expect(() => Points(20) - Points(30), throwsArgumentError);
    });

    test('canAfford is true when you have more than the cost', () {
      expect(Points(30).canAfford(Points(20)), true);
    });

    test('canAfford is true when you have exactly the cost', () {
      expect(Points(20).canAfford(Points(20)), true);
    });

    test('canAfford is false when you have less than the cost', () {
      expect(Points(20).canAfford(Points(30)), false);
    });

    test('two Points with the same value are equal', () {
      expect(Points(20), Points(20));
    });

    test('toString shows the value and "pts"', () {
      expect(Points(45).toString(), '45 pts');
    });
  });
}
