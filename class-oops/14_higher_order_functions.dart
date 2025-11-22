import 'dart:io';
import 'dart:math';

// Higher-order function that applies function f to x, n times
// This is the core function demonstrating functional programming concepts
T applyN<T>(T Function(T) f, T x, int n) {
  // Validate input parameters
  if (n < 0) {
    throw ArgumentError('Number of applications (n) must be non-negative');
  }

  // Base case: if n is 0, return the original value
  if (n == 0) {
    return x;
  }

  // Apply the function n times iteratively
  T result = x;
  for (int i = 0; i < n; i++) {
    result = f(result);
  }

  return result;
}

// Recursive implementation of applyN function
// This demonstrates an alternative approach using recursion
T applyNRecursive<T>(T Function(T) f, T x, int n) {
  // Validate input parameters
  if (n < 0) {
    throw ArgumentError('Number of applications (n) must be non-negative');
  }

  // Base case: if n is 0, return the original value
  if (n == 0) {
    return x;
  }

  // Recursive case: apply function once and recurse with n-1
  return applyNRecursive(f, f(x), n - 1);
}

// Alternative implementation using reduce for demonstration
T applyNFunctional<T>(T Function(T) f, T x, int n) {
  if (n < 0) {
    throw ArgumentError('Number of applications (n) must be non-negative');
  }

  if (n == 0) return x;

  // Create a list of the function repeated n times, then reduce
  return List.generate(n, (index) => f).fold(x, (acc, func) => func(acc));
}

// Class to demonstrate various mathematical functions for testing
class MathFunctions {
  // Simple mathematical functions that can be applied multiple times

  // Add 1 to the input
  static int increment(int x) => x + 1;

  // Multiply by 2
  static int double(int x) => x * 2;

  // Square the input
  static int square(int x) => x * x;

  // Add 10 to the input
  static int addTen(int x) => x + 10;

  // Subtract 1 from the input
  static int decrement(int x) => x - 1;

  // Multiply by 3
  static int triple(int x) => x * 3;

  // Integer division by 2 (floor division)
  static int halve(int x) => x ~/ 2;

  // Apply absolute value (for demonstration with negative numbers)
  static int absoluteValue(int x) => x.abs();

  // Fibonacci-like function: f(x) = x + previous_result
  // Note: This is stateful and not pure, included for demonstration
  static int fibonacciStep(int x) => x + ((x > 1) ? 1 : 0);

  // Power of 2: f(x) = 2^x (limited to prevent overflow)
  static int powerOfTwo(int x) => x > 10 ? 1024 : pow(2, x).toInt();
}

// Class for string manipulation functions
class StringFunctions {
  // Reverse a string
  static String reverse(String s) => s.split('').reversed.join('');

  // Convert to uppercase
  static String toUpperCase(String s) => s.toUpperCase();

  // Add exclamation mark
  static String addExclamation(String s) => s + '!';

  // Duplicate the string
  static String duplicate(String s) => s + s;

  // Add prefix "Hello "
  static String addHello(String s) => 'Hello ' + s;

  // Remove last character (if exists)
  static String removeLastChar(String s) =>
      s.isEmpty ? s : s.substring(0, s.length - 1);

  // Capitalize first letter
  static String capitalizeFirst(String s) {
    if (s.isEmpty) return s;
    return s[0].toUpperCase() + s.substring(1);
  }
}

// Class for list manipulation functions
class ListFunctions {
  // Add element to the end of list
  static List<int> addElement(List<int> list) => [...list, list.length + 1];

  // Double each element in the list
  static List<int> doubleElements(List<int> list) =>
      list.map((x) => x * 2).toList();

  // Sort the list
  static List<int> sortList(List<int> list) {
    List<int> newList = List.from(list);
    newList.sort();
    return newList;
  }

  // Remove duplicates
  static List<int> removeDuplicates(List<int> list) => list.toSet().toList();

  // Reverse the list
  static List<int> reverseList(List<int> list) => list.reversed.toList();
}

