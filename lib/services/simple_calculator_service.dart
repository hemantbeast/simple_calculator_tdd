class SimpleCalculatorService {
  int add(String numbers) {
    if (numbers.isEmpty) {
      return 0;
    }

    final list =
        numbers //maintain code format
            .split(',')
            .where((e) => e.isNotEmpty)
            .map((e) => int.parse(e))
            .toList();

    if (list.any((e) => e < 0)) {
      throw Exception('Negative numbers are not allowed');
    }

    return list.reduce((a, b) => a + b);
  }
}
