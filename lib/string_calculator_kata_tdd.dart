class StringCalculator {
  int add(String number) {
    if(number.isEmpty) return 0;

    List<String> numbers = _extractNumber(number);
    final values = numbers.map(int.parse).toList();

    final negatives = values.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception('negative numbers not allowed ${negatives.join(',')}');
    }

    return numbers
          .map(int.parse)
        .where((n) => n <= 1000)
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