// Utility class for function composition and analysis
class FunctionUtils {
  // Compose two functions: (g ∘ f)(x) = g(f(x))
  static T Function(T) compose<T>(T Function(T) g, T Function(T) f) {
    return (T x) => g(f(x));
  }

  // Create a function that adds a specific value
  static int Function(int) createAdder(int value) {
    return (int x) => x + value;
  }

  // Create a function that multiplies by a specific value
  static int Function(int) createMultiplier(int value) {
    return (int x) => x * value;
  }

  // Measure execution time of applyN
  static Duration measureExecutionTime<T>(T Function(T) f, T x, int n) {
    Stopwatch stopwatch = Stopwatch()..start();
    applyN(f, x, n);
    stopwatch.stop();
    return stopwatch.elapsed;
  }
}

// Function to display available mathematical functions
void displayMathFunctions() {
  print('\nAvailable Mathematical Functions:');
  print('1. Increment (+1)');
  print('2. Double (*2)');
  print('3. Square (x²)');
  print('4. Add Ten (+10)');
  print('5. Decrement (-1)');
  print('6. Triple (*3)');
  print('7. Halve (÷2)');
  print('8. Absolute Value |x|');
}

// Function to display available string functions
void displayStringFunctions() {
  print('\nAvailable String Functions:');
  print('1. Reverse string');
  print('2. Convert to uppercase');
  print('3. Add exclamation mark');
  print('4. Duplicate string');
  print('5. Add "Hello " prefix');
  print('6. Remove last character');
  print('7. Capitalize first letter');
}

// Function to get mathematical function based on user choice
int Function(int)? getMathFunction(int choice) {
  switch (choice) {
    case 1:
      return MathFunctions.increment;
    case 2:
      return MathFunctions.double;
    case 3:
      return MathFunctions.square;
    case 4:
      return MathFunctions.addTen;
    case 5:
      return MathFunctions.decrement;
    case 6:
      return MathFunctions.triple;
    case 7:
      return MathFunctions.halve;
    case 8:
      return MathFunctions.absoluteValue;
    default:
      return null;
  }
}

// Function to get string function based on user choice
String Function(String)? getStringFunction(int choice) {
  switch (choice) {
    case 1:
      return StringFunctions.reverse;
    case 2:
      return StringFunctions.toUpperCase;
    case 3:
      return StringFunctions.addExclamation;
    case 4:
      return StringFunctions.duplicate;
    case 5:
      return StringFunctions.addHello;
    case 6:
      return StringFunctions.removeLastChar;
    case 7:
      return StringFunctions.capitalizeFirst;
    default:
      return null;
  }
}

// Function to display main menu
void displayMainMenu() {
  print('\n=== HIGHER-ORDER FUNCTION DEMO ===');
  print('1. Apply function to integer N times');
  print('2. Apply function to string N times');
  print('3. Apply function to list N times');
  print('4. Compare iterative vs recursive');
  print('5. Function composition demo');
  print('6. Performance analysis');
  print('7. Custom function demo');
  print('8. Mathematical sequence generator');
  print('9. Exit');
  print('=================================');
  stdout.write('Select an option (1-9): ');
}

// Function to get integer input with validation
int? getIntegerInput(String prompt) {
  stdout.write(prompt);
  String? input = stdin.readLineSync();

  if (input == null || input.trim().isEmpty) {
    print('Error: Please enter a valid number!');
    return null;
  }

  try {
    return int.parse(input.trim());
  } catch (e) {
    print('Error: Please enter a valid integer!');
    return null;
  }
}

// Function to get string input
String getStringInput(String prompt) {
  stdout.write(prompt);
  String? input = stdin.readLineSync();
  return input?.trim() ?? '';
}

// Function to get menu choice
int? getMenuChoice() {
  String? input = stdin.readLineSync();

  if (input == null || input.trim().isEmpty) {
    return null;
  }

  try {
    return int.parse(input.trim());
  } catch (e) {
    return null;
  }
}

