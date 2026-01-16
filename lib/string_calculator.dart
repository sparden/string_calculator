/// String Calculator - TDD Kata
class StringCalculator {
  /// Adds numbers from a string input
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    String delimiter = ',';
    String numbersPart = numbers;

    // Check for custom delimiter format: //[delimiter]\n
    if (numbers.startsWith('//')) {
      final newlineIndex = numbers.indexOf('\n');
      delimiter = numbers.substring(2, newlineIndex);
      numbersPart = numbers.substring(newlineIndex + 1);
    }

    // Replace newlines with the delimiter to normalize
    final normalized = numbersPart.replaceAll('\n', delimiter);
    final parts = normalized.split(delimiter);
    return parts.map(int.parse).reduce((a, b) => a + b);
  }
}
