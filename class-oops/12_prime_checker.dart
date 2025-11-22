import 'dart:io';
import 'dart:math';

// Class to handle all prime number operations
class PrimeChecker {
  // Basic prime checking function - checks if a number is prime
  // Returns true if number is prime, false otherwise
  static bool isPrime(int n) {
    // Handle edge cases
    if (n <= 1) return false; // Numbers <= 1 are not prime
    if (n <= 3) return true; // 2 and 3 are prime
    if (n % 2 == 0 || n % 3 == 0)
      return false; // Even numbers and multiples of 3 are not prime

    // Check for divisors from 5 up to square root of n
    // We only check odd numbers of the form 6k ± 1
    // This is more efficient than checking all numbers
    for (int i = 5; i * i <= n; i += 6) {
      if (n % i == 0 || n % (i + 2) == 0) {
        return false; // Found a divisor, so not prime
      }
    }

    return true; // No divisors found, number is prime
  }

  // Optimized prime checking function using square root limit
  // This is faster for larger numbers
  static bool isPrimeOptimized(int n) {
    if (n <= 1) return false;
    if (n == 2) return true;
    if (n % 2 == 0) return false;

    // Only check odd divisors up to square root
    int limit = sqrt(n).toInt();
    for (int i = 3; i <= limit; i += 2) {
      if (n % i == 0) {
        return false;
      }
    }

    return true;
  }

  // Simple prime checking function (less optimized but easier to understand)
  // Good for learning purposes
  static bool isPrimeSimple(int n) {
    if (n <= 1) return false;
    if (n == 2) return true;

    // Check all numbers from 2 to n-1
    for (int i = 2; i < n; i++) {
      if (n % i == 0) {
        return false; // Found a divisor
      }
    }

    return true;
  }

  // Function to find all prime numbers up to a given limit
  // Uses the Sieve of Eratosthenes algorithm for efficiency
  static List<int> sieveOfEratosthenes(int limit) {
    if (limit < 2) return []; // No primes less than 2

    // Create a boolean array and initialize all entries as true
    List<bool> isPrimeArray = List.filled(limit + 1, true);
    isPrimeArray[0] = isPrimeArray[1] = false; // 0 and 1 are not prime

    // Start with the smallest prime number, 2
    for (int p = 2; p * p <= limit; p++) {
      // If isPrimeArray[p] is not changed, then it's a prime
      if (isPrimeArray[p]) {
        // Mark all multiples of p as not prime
        for (int i = p * p; i <= limit; i += p) {
          isPrimeArray[i] = false;
        }
      }
    }

    // Collect all prime numbers
    List<int> primes = [];
    for (int i = 2; i <= limit; i++) {
      if (isPrimeArray[i]) {
        primes.add(i);
      }
    }

    return primes;
  }

  // Function to find primes using trial division method
  // Less efficient but easier to understand
  static List<int> findPrimesSimple(int limit) {
    List<int> primes = [];

    for (int i = 2; i <= limit; i++) {
      if (isPrime(i)) {
        primes.add(i);
      }
    }

    return primes;
  }

  // Function to find the next prime number after a given number
  static int nextPrime(int n) {
    int candidate = n + 1;
    while (!isPrime(candidate)) {
      candidate++;
    }
    return candidate;
  }

  // Function to check if a number is a twin prime
  // Twin primes are pairs of primes that differ by 2 (like 3,5 or 11,13)
  static bool isTwinPrime(int n) {
    if (!isPrime(n)) return false;

    // Check if n-2 or n+2 is also prime
    return isPrime(n - 2) || isPrime(n + 2);
  }

  // Function to find prime factors of a number
  static List<int> primeFactors(int n) {
    List<int> factors = [];

    // Handle factor 2
    while (n % 2 == 0) {
      factors.add(2);
      n = n ~/ 2; // Integer division
    }

    // Check odd factors from 3 onwards
    for (int i = 3; i * i <= n; i += 2) {
      while (n % i == 0) {
        factors.add(i);
        n = n ~/ i;
      }
    }

    // If n is still greater than 1, it's a prime factor
    if (n > 1) {
      factors.add(n);
    }

    return factors;
  }
}

// Function to display the main menu
void displayMenu() {
  print('\n=== PRIME NUMBER CHECKER & ANALYZER ===');
  print('1. Check if a number is prime');
  print('2. List all primes up to N');
  print('3. Find next prime after N');
  print('4. Check if number is twin prime');
  print('5. Find prime factors of N');
  print('6. Compare algorithm performance');
  print('7. Prime number statistics');
  print('8. Exit');
  print('======================================');
  stdout.write('Select an option (1-8): ');
}

// Function to get integer input from user with validation
int? getIntegerInput(String prompt) {
  stdout.write(prompt);
  String? input = stdin.readLineSync();

  if (input == null || input.trim().isEmpty) {
    print('Error: Please enter a valid number!');
    return null;
  }

  try {
    int number = int.parse(input.trim());
    if (number < 0) {
      print('Error: Please enter a non-negative number!');
      return null;
    }
    return number;
  } catch (e) {
    print('Error: Please enter a valid integer!');
    return null;
  }
}

