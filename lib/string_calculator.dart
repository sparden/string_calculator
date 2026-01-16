/// String Calculator - TDD Kata
class StringCalculator {
  /// Adds numbers from a string input
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    // Replace newlines with commas to normalize delimiters
    final normalized = numbers.replaceAll('\n', ',');
    final parts = normalized.split(',');
    return parts.map(int.parse).reduce((a, b) => a + b);
  }
}
