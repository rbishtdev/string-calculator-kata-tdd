import 'package:string_calculator_kata_tdd/string_calculator_kata_tdd.dart';

void main(List<String> arguments) {
  final calculator = StringCalculator();

  print(calculator.add(""));
  print(calculator.add("5"));
  print(calculator.add("1,3"));
  print(calculator.add("1,2,3,4,5,6,7,8,9,10"));
  print(calculator.add("1\n2,3,4\n5"));
  print(calculator.add("//;\n1;2;5"));
  print(calculator.add("2,3,1001,1000"));

  try {
    calculator.add("1,-2,3");
  } catch (e) {
    print(e);
  }
}
