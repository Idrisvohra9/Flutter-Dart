// 14_float_problems.dart
// Float/Double mathematical problems with solutions

import 'dart:math' as math;

// Point class for distance calculations
class Point {
  final double x, y;
  Point(this.x, this.y);
  
  double distanceTo(Point other) {
    double dx = x - other.x;
    double dy = y - other.y;
    return math.sqrt(dx * dx + dy * dy);
  }
  
  @override
  String toString() => '($x, $y)';
}

void main() {
  print('=== FLOAT/DOUBLE PROBLEMS & SOLUTIONS ===\n');
  
  // Problem 1: Currency Rounding
  print('🎯 Problem 1: Currency Rounding and Calculations');
  double price1 = 19.99;
  double price2 = 25.47;
  double taxRate = 0.08;
  
  double subtotal = price1 + price2;
  double tax = subtotal * taxRate;
  double total = subtotal + tax;
  
  print('Price 1: \$${price1.toStringAsFixed(2)}');
  print('Price 2: \$${price2.toStringAsFixed(2)}');
  print('Subtotal: \$${subtotal.toStringAsFixed(2)}');
  print('Tax (8%): \$${tax.toStringAsFixed(2)}');
  print('Total: \$${total.toStringAsFixed(2)}');
  
  // Round to nearest cent
  double roundToCent(double amount) {
    return (amount * 100).round() / 100;
  }
  
  print('Total rounded to cent: \$${roundToCent(total)}');
  
  // Problem 2: Temperature Conversions
  print('\n🎯 Problem 2: Temperature Conversions');
  List<double> celsiusTemps = [0, 25, 30, 100, -10, -273.15];
  
  double celsiusToFahrenheit(double celsius) {
    return (celsius * 9 / 5) + 32;
  }
  
  double celsiusToKelvin(double celsius) {
    return celsius + 273.15;
  }
  
  double fahrenheitToCelsius(double fahrenheit) {
    return (fahrenheit - 32) * 5 / 9;
  }
  
  print('Temperature conversions:');
  for (double temp in celsiusTemps) {
    double fahrenheit = celsiusToFahrenheit(temp);
    double kelvin = celsiusToKelvin(temp);
    print('  ${temp}°C = ${fahrenheit.toStringAsFixed(1)}°F = ${kelvin.toStringAsFixed(1)}K');
  }
  
  // Problem 3: Distance Calculations
  print('\n🎯 Problem 3: Distance and Area Calculations');
  
  // Distance calculations with Point class defined above
  Point p1 = Point(0, 0);
  Point p2 = Point(3, 4);
  Point p3 = Point(1, 1);
  
  print('Points: $p1, $p2, $p3');
  print('Distance p1 to p2: ${p1.distanceTo(p2).toStringAsFixed(2)}');
  print('Distance p2 to p3: ${p2.distanceTo(p3).toStringAsFixed(2)}');
  
  // Circle area and circumference
  double radius = 5.5;
  double area = math.pi * radius * radius;
  double circumference = 2 * math.pi * radius;
  
  print('Circle with radius $radius:');
  print('  Area: ${area.toStringAsFixed(2)}');
  print('  Circumference: ${circumference.toStringAsFixed(2)}');
  
  // Problem 4: Financial Calculations
  print('\n🎯 Problem 4: Financial Calculations');
  
  // Compound interest
  double principal = 1000.0;
  double annualRate = 0.05;
  int years = 10;
  int compoundingFreq = 12; // Monthly
  
  double compoundInterest = principal * math.pow((1 + annualRate / compoundingFreq), compoundingFreq * years);
  double simpleInterest = principal * (1 + annualRate * years);
  
  print('Principal: \$${principal.toStringAsFixed(2)}');
  print('Rate: ${(annualRate * 100)}% annually');
  print('Time: $years years');
  print('Simple interest: \$${simpleInterest.toStringAsFixed(2)}');
  print('Compound interest (monthly): \$${compoundInterest.toStringAsFixed(2)}');
  print('Difference: \$${(compoundInterest - simpleInterest).toStringAsFixed(2)}');
  
  // Loan payment calculation
  double loanAmount = 250000.0;
  double monthlyRate = 0.04 / 12; // 4% annual, monthly
  int loanMonths = 30 * 12; // 30 years
  
  double monthlyPayment = loanAmount * 
      (monthlyRate * math.pow(1 + monthlyRate, loanMonths)) /
      (math.pow(1 + monthlyRate, loanMonths) - 1);
  
  double totalPayment = monthlyPayment * loanMonths;
  double totalInterest = totalPayment - loanAmount;
  
  print('\nLoan calculation:');
  print('Loan amount: \$${loanAmount.toStringAsFixed(2)}');
  print('Monthly payment: \$${monthlyPayment.toStringAsFixed(2)}');
  print('Total payment: \$${totalPayment.toStringAsFixed(2)}');
  print('Total interest: \$${totalInterest.toStringAsFixed(2)}');
  
  // Problem 5: Statistical Analysis
  print('\n🎯 Problem 5: Statistical Analysis');
  List<double> data = [85.5, 92.3, 78.9, 95.1, 88.7, 91.2, 83.4, 89.6, 94.8, 87.3];
  
  print('Data: $data');
  
  // Basic statistics
  double mean = data.reduce((a, b) => a + b) / data.length;
  double max = data.reduce(math.max);
  double min = data.reduce(math.min);
  double range = max - min;
  
  print('Mean: ${mean.toStringAsFixed(2)}');
  print('Max: $max');
  print('Min: $min');
  print('Range: ${range.toStringAsFixed(2)}');
  
  // Standard deviation
  double variance = data.map((x) => math.pow(x - mean, 2)).reduce((a, b) => a + b) / data.length;
  double standardDeviation = math.sqrt(variance);
  
  print('Variance: ${variance.toStringAsFixed(2)}');
  print('Standard deviation: ${standardDeviation.toStringAsFixed(2)}');
  
  // Median
  List<double> sorted = [...data]..sort();
  double median;
  int middle = sorted.length ~/ 2;
  if (sorted.length % 2 == 0) {
    median = (sorted[middle - 1] + sorted[middle]) / 2;
  } else {
    median = sorted[middle];
  }
  print('Median: $median');
  
  // Problem 6: Trigonometric Functions
  print('\n🎯 Problem 6: Trigonometric Calculations');
  List<double> angles = [0, 30, 45, 60, 90]; // degrees
  
  print('Trigonometric values:');
  print('Angle\tSin\tCos\tTan');
  for (double angle in angles) {
    double radians = angle * math.pi / 180;
    double sinValue = math.sin(radians);
    double cosValue = math.cos(radians);
    double tanValue = angle == 90 ? double.infinity : math.tan(radians);
    
    print('${angle.toStringAsFixed(0)}°\t'
          '${sinValue.toStringAsFixed(3)}\t'
          '${cosValue.toStringAsFixed(3)}\t'
          '${tanValue.isInfinite ? "∞" : tanValue.toStringAsFixed(3)}');
  }
  
  // Problem 7: Number Precision and Rounding
  print('\n🎯 Problem 7: Precision and Rounding');
  double preciseNumber = 123.456789;
  
  print('Original: $preciseNumber');
  print('Rounded: ${preciseNumber.round()}');
  print('Floor: ${preciseNumber.floor()}');
  print('Ceiling: ${preciseNumber.ceil()}');
  print('Truncated: ${preciseNumber.truncate()}');
  
  // Custom rounding to decimal places
  double roundToPlaces(double value, int places) {
    double factor = math.pow(10, places).toDouble();
    return (value * factor).round() / factor;
  }
  
  print('Rounded to 2 places: ${roundToPlaces(preciseNumber, 2)}');
  print('Rounded to 4 places: ${roundToPlaces(preciseNumber, 4)}');
  
  // Floating point precision issues
  double a = 0.1;
  double b = 0.2;
  double c = 0.3;
  double sum = a + b;
  
  print('\nFloating point precision:');
  print('0.1 + 0.2 = $sum');
  print('Is equal to 0.3? ${sum == c}');
  print('Difference: ${(sum - c).abs()}');
  
  // Safe comparison
  bool almostEqual(double x, double y, {double tolerance = 1e-10}) {
    return (x - y).abs() < tolerance;
  }
  
  print('Almost equal? ${almostEqual(sum, c)}');
  
  // Problem 8: Unit Conversions
  print('\n🎯 Problem 8: Unit Conversions');
  
  // Length conversions
  double meters = 1000;
  double kilometers = meters / 1000;
  double feet = meters * 3.28084;
  double miles = meters / 1609.34;
  
  print('${meters}m = ${kilometers}km = ${feet.toStringAsFixed(2)}ft = ${miles.toStringAsFixed(3)}mi');
  
  // Weight conversions
  double kilograms = 75.5;
  double pounds = kilograms * 2.20462;
  double ounces = pounds * 16;
  
  print('${kilograms}kg = ${pounds.toStringAsFixed(2)}lbs = ${ounces.toStringAsFixed(1)}oz');
  
  // Volume conversions
  double liters = 3.5;
  double gallons = liters * 0.264172;
  double cups = liters * 4.22675;
  
  print('${liters}L = ${gallons.toStringAsFixed(2)}gal = ${cups.toStringAsFixed(2)}cups');
  
  // Problem 9: Numerical Methods
  print('\n🎯 Problem 9: Numerical Methods');
  
  // Newton's method for square root
  double newtonSqrt(double number, {double precision = 1e-10}) {
    double guess = number / 2;
    
    while ((guess * guess - number).abs() > precision) {
      guess = (guess + number / guess) / 2;
    }
    
    return guess;
  }
  
  double testNum = 25;
  double newtonResult = newtonSqrt(testNum);
  double builtinResult = math.sqrt(testNum);
  
  print('Square root of $testNum:');
  print('Newton method: $newtonResult');
  print('Built-in: $builtinResult');
  print('Difference: ${(newtonResult - builtinResult).abs()}');
  
  // Problem 10: Physics Calculations
  print('\n🎯 Problem 10: Physics Calculations');
  
  // Projectile motion
  double initialVelocity = 50; // m/s
  double launchAngle = 45; // degrees
  double gravity = 9.81; // m/s²
  
  double angleRadians = launchAngle * math.pi / 180;
  double vx = initialVelocity * math.cos(angleRadians);
  double vy = initialVelocity * math.sin(angleRadians);
  
  double timeOfFlight = 2 * vy / gravity;
  double maxHeight = (vy * vy) / (2 * gravity);
  double projectileRange = vx * timeOfFlight;
  
  print('Projectile motion:');
  print('Initial velocity: ${initialVelocity}m/s at ${launchAngle}°');
  print('Time of flight: ${timeOfFlight.toStringAsFixed(2)}s');
  print('Maximum height: ${maxHeight.toStringAsFixed(2)}m');
  print('Range: ${projectileRange.toStringAsFixed(2)}m');
  
  // Simple harmonic motion
  double amplitude = 2.0; // meters
  double frequency = 0.5; // Hz
  double timePoint = 1.5; // seconds
  
  double position = amplitude * math.sin(2 * math.pi * frequency * timePoint);
  double velocity = amplitude * 2 * math.pi * frequency * math.cos(2 * math.pi * frequency * timePoint);
  
  print('\nSimple harmonic motion at t=${timePoint}s:');
  print('Position: ${position.toStringAsFixed(3)}m');
  print('Velocity: ${velocity.toStringAsFixed(3)}m/s');
  
  // Wave calculations
  double wavelength = 340; // meters (sound wave)
  double speedOfSound = 343; // m/s
  double waveFrequency = speedOfSound / wavelength;
  
  print('\nSound wave:');
  print('Wavelength: ${wavelength}m');
  print('Speed: ${speedOfSound}m/s');
  print('Frequency: ${waveFrequency.toStringAsFixed(2)}Hz');
  
  print('\n🎉 All float/double problems completed!');
}

/*
SUMMARY OF FLOAT/DOUBLE PROBLEMS:

1. Currency Rounding - Precision in financial calculations
2. Temperature Conversion - Multiple unit conversions
3. Distance & Area - Geometric calculations
4. Financial Calculations - Interest and loan computations
5. Statistical Analysis - Mean, variance, standard deviation
6. Trigonometry - Sine, cosine, tangent calculations
7. Precision & Rounding - Handling floating-point precision
8. Unit Conversions - Length, weight, volume conversions
9. Numerical Methods - Newton's method for square roots
10. Physics Calculations - Projectile motion, waves

KEY CONCEPTS COVERED:
- Floating-point arithmetic and precision
- Mathematical functions and constants
- Rounding and formatting techniques
- Statistical calculations
- Trigonometric functions
- Financial formulas
- Unit conversion algorithms
- Numerical methods
- Physics and engineering calculations
- Error handling in floating-point operations
*/