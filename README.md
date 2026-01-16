# String Calculator - TDD Kata

A Test-Driven Development (TDD) implementation of the String Calculator Kata for the Incubyte assessment.

## Overview

This project demonstrates software craftsmanship by implementing the String Calculator using TDD principles (Red-Green-Refactor cycle).

## Features

- Add numbers from a comma-separated string
- Support for newline delimiters
- Support for custom delimiters
- Validation for negative numbers
- Ignore numbers greater than 1000
- Support for multiple delimiters of any length

## Running Tests

```bash
dart pub get
dart test
```

## TDD Approach

Each feature was implemented following the TDD cycle:
1. **RED**: Write a failing test
2. **GREEN**: Write minimal code to pass the test
3. **REFACTOR**: Improve code quality while keeping tests green

## References

- [Roy Osherove's TDD Kata 1](https://osherove.com/tdd-kata-1)
- [Incubyte TDD Assessment](https://blog.incubyte.co/blog/tdd-assessment/)
