import 'package:string_calculator_kata_tdd/string_calculator_kata_tdd.dart';
import 'package:test/test.dart';

void main() {
  test('returns 0 for empty string', () {
    final calculator = StringCalculator();
    expect(calculator.add(''), 0);
  });
}
