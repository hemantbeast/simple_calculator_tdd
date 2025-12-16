class SimpleCalculatorService {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    var delimiterPattern = r'[,\n]';
    var numberString = numbers;

    // handle delimiter
    if (numbers.startsWith('//')) {
      final parts = numbers.split('\n');
      var delimiter = parts[0];

      final customDelimiter = delimiter.substring(2);
      delimiterPattern = RegExp.escape(customDelimiter);

      numberString = numbers.substring(delimiter.length + 1);
    }

    final list =
        numberString //maintain code format
            .split(RegExp(delimiterPattern))
            .where((e) => e.isNotEmpty)
            .map((e) => int.parse(e.trim()))
            .toList();

    final negatives = list.where((e) => e < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception('Negative numbers are not allowed ${negatives.join(', ')}');
    }

    return list.reduce((a, b) => a + b);
  }
}
