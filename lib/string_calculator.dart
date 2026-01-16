/// String Calculator - TDD Kata
class StringCalculator {
  /// Adds numbers from a string input
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final parts = numbers.split(',');
    return parts.map(int.parse).reduce((a, b) => a + b);
  }
}
