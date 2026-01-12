class StringCalculator {
  int add(String number) {
    if(number.isEmpty) return 0;

    List<String> numbers = _extractNumber(number);

    return numbers
          .map(int.parse)
          .fold(0, (sum, value) => sum + value);
  }

  List<String> _extractNumber(String number) {
    String delimiterPattern = r'[,\n]';

    if (number.startsWith('//')) {
      final parts = number.split('\n');
      final customDelimiter = RegExp.escape(parts[0].substring(2));
      delimiterPattern = '[$customDelimiter\n]';
      number = parts[1];
    }

    return number.split(RegExp(delimiterPattern));
  }
}

