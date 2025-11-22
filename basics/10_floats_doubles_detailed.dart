// 10_floats_doubles_detailed.dart
// Complete guide to Dart Floats (doubles) - syntax and built-in functions

import 'dart:math' as math;

void main() {
  print('=== DART FLOATS/DOUBLES COMPREHENSIVE GUIDE ===\n');
  
  // ========================================
  // FLOAT/DOUBLE CREATION & LITERALS
  // ========================================
  
  print('📊 FLOAT/DOUBLE CREATION:');
  
  // Different ways to create floating-point numbers
  double simpleFloat = 3.14;
  double negativeFloat = -2.5;
  double zero = 0.0;
  var inferredFloat = 42.7; // Type inferred as double
  
  // Scientific notation
  double scientific1 = 1.5e3;    // 1500.0
  double scientific2 = 2.5e-2;   // 0.025
  double scientific3 = 6.022e23; // Avogadro's number
  
  // Special double values
  double positiveInfinity = double.infinity;
  double negativeInfinity = double.negativeInfinity;
  double notANumber = double.nan;
  
  // From integers
  int intValue = 42;
  double fromInt = intValue.toDouble();
  
  // From strings
  double fromString = double.parse('123.45');
  double? tryFromString = double.tryParse('67.89');
  double? invalidParse = double.tryParse('not a number'); // null
  
  print('Simple float: $simpleFloat');
  print('Negative: $negativeFloat');
  print('Zero: $zero');
  print('Inferred: $inferredFloat');
  print('Scientific 1.5e3: $scientific1');
  print('Scientific 2.5e-2: $scientific2');
  print('Scientific 6.022e23: $scientific3');
  print('Positive infinity: $positiveInfinity');
  print('Negative infinity: $negativeInfinity');
  print('NaN: $notANumber');
  print('Int value: $intValue');
  print('From int: $fromInt');
  print('From string: $fromString');
  print('Try parse valid: $tryFromString');
  print('Try parse invalid: $invalidParse');
  print('');
  
  // ========================================
  // FLOAT/DOUBLE PROPERTIES
  // ========================================
  
  print('📋 PROPERTIES:');
  
  double testValue = 123.456789;
  
  print('Test value: $testValue');
  print('Is finite: ${testValue.isFinite}');
  print('Is infinite: ${testValue.isInfinite}');
  print('Is NaN: ${testValue.isNaN}');
  print('Is negative: ${testValue.isNegative}');
  print('Sign: ${testValue.sign}'); // 1.0 for positive, -1.0 for negative, 0.0 for zero
  print('Runtime type: ${testValue.runtimeType}');
  print('Hash code: ${testValue.hashCode}');
  
  // Testing special values
  print('\nSpecial value properties:');
  print('Infinity is finite: ${double.infinity.isFinite}');
  print('Infinity is infinite: ${double.infinity.isInfinite}');
  print('NaN is NaN: ${double.nan.isNaN}');
  print('(-5.0) is negative: ${(-5.0).isNegative}');
  print('');
  
  // ========================================
  // ARITHMETIC OPERATIONS
  // ========================================
  
  print('🧮 ARITHMETIC OPERATIONS:');
  
  double a = 10.5;
  double b = 3.2;
  
  print('a = $a, b = $b');
  print('Addition: a + b = ${a + b}');
  print('Subtraction: a - b = ${a - b}');
  print('Multiplication: a * b = ${a * b}');
  print('Division: a / b = ${a / b}');
  print('Integer division: a ~/ b = ${a ~/ b}');
  print('Modulo: a % b = ${a % b}');
  print('Power: a^b = ${math.pow(a, b)}');
  
  // Unary operations
  double c = -7.8;
  print('\nc = $c');
  print('Absolute value: |c| = ${c.abs()}');
  print('Negation: -c = ${-c}');
  
  // Increment/Decrement
  double counter = 5.5;
  print('\nCounter operations:');
  print('Initial: $counter');
  counter += 1.5;
  print('After += 1.5: $counter');
  counter -= 0.5;
  print('After -= 0.5: $counter');
  counter *= 2.0;
  print('After *= 2.0: $counter');
  counter /= 3.0;
  print('After /= 3.0: $counter');
  print('');
  
  // ========================================
  // COMPARISON OPERATIONS
  // ========================================
  
  print('⚖️ COMPARISON OPERATIONS:');
  
  double x = 5.5;
  double y = 3.3;
  double z = 5.5;
  
  print('x = $x, y = $y, z = $z');
  print('x == y: ${x == y}');
  print('x == z: ${x == z}');
  print('x != y: ${x != y}');
  print('x > y: ${x > y}');
  print('x < y: ${x < y}');
  print('x >= z: ${x >= z}');
  print('x <= y: ${x <= y}');
  
  // Comparing with tolerance (for floating-point precision)
  bool almostEqual(double a, double b, {double tolerance = 1e-10}) {
    return (a - b).abs() < tolerance;
  }
  
  double val1 = 0.1 + 0.2;
  double val2 = 0.3;
  print('\nFloating-point precision:');
  print('0.1 + 0.2 = $val1');
  print('0.3 = $val2');
  print('Are they equal? ${val1 == val2}');
  print('Are they almost equal? ${almostEqual(val1, val2)}');
  
  // Comparing special values
  print('\nSpecial value comparisons:');
  print('NaN == NaN: ${double.nan == double.nan}'); // Always false!
  print('NaN.isNaN: ${double.nan.isNaN}'); // Proper way to check NaN
  print('NaN.compareTo(NaN): ${double.nan.compareTo(double.nan)}'); // 0
  print('Infinity > 1000000: ${double.infinity > 1000000}');
  print('');
  
  // ========================================
  // ROUNDING & PRECISION
  // ========================================
  
  print('🔄 ROUNDING & PRECISION:');
  
  double preciseValue = 123.456789;
  
  print('Original: $preciseValue');
  print('Round: ${preciseValue.round()}');           // Nearest integer
  print('Round to double: ${preciseValue.roundToDouble()}'); // Nearest integer as double
  print('Floor: ${preciseValue.floor()}');           // Round down
  print('Floor to double: ${preciseValue.floorToDouble()}');
  print('Ceiling: ${preciseValue.ceil()}');          // Round up
  print('Ceiling to double: ${preciseValue.ceilToDouble()}');
  print('Truncate: ${preciseValue.truncate()}');     // Remove decimals
  print('Truncate to double: ${preciseValue.truncateToDouble()}');
  
  // Custom precision
  double customRound(double value, int decimals) {
    double factor = math.pow(10, decimals).toDouble();
    return (value * factor).round() / factor;
  }
  
  print('\nCustom precision:');
  print('Original: $preciseValue');
  print('2 decimals: ${customRound(preciseValue, 2)}');
  print('4 decimals: ${customRound(preciseValue, 4)}');
  print('');
  
  // ========================================
  // STRING CONVERSION & FORMATTING
  // ========================================
  
  print('📝 STRING CONVERSION:');
  
  double value = 123.456789;
  
  print('Value: $value');
  print('toString(): ${value.toString()}');
  print('toStringAsFixed(2): ${value.toStringAsFixed(2)}');
  print('toStringAsFixed(0): ${value.toStringAsFixed(0)}');
  print('toStringAsExponential(): ${value.toStringAsExponential()}');
  print('toStringAsExponential(2): ${value.toStringAsExponential(2)}');
  print('toStringAsPrecision(5): ${value.toStringAsPrecision(5)}');
  print('toStringAsPrecision(3): ${value.toStringAsPrecision(3)}');
  
  // Formatting large and small numbers
  double largeNumber = 1234567.89;
  double smallNumber = 0.000123456;
  
  print('\nFormatting examples:');
  print('Large number: $largeNumber');
  print('  Fixed(2): ${largeNumber.toStringAsFixed(2)}');
  print('  Exponential: ${largeNumber.toStringAsExponential(2)}');
  print('Small number: $smallNumber');
  print('  Fixed(8): ${smallNumber.toStringAsFixed(8)}');
  print('  Exponential: ${smallNumber.toStringAsExponential(2)}');
  print('');
  
  // ========================================
  // MATHEMATICAL FUNCTIONS
  // ========================================
  
  print('📐 MATHEMATICAL FUNCTIONS:');
  
  double angle = math.pi / 4; // 45 degrees in radians
  double number = 16.0;
  
  print('Angle (π/4): $angle');
  print('Number: $number');
  
  // Trigonometric functions
  print('\nTrigonometric:');
  print('sin(π/4): ${math.sin(angle)}');
  print('cos(π/4): ${math.cos(angle)}');
  print('tan(π/4): ${math.tan(angle)}');
  print('asin(0.5): ${math.asin(0.5)}');
  print('acos(0.5): ${math.acos(0.5)}');
  print('atan(1): ${math.atan(1)}');
  
  // Exponential and logarithmic functions
  print('\nExponential & Logarithmic:');
  print('exp(1): ${math.exp(1)}');                    // e^1
  print('log(e): ${math.log(math.e)}');               // Natural log
  print('log(100) / log(10): ${math.log(100) / math.log(10)}'); // Log base 10
  print('sqrt(16): ${math.sqrt(number)}');
  print('pow(2, 3): ${math.pow(2, 3)}');
  
  // Other useful functions
  print('\nOther functions:');
  print('min(3.5, 2.8): ${math.min(3.5, 2.8)}');
  print('max(3.5, 2.8): ${math.max(3.5, 2.8)}');
  print('abs(-5.7): ${(-5.7).abs()}');
  
  // Constants
  print('\nMathematical constants:');
  print('π (pi): ${math.pi}');
  print('e: ${math.e}');
  print('ln(2): ${math.ln2}');
  print('ln(10): ${math.ln10}');
  print('log₂(e): ${math.log2e}');
  print('log₁₀(e): ${math.log10e}');
  print('sqrt(2): ${math.sqrt2}');
  print('sqrt(1/2): ${math.sqrt1_2}');
  print('');
  
  // ========================================
  // RANDOM NUMBERS
  // ========================================
  
  print('🎲 RANDOM NUMBERS:');
  
  math.Random random = math.Random();
  
  print('Random double [0.0, 1.0): ${random.nextDouble()}');
  print('Random double [0.0, 1.0): ${random.nextDouble()}');
  
  // Random in range
  double randomInRange(double min, double max) {
    return min + random.nextDouble() * (max - min);
  }
  
  print('Random in [5.0, 15.0): ${randomInRange(5.0, 15.0)}');
  print('Random in [-10.0, 10.0): ${randomInRange(-10.0, 10.0)}');
  
  // Seeded random for reproducible results
  math.Random seededRandom = math.Random(42);
  print('Seeded random 1: ${seededRandom.nextDouble()}');
  print('Seeded random 2: ${seededRandom.nextDouble()}');
  print('');
  
  // ========================================
  // VALIDATION & ERROR HANDLING
  // ========================================
  
  print('✅ VALIDATION & ERROR HANDLING:');
  
  // Safe parsing
  List<String> testValues = ['123.45', '-67.89', '1.5e3', 'not_a_number', 'infinity'];
  
  print('Parsing test values:');
  for (String testStr in testValues) {
    double? parsed = double.tryParse(testStr);
    if (parsed != null) {
      print('  "$testStr" -> $parsed (${parsed.runtimeType})');
    } else {
      print('  "$testStr" -> Failed to parse');
    }
  }
  
  // Validation functions
  bool isValidFloat(String str) {
    return double.tryParse(str) != null;
  }
  
  bool isInRange(double value, double min, double max) {
    return value >= min && value <= max && value.isFinite;
  }
  
  bool isPositive(double value) {
    return value > 0 && value.isFinite;
  }
  
  print('\nValidation examples:');
  print('isValidFloat("123.45"): ${isValidFloat("123.45")}');
  print('isValidFloat("abc"): ${isValidFloat("abc")}');
  print('isInRange(5.5, 0, 10): ${isInRange(5.5, 0, 10)}');
  print('isInRange(15.5, 0, 10): ${isInRange(15.5, 0, 10)}');
  print('isPositive(5.7): ${isPositive(5.7)}');
  print('isPositive(-3.2): ${isPositive(-3.2)}');
  print('');
  
  // ========================================
  // PRACTICAL EXAMPLES
  // ========================================
  
  print('💼 PRACTICAL EXAMPLES:');
  
  // Distance calculation
  double distance(double x1, double y1, double x2, double y2) {
    double dx = x2 - x1;
    double dy = y2 - y1;
    return math.sqrt(dx * dx + dy * dy);
  }
  
  double dist = distance(0, 0, 3, 4);
  print('Distance between (0,0) and (3,4): $dist');
  
  // Area of circle
  double circleArea(double radius) {
    return math.pi * radius * radius;
  }
  
  print('Area of circle with radius 5: ${circleArea(5.0)}');
  
  // Compound interest calculation
  double compoundInterest(double principal, double rate, int times, double years) {
    return principal * math.pow((1 + rate / times), times * years);
  }
  
  double finalAmount = compoundInterest(1000, 0.05, 12, 2);
  print('Compound interest: \$1000 at 5% for 2 years = \$${finalAmount.toStringAsFixed(2)}');
  
  // Temperature conversion
  double celsiusToFahrenheit(double celsius) {
    return (celsius * 9 / 5) + 32;
  }
  
  double fahrenheitToCelsius(double fahrenheit) {
    return (fahrenheit - 32) * 5 / 9;
  }
  
  print('25°C in Fahrenheit: ${celsiusToFahrenheit(25)}°F');
  print('77°F in Celsius: ${fahrenheitToCelsius(77)}°C');
  
  // Statistical calculations
  List<double> scores = [85.5, 92.3, 78.9, 95.1, 88.7, 91.2];
  
  double average = scores.reduce((a, b) => a + b) / scores.length;
  double max = scores.reduce(math.max);
  double min = scores.reduce(math.min);
  
  print('\nStatistics for scores: $scores');
  print('Average: ${average.toStringAsFixed(2)}');
  print('Maximum: $max');
  print('Minimum: $min');
  print('Range: ${(max - min).toStringAsFixed(2)}');
  print('');
  
  // ========================================
  // PERFORMANCE TIPS
  // ========================================
  
  print('⚡ PERFORMANCE TIPS:');
  
  print('✓ Use int when possible for better performance');
  print('✓ Be aware of floating-point precision limitations');
  print('✓ Use almostEqual() for floating-point comparisons');
  print('✓ Prefer double.tryParse() over try-catch with double.parse()');
  print('✓ Use appropriate precision for string formatting');
  print('✓ Cache expensive mathematical calculations');
  print('✓ Use const for mathematical constants');
  
  print('\n🎉 Float/Double guide complete!');
}

/*
FLOAT/DOUBLE METHOD SUMMARY:

CREATION:
- Literals: 3.14, 1.5e3, double.infinity, double.nan
- Conversion: .toDouble(), double.parse(), double.tryParse()

PROPERTIES:
- .isFinite, .isInfinite, .isNaN, .isNegative, .sign

ARITHMETIC:
- +, -, *, /, ~/, %, .abs()
- math.pow(), math.sqrt(), math.min(), math.max()

ROUNDING:
- .round(), .floor(), .ceil(), .truncate()
- .roundToDouble(), .floorToDouble(), etc.

STRING CONVERSION:
- .toString(), .toStringAsFixed(), .toStringAsExponential()
- .toStringAsPrecision()

MATHEMATICAL:
- Trigonometric: math.sin(), math.cos(), math.tan()
- Exponential: math.exp(), math.log()
- Constants: math.pi, math.e

VALIDATION:
- double.tryParse() for safe parsing
- .isFinite, .isNaN for validity checks
- Custom validation functions
*/