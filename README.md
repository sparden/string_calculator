# String Calculator - TDD Kata

A Test-Driven Development (TDD) implementation of the String Calculator Kata for the Incubyte assessment.

## Overview

This project demonstrates software craftsmanship by implementing the String Calculator using strict TDD principles following the **Red-Green-Refactor** cycle. Each feature was developed incrementally with failing tests first, minimal implementation second, and refactoring third.

## Features

| Feature | Description | Example |
| ------- | ----------- | ------- |
| Empty string | Returns 0 for empty input | `add("")` → `0` |
| Single number | Returns the number itself | `add("1")` → `1` |
| Two numbers | Sums comma-separated numbers | `add("1,2")` → `3` |
| Multiple numbers | Handles any amount of numbers | `add("1,2,3,4,5")` → `15` |
| Newline delimiter | Supports `\n` as delimiter | `add("1\n2,3")` → `6` |
| Custom delimiter | Format: `//[delimiter]\n` | `add("//;\n1;2")` → `3` |
| Multi-char delimiter | Delimiters of any length | `add("//[***]\n1***2***3")` → `6` |
| Multiple delimiters | Multiple custom delimiters | `add("//[*][%]\n1*2%3")` → `6` |
| Negative validation | Throws exception with all negatives | `add("1,-2,-3")` → Exception |
| Ignore > 1000 | Numbers > 1000 are ignored | `add("2,1001")` → `2` |
| Edge cases | Handles leading/trailing delimiters | `add(",1,2,")` → `3` |

## Installation

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/string-calculator-tdd.git
cd string-calculator-tdd

# Install dependencies
dart pub get
```

## Running Tests

```bash
# Run all tests
dart test

# Run tests with verbose output
dart test -r expanded
```

## Usage Examples

```dart
import 'package:string_calculator/string_calculator.dart';

void main() {
  final calculator = StringCalculator();

  // Basic usage
  print(calculator.add(''));           // Output: 0
  print(calculator.add('1'));          // Output: 1
  print(calculator.add('1,2,3'));      // Output: 6

  // With newline delimiter
  print(calculator.add('1\n2\n3'));    // Output: 6

  // With custom delimiter
  print(calculator.add('//;\n1;2;3')); // Output: 6

  // With multiple delimiters
  print(calculator.add('//[*][%]\n1*2%3')); // Output: 6

  // Numbers > 1000 are ignored
  print(calculator.add('1,1001,2'));   // Output: 3

  // Negative numbers throw exception
  try {
    calculator.add('1,-2,-3');
  } catch (e) {
    print(e); // Output: Exception: negative numbers not allowed: -2, -3
  }
}
```

## TDD Approach

This project strictly follows the TDD methodology:

### The Red-Green-Refactor Cycle

```text
┌─────────────────────────────────────────────────────────────┐
│                                                             │
│    ┌─────────┐      ┌─────────┐      ┌──────────┐          │
│    │   RED   │ ───▶ │  GREEN  │ ───▶ │ REFACTOR │ ──┐      │
│    │  Write  │      │  Write  │      │  Improve │   │      │
│    │ failing │      │ minimal │      │   code   │   │      │
│    │  test   │      │  code   │      │ quality  │   │      │
│    └─────────┘      └─────────┘      └──────────┘   │      │
│         ▲                                           │      │
│         └───────────────────────────────────────────┘      │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

### Commit Flow

Each feature follows this commit pattern:

1. **test(RED):** Write a failing test
2. **feat(GREEN):** Implement minimal code to pass
3. **refactor(REFACTOR):** Improve code quality

## Design Decisions

### 1. Regex-Based Delimiter Parsing

Instead of iterative string replacement (which can fail with overlapping delimiters), the implementation uses regex-based splitting:

```dart
// Build regex pattern that matches any delimiter
final pattern = RegExp(escapedDelimiters.join('|'));
return numbersPart.split(pattern)...
```

**Why?** This approach:

- Handles overlapping delimiters safely
- Is more performant for multiple delimiters
- Follows functional programming principles

### 2. Single Responsibility Principle

The main `add()` method delegates to specialized private methods:

- `_parseInput()` - Extracts delimiters and numbers portion
- `_parseDelimiters()` - Parses delimiter specification
- `_extractNumbers()` - Splits and converts to integers
- `_validateNoNegatives()` - Validation logic
- `_sumValidNumbers()` - Filtering and summation

### 3. Functional Style

The implementation favors functional transformations over imperative loops:

```dart
// Functional approach (used)
return nums.where((n) => n <= 1000).fold(0, (sum, n) => sum + n);

// vs Imperative approach (avoided)
int sum = 0;
for (var n in nums) {
  if (n <= 1000) sum += n;
}
return sum;
```

## Project Structure

```text
string_calculator/
├── lib/
│   └── string_calculator.dart    # Main implementation
├── test/
│   └── string_calculator_test.dart  # Test suite (15 tests)
├── pubspec.yaml                  # Project dependencies
├── README.md                     # This file
└── .gitignore                    # Git ignore rules
```

## Test Coverage

| Test Category | Tests | Status |
| ------------- | ----- | ------ |
| Basic operations | 4 | ✅ |
| Delimiter handling | 5 | ✅ |
| Validation | 2 | ✅ |
| Edge cases | 4 | ✅ |
| **Total** | **15** | ✅ |

## References

- [Roy Osherove's TDD Kata 1](https://osherove.com/tdd-kata-1) - Original kata specification
- [Incubyte TDD Assessment](https://blog.incubyte.co/blog/tdd-assessment/) - Assessment guidelines
- [TDD Best Practices Video](https://www.youtube.com/watch?v=qkblc5WRn-U) - Recommended learning resource

## Author

Developed following TDD best practices for the Incubyte technical assessment.

## License

MIT License - Feel free to use this as a reference for learning TDD.