// Function to get menu choice from user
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

// Function to handle prime checking
void handlePrimeCheck() {
  int? number = getIntegerInput('Enter a number to check if it\'s prime: ');
  if (number == null) return;

  print('\n--- Prime Check Results ---');
  print('Number: $number');

  // Measure time for performance comparison
  Stopwatch stopwatch = Stopwatch()..start();
  bool result = PrimeChecker.isPrime(number);
  stopwatch.stop();

  if (result) {
    print('Result: $number IS a prime number!');
  } else {
    print('Result: $number is NOT a prime number.');
  }

  print('Check completed in ${stopwatch.elapsedMicroseconds} microseconds');

  // Show additional information
  if (number > 1) {
    if (PrimeChecker.isTwinPrime(number)) {
      print('Bonus: $number is also a twin prime!');
    }

    if (!result) {
      List<int> factors = PrimeChecker.primeFactors(number);
      print('Prime factors: ${factors.join(' × ')}');
    }
  }
}

// Function to handle listing primes up to N
void handleListPrimes() {
  int? limit = getIntegerInput(
    'Enter the upper limit to find all primes up to: ',
  );
  if (limit == null) return;

  if (limit > 100000) {
    print('Warning: This might take a while for large numbers...');
    stdout.write('Continue? (y/n): ');
    String? confirm = stdin.readLineSync();
    if (confirm?.toLowerCase() != 'y') {
      return;
    }
  }

  print('\n--- Finding Primes up to $limit ---');

  // Use the more efficient Sieve of Eratosthenes for larger numbers
  Stopwatch stopwatch = Stopwatch()..start();
  List<int> primes = limit > 1000
      ? PrimeChecker.sieveOfEratosthenes(limit)
      : PrimeChecker.findPrimesSimple(limit);
  stopwatch.stop();

  print('Found ${primes.length} prime numbers:');

  // Display primes in a nice format (10 per line)
  for (int i = 0; i < primes.length; i++) {
    stdout.write('${primes[i].toString().padLeft(6)}');
    if ((i + 1) % 10 == 0) {
      print(''); // New line every 10 numbers
    }
  }

  if (primes.length % 10 != 0) {
    print(''); // Final new line if needed
  }

  print('\nStatistics:');
  print('- Total primes found: ${primes.length}');
  print('- Largest prime: ${primes.isNotEmpty ? primes.last : 'None'}');
  print('- Computation time: ${stopwatch.elapsedMilliseconds} milliseconds');

  if (limit > 0) {
    double density = (primes.length / limit) * 100;
    print('- Prime density: ${density.toStringAsFixed(2)}%');
  }
}

// Function to handle finding next prime
void handleNextPrime() {
  int? number = getIntegerInput(
    'Enter a number to find the next prime after it: ',
  );
  if (number == null) return;

  print('\n--- Finding Next Prime ---');

  Stopwatch stopwatch = Stopwatch()..start();
  int nextPrime = PrimeChecker.nextPrime(number);
  stopwatch.stop();

  print('Next prime after $number is: $nextPrime');
  print('Difference: ${nextPrime - number}');
  print('Found in ${stopwatch.elapsedMicroseconds} microseconds');
}

// Function to handle twin prime checking
void handleTwinPrimeCheck() {
  int? number = getIntegerInput(
    'Enter a number to check if it\'s a twin prime: ',
  );
  if (number == null) return;

  print('\n--- Twin Prime Check ---');

  if (PrimeChecker.isTwinPrime(number)) {
    print('$number IS a twin prime!');

    // Show the twin
    if (PrimeChecker.isPrime(number - 2)) {
      print('Twin pair: (${number - 2}, $number)');
    }
    if (PrimeChecker.isPrime(number + 2)) {
      print('Twin pair: ($number, ${number + 2})');
    }
  } else {
    if (!PrimeChecker.isPrime(number)) {
      print('$number is not even a prime number.');
    } else {
      print('$number is prime but not a twin prime.');
    }
  }
}

// Function to handle prime factorization
void handlePrimeFactors() {
  int? number = getIntegerInput('Enter a number to find its prime factors: ');
  if (number == null) return;

  if (number <= 1) {
    print('Prime factorization is only defined for numbers greater than 1.');
    return;
  }

  print('\n--- Prime Factorization ---');

  Stopwatch stopwatch = Stopwatch()..start();
  List<int> factors = PrimeChecker.primeFactors(number);
  stopwatch.stop();

  print('Prime factorization of $number:');
  print('$number = ${factors.join(' × ')}');

  // Count occurrences of each factor
  Map<int, int> factorCount = {};
  for (int factor in factors) {
    factorCount[factor] = (factorCount[factor] ?? 0) + 1;
  }

  // Display in exponential form
  List<String> exponentialForm = [];
  factorCount.forEach((factor, count) {
    if (count == 1) {
      exponentialForm.add(factor.toString());
    } else {
      exponentialForm.add('$factor^$count');
    }
  });

  if (exponentialForm.length > 1) {
    print('Exponential form: ${exponentialForm.join(' × ')}');
  }

  print('Computation time: ${stopwatch.elapsedMicroseconds} microseconds');
}

