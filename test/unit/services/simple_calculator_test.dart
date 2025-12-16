import 'package:flutter_test/flutter_test.dart';
import 'package:simple_calculator/services/index.dart';

void main() {
  late SimpleCalculatorService service;

  // initialize the service
  setUp(() {
    service = SimpleCalculatorService();
  });

  // test the service
  group('SimpleCalculator', () {
    test('returns 0 for empty string', () {
      expect(service.add(''), 0);
    });

    test('returns the same number for single number', () {
      expect(service.add('5'), 5);
    });

    test('returns sum for two comma-separated numbers', () {
      expect(service.add('1,5'), 6);
    });

    test('returns sum for multiple comma-separated numbers', () {
      expect(service.add('1,2,3,4,5'), 15);
    });

    test('throws exception for negative number', () {
      expect(() => service.add('-1,2'), throwsException);
    });

    test('handles new lines between numbers', () {
      expect(service.add('1\n2,3'), 6);
    });

    test('handle delimiter in numbers', () {
      expect(service.add('//;\n1;2'), 3);
    });

    test('handle some other delimiter in numbers', () {
      expect(service.add('//;\n1;2;3;4'), 10);
    });
  });
}
