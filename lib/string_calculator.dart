/// String Calculator - TDD Kata
///
/// A simple calculator that adds numbers from a string input.
/// Supports custom delimiters, multiple delimiters, and various edge cases.
class StringCalculator {
  /// Adds numbers from a string input.
  ///
  /// Supported formats:
  /// - Empty string returns 0
  /// - Single number: "1" returns 1
  /// - Comma-separated: "1,2,3" returns 6
  /// - Newline delimiter: "1\n2,3" returns 6
  /// - Custom delimiter: "//;\n1;2" returns 3
  /// - Multi-char delimiter: "//[***]\n1***2***3" returns 6
  /// - Multiple delimiters: "//[*][%]\n1*2%3" returns 6
  ///
  /// Throws [Exception] for negative numbers.
  /// Throws [FormatException] for non-numeric values.
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    final parsed = _parseInput(numbers);
    final nums = _extractNumbers(parsed.numbersPart, parsed.delimiters);

    _validateNoNegatives(nums);

    return _sumValidNumbers(nums);
  }

  /// Parses input string to extract delimiters and numbers portion
  _ParsedInput _parseInput(String numbers) {
    if (!numbers.startsWith('//')) {
      return _ParsedInput(numbers, [',']);
    }

    final newlineIndex = numbers.indexOf('\n');
    final delimiterPart = numbers.substring(2, newlineIndex);
    final numbersPart = numbers.substring(newlineIndex + 1);
    final delimiters = _parseDelimiters(delimiterPart);

    return _ParsedInput(numbersPart, delimiters);
  }

  /// Parses delimiter specification into list of delimiters
  List<String> _parseDelimiters(String delimiterPart) {
    if (!delimiterPart.contains('[')) {
      return [delimiterPart];
    }

    final regex = RegExp(r'\[([^\]]+)\]');
    return regex
        .allMatches(delimiterPart)
        .map((match) => match.group(1)!)
        .toList();
  }

  /// Extracts numbers from string using regex-based splitting
  List<int> _extractNumbers(String numbersPart, List<String> delimiters) {
    // Build regex pattern that matches any delimiter or newline
    final escapedDelimiters = delimiters.map(_escapeRegex).toList();
    escapedDelimiters.add(r'\n');
    final pattern = RegExp(escapedDelimiters.join('|'));

    return numbersPart
        .split(pattern)
        .where((part) => part.isNotEmpty)
        .map(int.parse)
        .toList();
  }

  /// Escapes special regex characters in delimiter
  String _escapeRegex(String delimiter) {
    return delimiter.replaceAllMapped(
      RegExp(r'[.*+?^${}()|[\]\\]'),
      (match) => '\\${match.group(0)}',
    );
  }

  /// Validates that no negative numbers are present
  void _validateNoNegatives(List<int> nums) {
    final negatives = nums.where((n) => n < 0).toList();
    if (negatives.isNotEmpty) {
      throw Exception('negative numbers not allowed: ${negatives.join(', ')}');
    }
  }

  /// Sums all valid numbers (ignoring those > 1000)
  int _sumValidNumbers(List<int> nums) {
    return nums
        .where((n) => n <= 1000)
        .fold(0, (sum, n) => sum + n);
  }
}

/// Internal class to hold parsed input data
class _ParsedInput {
  final String numbersPart;
  final List<String> delimiters;

  _ParsedInput(this.numbersPart, this.delimiters);
}