// Function to compare algorithm performance
void handlePerformanceComparison() {
  int? number = getIntegerInput(
    'Enter a number to test algorithm performance: ',
  );
  if (number == null) return;

  print('\n--- Algorithm Performance Comparison ---');
  print('Testing prime check for: $number');

  // Test simple algorithm
  Stopwatch sw1 = Stopwatch()..start();
  bool result1 = PrimeChecker.isPrimeSimple(number);
  sw1.stop();

  // Test optimized algorithm
  Stopwatch sw2 = Stopwatch()..start();
  bool result2 = PrimeChecker.isPrimeOptimized(number);
  sw2.stop();

  // Test default algorithm
  Stopwatch sw3 = Stopwatch()..start();
  bool result3 = PrimeChecker.isPrime(number);
  sw3.stop();

  print('\nResults:');
  print(
    'Simple algorithm:    ${sw1.elapsedMicroseconds} μs - Result: $result1',
  );
  print(
    'Optimized algorithm: ${sw2.elapsedMicroseconds} μs - Result: $result2',
  );
  print(
    'Default algorithm:   ${sw3.elapsedMicroseconds} μs - Result: $result3',
  );

  // Find fastest
  List<int> times = [
    sw1.elapsedMicroseconds,
    sw2.elapsedMicroseconds,
    sw3.elapsedMicroseconds,
  ];
  List<String> names = ['Simple', 'Optimized', 'Default'];
  int fastestIndex = times.indexOf(times.reduce((a, b) => a < b ? a : b));

  print('\nFastest algorithm: ${names[fastestIndex]}');

  // Verify all results are the same
  if (result1 == result2 && result2 == result3) {
    print('All algorithms agree: $number ${result1 ? 'IS' : 'is NOT'} prime');
  } else {
    print('WARNING: Algorithms disagree! Check implementation.');
  }
}

// Function to show prime number statistics
void handlePrimeStatistics() {
  int? limit = getIntegerInput('Enter limit for prime statistics: ');
  if (limit == null || limit < 2) return;

  print('\n--- Prime Number Statistics ---');

  List<int> primes = PrimeChecker.sieveOfEratosthenes(limit);

  if (primes.isEmpty) {
    print('No primes found up to $limit');
    return;
  }

  print('Range: 2 to $limit');
  print('Total primes: ${primes.length}');
  print('First prime: ${primes.first}');
  print('Last prime: ${primes.last}');
  print(
    'Prime density: ${((primes.length / limit) * 100).toStringAsFixed(2)}%',
  );

  // Find gaps between consecutive primes
  if (primes.length > 1) {
    List<int> gaps = [];
    for (int i = 1; i < primes.length; i++) {
      gaps.add(primes[i] - primes[i - 1]);
    }

    int maxGap = gaps.reduce((a, b) => a > b ? a : b);
    int minGap = gaps.reduce((a, b) => a < b ? a : b);
    double avgGap = gaps.reduce((a, b) => a + b) / gaps.length;

    print('Largest gap: $maxGap');
    print('Smallest gap: $minGap');
    print('Average gap: ${avgGap.toStringAsFixed(2)}');
  }

  // Count twin primes
  int twinPrimes = 0;
  for (int prime in primes) {
    if (PrimeChecker.isTwinPrime(prime)) {
      twinPrimes++;
    }
  }
  print('Twin primes: $twinPrimes');
}

// Main function - entry point of the program
void main() {
  print('=== PRIME NUMBER CHECKER & ANALYZER ===');
  print('Developer: Idrisvohra9');
  print('Date: 2025-11-05 07:25:08 UTC');
  print('Welcome to the comprehensive prime number toolkit!');

  bool continueProgram = false;

  // Main program loop using do-while
  do {
    displayMenu();
    int? choice = getMenuChoice();

    // Switch statement to handle menu options
    switch (choice) {
      case 1:
        handlePrimeCheck();
        break;

      case 2:
        handleListPrimes();
        break;

      case 3:
        handleNextPrime();
        break;

      case 4:
        handleTwinPrimeCheck();
        break;

      case 5:
        handlePrimeFactors();
        break;

      case 6:
        handlePerformanceComparison();
        break;

      case 7:
        handlePrimeStatistics();
        break;

      case 8:
        print('\nThank you for using the Prime Number Analyzer!');
        print('Program created by: Idrisvohra9');
        print('Goodbye!');
        continueProgram = false;
        break;

      default:
        print('Invalid option! Please select a number between 1-8.');
        continueProgram = true;
        break;
    }

    // Continue if user didn't choose exit
    if (choice != 8) {
      continueProgram = true;
      print('\nPress Enter to continue...');
      stdin.readLineSync();
    }
  } while (continueProgram);
}
