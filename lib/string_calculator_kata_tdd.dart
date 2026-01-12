class StringCalculator {
  int add(String number) {
    if(number.isEmpty) return 0;

    List<String> parts = _extractDelimiter(number);

    return parts
          .map(int.parse)
          .fold(0, (sum, value) => sum + value);
  }

  List<String> _extractDelimiter(String number) {
    String delimiterPattern = r'[,\n]';

    if (number.startsWith('//')) {
      final parts = number.split('\n');
      final customDelimiter = RegExp.escape(parts[0].substring(2));
      delimiterPattern = '[$customDelimiter\n]';
      number = parts[1];
    }

    final parts = number.split(RegExp(delimiterPattern));
    return parts;
  }
}

