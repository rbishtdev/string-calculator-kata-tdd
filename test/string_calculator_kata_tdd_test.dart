import 'package:string_calculator_kata_tdd/string_calculator_kata_tdd.dart';
import 'package:test/test.dart';

void main() {
  test('returns 0 for empty string', () {
    final calculator = StringCalculator();
    expect(calculator.add(''), 0);
  });

  test('returns the number itself for single input', () {
    final calculator = StringCalculator();
    expect(calculator.add('5'), 5);
  });

  test('return sum of two comma-separated numbers', () {
    final calculator = StringCalculator();
    expect(calculator.add('1,3'), 4);
  });

  test('supports multiple numbers', () {
    final calculator = StringCalculator();
    expect(calculator.add('1,2,3,4,5,6,7,8,9,10'), 55);
  });
}