// Handle integer function application
void handleIntegerFunction() {
  print('\n--- Integer Function Application ---');

  // Get initial value
  int? initialValue = getIntegerInput('Enter initial integer value: ');
  if (initialValue == null) return;

  // Get number of applications
  int? applications = getIntegerInput('Enter number of applications (n): ');
  if (applications == null || applications < 0) {
    print('Error: Number of applications must be non-negative!');
    return;
  }

  // Display function options
  displayMathFunctions();
  stdout.write('Select a function (1-8): ');
  int? functionChoice = getMenuChoice();

  // Get the selected function
  int Function(int)? selectedFunction = getMathFunction(functionChoice ?? 0);
  if (selectedFunction == null) {
    print('Error: Invalid function selection!');
    return;
  }

  // Apply the function
  try {
    print('\nApplying function $applications times to $initialValue...');

    // Show step-by-step process for small n
    if (applications <= 10) {
      int current = initialValue;
      print('Step 0: $current');

      for (int i = 1; i <= applications; i++) {
        current = selectedFunction(current);
        print('Step $i: $current');
      }
    }

    // Calculate final result
    int result = applyN(selectedFunction, initialValue, applications);

    print('\nFinal Result:');
    print('applyN(f, $initialValue, $applications) = $result');
  } catch (e) {
    print('Error during calculation: $e');
  }
}

// Handle string function application
void handleStringFunction() {
  print('\n--- String Function Application ---');

  // Get initial string
  String initialValue = getStringInput('Enter initial string value: ');
  if (initialValue.isEmpty) {
    print('Using default value: "hello"');
    initialValue = 'hello';
  }

  // Get number of applications
  int? applications = getIntegerInput('Enter number of applications (n): ');
  if (applications == null || applications < 0) {
    print('Error: Number of applications must be non-negative!');
    return;
  }

  // Display function options
  displayStringFunctions();
  stdout.write('Select a function (1-7): ');
  int? functionChoice = getMenuChoice();

  // Get the selected function
  String Function(String)? selectedFunction = getStringFunction(
    functionChoice ?? 0,
  );
  if (selectedFunction == null) {
    print('Error: Invalid function selection!');
    return;
  }

  // Apply the function
  try {
    print('\nApplying function $applications times to "$initialValue"...');

    // Show step-by-step process for small n
    if (applications <= 5) {
      String current = initialValue;
      print('Step 0: "$current"');

      for (int i = 1; i <= applications; i++) {
        current = selectedFunction(current);
        print('Step $i: "$current"');
      }
    }

    // Calculate final result
    String result = applyN(selectedFunction, initialValue, applications);

    print('\nFinal Result:');
    print('applyN(f, "$initialValue", $applications) = "$result"');
  } catch (e) {
    print('Error during calculation: $e');
  }
}

// Handle list function application
void handleListFunction() {
  print('\n--- List Function Application ---');

  // Get initial list
  print('Enter initial list values (space-separated integers):');
  String? listInput = stdin.readLineSync();

  List<int> initialList = [];
  if (listInput != null && listInput.trim().isNotEmpty) {
    try {
      initialList = listInput
          .trim()
          .split(' ')
          .map((s) => int.parse(s))
          .toList();
    } catch (e) {
      print('Error parsing list. Using default: [1, 2, 3]');
      initialList = [1, 2, 3];
    }
  } else {
    print('Using default list: [1, 2, 3]');
    initialList = [1, 2, 3];
  }

  // Get number of applications
  int? applications = getIntegerInput('Enter number of applications (n): ');
  if (applications == null || applications < 0) {
    print('Error: Number of applications must be non-negative!');
    return;
  }

  // Display function options
  print('\nAvailable List Functions:');
  print('1. Add element to end');
  print('2. Double all elements');
  print('3. Sort list');
  print('4. Remove duplicates');
  print('5. Reverse list');

  stdout.write('Select a function (1-5): ');
  int? functionChoice = getMenuChoice();

  // Get the selected function
  List<int> Function(List<int>)? selectedFunction;
  switch (functionChoice) {
    case 1:
      selectedFunction = ListFunctions.addElement;
      break;
    case 2:
      selectedFunction = ListFunctions.doubleElements;
      break;
    case 3:
      selectedFunction = ListFunctions.sortList;
      break;
    case 4:
      selectedFunction = ListFunctions.removeDuplicates;
      break;
    case 5:
      selectedFunction = ListFunctions.reverseList;
      break;
    default:
      print('Error: Invalid function selection!');
      return;
  }

  // Apply the function
  try {
    print('\nApplying function $applications times to $initialList...');

    // Show step-by-step process for small n
    if (applications <= 5) {
      List<int> current = List.from(initialList);
      print('Step 0: $current');

      for (int i = 1; i <= applications; i++) {
        current = selectedFunction(current);
        print('Step $i: $current');
      }
    }

    // Calculate final result
    List<int> result = applyN(selectedFunction, initialList, applications);

    print('\nFinal Result:');
    print('applyN(f, $initialList, $applications) = $result');
  } catch (e) {
    print('Error during calculation: $e');
  }
}

