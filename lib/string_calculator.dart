/// String Calculator - TDD Kata
class StringCalculator {
  /// Adds numbers from a string input
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    String numbersPart = numbers;
    List<String> delimiters = [','];

    // Check for custom delimiter format: //[delimiter]\n or //delimiter\n
    if (numbers.startsWith('//')) {
      final newlineIndex = numbers.indexOf('\n');
      final delimiterPart = numbers.substring(2, newlineIndex);
      numbersPart = numbers.substring(newlineIndex + 1);

      // Handle bracket-enclosed delimiter format: //[delim1][delim2]...\n
      if (delimiterPart.contains('[')) {
        delimiters = _extractDelimiters(delimiterPart);
      } else {
        delimiters = [delimiterPart];
      }
    }

    // Replace all delimiters with the first one to normalize
    String normalized = numbersPart.replaceAll('\n', delimiters.first);
    for (final delim in delimiters.skip(1)) {
      normalized = normalized.replaceAll(delim, delimiters.first);
    }
    final parts = normalized.split(delimiters.first);
    final nums = parts
        .where((part) => part.isNotEmpty)
        .map(int.parse)
        .toList();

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

  /// Extract multiple delimiters from format like [delim1][delim2]
  List<String> _extractDelimiters(String delimiterPart) {
    final delimiters = <String>[];
    final regex = RegExp(r'\[([^\]]+)\]');
    for (final match in regex.allMatches(delimiterPart)) {
      delimiters.add(match.group(1)!);
    }
    return delimiters;
  }
}
