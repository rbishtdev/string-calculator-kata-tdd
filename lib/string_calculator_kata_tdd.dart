class StringCalculator {
  int add(String number) {
    if(number.isEmpty) return 0;

    final parts = number.split(RegExp(r'[,\n]'));
    return parts
          .map(int.parse)
          .fold(0, (sum, value) => sum + value);
  }
}