// Compare iterative vs recursive implementation
void compareImplementations() {
  print('\n--- Comparing Iterative vs Recursive ---');

  int? initialValue = getIntegerInput('Enter initial value: ');
  if (initialValue == null) return;

  int? applications = getIntegerInput('Enter number of applications: ');
  if (applications == null || applications < 0) return;

  // Use increment function for comparison
  int Function(int) testFunction = MathFunctions.increment;

  print('\nTesting with increment function...');

  // Test iterative implementation
  Stopwatch sw1 = Stopwatch()..start();
  int result1 = applyN(testFunction, initialValue, applications);
  sw1.stop();

  // Test recursive implementation
  Stopwatch sw2 = Stopwatch()..start();
  int result2 = applyNRecursive(testFunction, initialValue, applications);
  sw2.stop();

  // Test functional implementation
  Stopwatch sw3 = Stopwatch()..start();
  int result3 = applyNFunctional(testFunction, initialValue, applications);
  sw3.stop();

  print('\nResults:');
  print('Iterative result: $result1 (${sw1.elapsedMicroseconds} μs)');
  print('Recursive result: $result2 (${sw2.elapsedMicroseconds} μs)');
  print('Functional result: $result3 (${sw3.elapsedMicroseconds} μs)');

  // Verify all results are the same
  if (result1 == result2 && result2 == result3) {
    print('\n✓ All implementations produced the same result!');
  } else {
    print('\n✗ Warning: Implementations produced different results!');
  }

  // Performance comparison
  List<int> times = [
    sw1.elapsedMicroseconds,
    sw2.elapsedMicroseconds,
    sw3.elapsedMicroseconds,
  ];
  List<String> names = ['Iterative', 'Recursive', 'Functional'];
  int fastestIndex = times.indexOf(times.reduce((a, b) => a < b ? a : b));

  print('Fastest implementation: ${names[fastestIndex]}');
}

// Demonstrate function composition
void demonstrateFunctionComposition() {
  print('\n--- Function Composition Demo ---');

  int? initialValue = getIntegerInput('Enter initial value: ');
  if (initialValue == null) return;

  // Create composed function: double then increment
  int Function(int) composedFunction = FunctionUtils.compose(
    MathFunctions.increment,
    MathFunctions.double,
  );

  print('\nComposed function: increment(double(x))');
  print('This means: first double the value, then increment by 1');

  int? applications = getIntegerInput('Enter number of applications: ');
  if (applications == null || applications < 0) return;

  // Apply composed function
  int result = applyN(composedFunction, initialValue, applications);

  print('\nResult of applying composed function $applications times:');
  print('applyN(increment∘double, $initialValue, $applications) = $result');

  // Show what this means step by step for small n
  if (applications <= 5) {
    print('\nStep-by-step breakdown:');
    int current = initialValue;
    print('Initial: $current');

    for (int i = 1; i <= applications; i++) {
      int doubled = MathFunctions.double(current);
      int incremented = MathFunctions.increment(doubled);
      print('Step $i: $current → *2 → $doubled → +1 → $incremented');
      current = incremented;
    }
  }
}

