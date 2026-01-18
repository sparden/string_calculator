import 'package:test/test.dart';
import 'package:string_calculator/string_calculator.dart';

void main() {
  late StringCalculator calculator;

  setUp(() {
    calculator = StringCalculator();
  });

  group('StringCalculator', () {
    group('Basic Operations', () {
      test('should return 0 for empty string', () {
        expect(calculator.add(''), equals(0));
      });

      test('should return the number for a single number', () {
        expect(calculator.add('1'), equals(1));
      });

      test('should return sum of two comma-separated numbers', () {
        expect(calculator.add('1,2'), equals(3));
      });

      test('should handle unknown amount of numbers', () {
        expect(calculator.add('1,2,3,4,5'), equals(15));
      });
    });

    group('Delimiter Handling', () {
      test('should handle newline as delimiter', () {
        expect(calculator.add('1\n2,3'), equals(6));
      });

      test('should support custom delimiter', () {
        expect(calculator.add('//;\n1;2'), equals(3));
      });

      test('should support delimiters of any length', () {
        expect(calculator.add('//[***]\n1***2***3'), equals(6));
      });

      test('should support multiple delimiters', () {
        expect(calculator.add('//[*][%]\n1*2%3'), equals(6));
      });

      test('should support multiple delimiters with length > 1', () {
        expect(calculator.add('//[**][%%]\n1**2%%3'), equals(6));
      });
    });

    group('Validation', () {
      test('should throw exception for negative number', () {
        expect(
          () => calculator.add('1,-2,3'),
          throwsA(predicate((e) =>
              e is Exception &&
              e.toString().contains('negative numbers not allowed: -2'))),
        );
      });

      test('should throw exception for multiple negative numbers', () {
        expect(
          () => calculator.add('1,-2,3,-4'),
          throwsA(predicate((e) =>
              e is Exception &&
              e.toString().contains('negative numbers not allowed: -2, -4'))),
        );
      });

      test('should throw FormatException for invalid input', () {
        expect(
          () => calculator.add('1,a,3'),
          throwsA(isA<FormatException>()),
        );
      });
    });

    group('Edge Cases', () {
      test('should ignore numbers greater than 1000', () {
        expect(calculator.add('2,1001'), equals(2));
        expect(calculator.add('1000,1001,6'), equals(1006));
      });

      test('should include 1000 but exclude 1001 (boundary test)', () {
        expect(calculator.add('1000'), equals(1000));
        expect(calculator.add('1001'), equals(0));
        expect(calculator.add('999,1000,1001'), equals(1999));
      });

      test('should handle leading and trailing delimiters', () {
        expect(calculator.add(',1,2,'), equals(3));
        expect(calculator.add(',,1,,2,,'), equals(3));
      });

      test('should handle only delimiters (no numbers)', () {
        expect(calculator.add(',,,'), equals(0));
      });

      test('should handle whitespace in numbers', () {
        expect(calculator.add(' 1 , 2 '), equals(3));
      });
    });
  });
}
