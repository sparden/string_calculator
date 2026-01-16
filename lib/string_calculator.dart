/// String Calculator - TDD Kata
class StringCalculator {
  /// Adds numbers from a string input
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    String delimiter = ',';
    String numbersPart = numbers;

    // Check for custom delimiter format: //[delimiter]\n or //delimiter\n
    if (numbers.startsWith('//')) {
      final newlineIndex = numbers.indexOf('\n');
      final delimiterPart = numbers.substring(2, newlineIndex);
      numbersPart = numbers.substring(newlineIndex + 1);

      // Handle bracket-enclosed delimiter format: //[delimiter]\n
      if (delimiterPart.startsWith('[') && delimiterPart.endsWith(']')) {
        delimiter = delimiterPart.substring(1, delimiterPart.length - 1);
      } else {
        delimiter = delimiterPart;
      }
    }

    // Replace newlines with the delimiter to normalize
    final normalized = numbersPart.replaceAll('\n', delimiter);
    final parts = normalized.split(delimiter);
    final nums = parts.map(int.parse).toList();

    // Check for negative numbers
    final negatives = nums.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception('negative numbers not allowed: ${negatives.join(', ')}');
    }

    // Filter out numbers greater than 1000
    final validNums = nums.where((n) => n <= 1000).toList();
    if (validNums.isEmpty) return 0;

    return validNums.reduce((a, b) => a + b);
  }
}