// Performance analysis
void performanceAnalysis() {
  print('\n--- Performance Analysis ---');

  // Test with different values of n
  List<int> testValues = [10, 100, 1000, 10000];
  int Function(int) testFunction = MathFunctions.increment;
  int initialValue = 0;

  print('Testing with increment function, initial value: $initialValue');
  print('\nPerformance Results:');
  print('n\t\tTime (μs)');
  print('-' * 20);

  for (int n in testValues) {
    Duration duration = FunctionUtils.measureExecutionTime(
      testFunction,
      initialValue,
      n,
    );
    print('$n\t\t${duration.inMicroseconds}');
  }

  // Test with different functions
  print('\nComparing different functions (n=1000):');
  print('Function\t\tTime (μs)');
  print('-' * 30);

  Map<String, int Function(int)> functions = {
    'Increment': MathFunctions.increment,
    'Double': MathFunctions.double,
    'Square': MathFunctions.square,
    'Add Ten': MathFunctions.addTen,
  };

  functions.forEach((name, func) {
    Duration duration = FunctionUtils.measureExecutionTime(
      func,
      initialValue,
      1000,
    );
    print('$name\t\t${duration.inMicroseconds}');
  });
}

// Generate mathematical sequences
void generateMathematicalSequence() {
  print('\n--- Mathematical Sequence Generator ---');

  int? initialValue = getIntegerInput('Enter initial value: ');
  if (initialValue == null) return;

  int? length = getIntegerInput('Enter sequence length: ');
  if (length == null || length <= 0) return;

  displayMathFunctions();
  stdout.write('Select a function for sequence generation (1-8): ');
  int? functionChoice = getMenuChoice();

  int Function(int)? selectedFunction = getMathFunction(functionChoice ?? 0);
  if (selectedFunction == null) {
    print('Error: Invalid function selection!');
    return;
  }

  print('\nGenerating sequence...');
  print('Term\tValue');
  print('-' * 15);

  // Generate sequence by applying function 0, 1, 2, ... times
  for (int i = 0; i < length; i++) {
    int value = applyN(selectedFunction, initialValue, i);
    print('$i\t$value');
  }
}

// Main function - entry point of the program
void main() {
  print('=== HIGHER-ORDER FUNCTION DEMO ===');
  print('Developer: Idrisvohra9');
  print('Date: 2025-11-05 07:29:10');
  print('Welcome to the Higher-Order Function Demonstration!');
  print(
    'This program shows how to apply a function N times using applyN(f, x, n)',
  );

  bool continueProgram = false;

  // Main program loop using do-while
  do {
    displayMainMenu();
    int? choice = getMenuChoice();

    // Switch statement to handle menu options
    switch (choice) {
      case 1:
        handleIntegerFunction();
        break;

      case 2:
        handleStringFunction();
        break;

      case 3:
        handleListFunction();
        break;

      case 4:
        compareImplementations();
        break;

      case 5:
        demonstrateFunctionComposition();
        break;

      case 6:
        performanceAnalysis();
        break;

      case 7:
        // Custom function demo
        print('\n--- Custom Function Demo ---');
        print('Creating a custom function: multiply by 5 then add 3');

        int Function(int) customFunction = (int x) => x * 5 + 3;

        int? value = getIntegerInput('Enter initial value: ');
        int? n = getIntegerInput('Enter number of applications: ');

        if (value != null && n != null && n >= 0) {
          int result = applyN(customFunction, value, n);
          print('Result: applyN(x → x*5+3, $value, $n) = $result');
        }
        break;

      case 8:
        generateMathematicalSequence();
        break;

      case 9:
        print('\nThank you for using the Higher-Order Function Demo!');
        print('Key concepts demonstrated:');
        print('- Function composition and higher-order functions');
        print('- Iterative vs recursive implementations');
        print('- Performance analysis and optimization');
        print('- Generic programming with type parameters');
        print('Program created by: Idrisvohra9');
        print('Goodbye!');
        continueProgram = false;
        break;

      default:
        print('Invalid option! Please select a number between 1-9.');
        continueProgram = true;
        break;
    }

    // Continue if user didn't choose exit
    if (choice != 9) {
      continueProgram = true;
      print('\nPress Enter to continue...');
      stdin.readLineSync();
    }
  } while (continueProgram);
}
