import 'dart:io';
import 'dart:math' as math;

// Main FrequencyCounter class to handle counting operations
class FrequencyCounter {
  // Generic frequency counter for any type that can be used as a map key
  // This is the core function demonstrating maps and iteration
  static Map<T, int> countFrequency<T>(List<T> items) {
    // Initialize empty map to store frequencies
    Map<T, int> frequencyMap = {};

    // Iterate through each item in the list
    for (T item in items) {
      // If item exists in map, increment count; otherwise, set to 1
      frequencyMap[item] = (frequencyMap[item] ?? 0) + 1;
    }

    return frequencyMap;
  }

  // Alternative implementation using forEach method
  static Map<T, int> countFrequencyFunctional<T>(List<T> items) {
    Map<T, int> frequencyMap = {};

    // Using forEach method for iteration
    items.forEach((item) {
      frequencyMap[item] = (frequencyMap[item] ?? 0) + 1;
    });

    return frequencyMap;
  }

  // Character frequency counter for strings
  static Map<String, int> countCharacters(String text) {
    // Convert string to list of characters
    List<String> characters = text.split('');
    return countFrequency(characters);
  }

  // Word frequency counter for text (case-insensitive)
  static Map<String, int> countWords(
    String text, {
    bool caseSensitive = false,
  }) {
    // Clean and split text into words
    String cleanText = text.replaceAll(
      RegExp(r'[^\w\s]'),
      ' ',
    ); // Remove punctuation
    List<String> words = cleanText
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();

    // Convert to lowercase if case-insensitive
    if (!caseSensitive) {
      words = words.map((word) => word.toLowerCase()).toList();
    }

    return countFrequency(words);
  }

  // Count frequencies and return only items above threshold
  static Map<T, int> countFrequencyWithThreshold<T>(
    List<T> items,
    int threshold,
  ) {
    Map<T, int> allFrequencies = countFrequency(items);
    Map<T, int> filteredFrequencies = {};

    // Filter out items below threshold
    allFrequencies.forEach((item, count) {
      if (count >= threshold) {
        filteredFrequencies[item] = count;
      }
    });

    return filteredFrequencies;
  }

  // Get the most frequent items
  static List<MapEntry<T, int>> getMostFrequent<T>(
    List<T> items, {
    int topN = 5,
  }) {
    Map<T, int> frequencies = countFrequency(items);

    // Convert to list of entries and sort by frequency (descending)
    List<MapEntry<T, int>> sortedEntries = frequencies.entries.toList();
    sortedEntries.sort((a, b) => b.value.compareTo(a.value));

    // Return top N items
    return sortedEntries.take(topN).toList();
  }

  // Get the least frequent items
  static List<MapEntry<T, int>> getLeastFrequent<T>(
    List<T> items, {
    int bottomN = 5,
  }) {
    Map<T, int> frequencies = countFrequency(items);

    // Convert to list of entries and sort by frequency (ascending)
    List<MapEntry<T, int>> sortedEntries = frequencies.entries.toList();
    sortedEntries.sort((a, b) => a.value.compareTo(b.value));

    // Return bottom N items
    return sortedEntries.take(bottomN).toList();
  }

  // Count frequency of digits in a number
  static Map<int, int> countDigits(int number) {
    // Convert number to string, then to list of digit characters
    String numberStr = number.abs().toString(); // Use absolute value
    List<int> digits = numberStr
        .split('')
        .map((char) => int.parse(char))
        .toList();
    return countFrequency(digits);
  }

  // Count frequency of elements in multiple lists combined
  static Map<T, int> countFrequencyMultipleLists<T>(List<List<T>> listOfLists) {
    Map<T, int> combinedFrequencies = {};

    // Iterate through each list
    for (List<T> list in listOfLists) {
      Map<T, int> listFrequencies = countFrequency(list);

      // Merge frequencies
      listFrequencies.forEach((item, count) {
        combinedFrequencies[item] = (combinedFrequencies[item] ?? 0) + count;
      });
    }

    return combinedFrequencies;
  }
}

// Statistics utility class for frequency analysis
class FrequencyStats {
  // Calculate statistics from frequency map
  static Map<String, dynamic> calculateStats<T>(Map<T, int> frequencies) {
    if (frequencies.isEmpty) {
      return {'error': 'No data to analyze'};
    }

    List<int> counts = frequencies.values.toList();
    int totalItems = counts.reduce((a, b) => a + b);
    int uniqueItems = frequencies.length;

    // Calculate mean, max, min
    double mean = totalItems / uniqueItems;
    int maxCount = counts.reduce((a, b) => a > b ? a : b);
    int minCount = counts.reduce((a, b) => a < b ? a : b);

    // Find mode (most frequent frequency)
    Map<int, int> countFrequencies = FrequencyCounter.countFrequency(counts);
    int mode = countFrequencies.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;

    return {
      'totalItems': totalItems,
      'uniqueItems': uniqueItems,
      'meanFrequency': mean.toStringAsFixed(2),
      'maxFrequency': maxCount,
      'minFrequency': minCount,
      'modeFrequency': mode,
    };
  }

  // Calculate percentage distribution
  static Map<T, double> calculatePercentages<T>(Map<T, int> frequencies) {
    if (frequencies.isEmpty) return {};

    int total = frequencies.values.reduce((a, b) => a + b);
    Map<T, double> percentages = {};

    frequencies.forEach((item, count) {
      percentages[item] = (count / total) * 100;
    });

    return percentages;
  }
}

// Display utility class for formatting output
class FrequencyDisplay {
  // Display frequency map in a formatted table
  static void displayFrequencyTable<T>(Map<T, int> frequencies, String title) {
    print('\n=== $title ===');

    if (frequencies.isEmpty) {
      print('No items found.');
      return;
    }

    // Calculate column widths with safety checks
    int maxItemWidth = frequencies.keys
        .map((item) => item.toString().length)
        .fold(
          4,
          (prev, curr) => math.max(prev, curr),
        ); // Use fold instead of reduce

    int maxCountWidth = frequencies.values
        .map((count) => count.toString().length)
        .fold(
          5,
          (prev, curr) => math.max(prev, curr),
        ); // Use fold instead of reduce

    // Print header
    String itemHeader = 'Item'.padRight(maxItemWidth);
    String countHeader = 'Count'.padRight(maxCountWidth);
    print('$itemHeader | $countHeader | Percentage');
    print('-' * (maxItemWidth + maxCountWidth + 15));

    // Calculate total for percentages
    int total = frequencies.values.reduce((a, b) => a + b);

    // Sort entries by frequency (descending)
    List<MapEntry<T, int>> sortedEntries = frequencies.entries.toList();
    sortedEntries.sort((a, b) => b.value.compareTo(a.value));

    // Print each entry
    for (MapEntry<T, int> entry in sortedEntries) {
      String item = entry.key.toString().padRight(maxItemWidth);
      String count = entry.value.toString().padRight(maxCountWidth);
      double percentage = (entry.value / total) * 100;
      String percentStr = '${percentage.toStringAsFixed(1)}%';

      print('$item | $count | $percentStr');
    }

    print('-' * (maxItemWidth + maxCountWidth + 15));
    print('Total: $total items, ${frequencies.length} unique');
  }

  // Display top N items
  static void displayTopItems<T>(
    List<MapEntry<T, int>> topItems,
    String title,
  ) {
    print('\n=== $title ===');

    if (topItems.isEmpty) {
      print('No items found.');
      return;
    }

    for (int i = 0; i < topItems.length; i++) {
      MapEntry<T, int> entry = topItems[i];
      print('${i + 1}. ${entry.key}: ${entry.value}');
    }
  }
}

// Function to display main menu
void displayMainMenu() {
  print('\n=== FREQUENCY COUNTER ANALYZER ===');
  print('1. Count characters in text');
  print('2. Count words in text');
  print('3. Count numbers in list');
  print('4. Count items from file');
  print('5. Count digits in number');
  print('6. Interactive list builder');
  print('7. Compare multiple texts');
  print('8. Generate random data analysis');
  print('9. Frequency statistics');
  print('10. Exit');
  print('=================================');
  stdout.write('Select an option (1-10): ');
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

// Function to get string input
String getStringInput(String prompt) {
  stdout.write(prompt);
  String? input = stdin.readLineSync();
  return input?.trim() ?? '';
}

// Function to get integer input
int? getIntegerInput(String prompt) {
  stdout.write(prompt);
  String? input = stdin.readLineSync();

  if (input == null || input.trim().isEmpty) {
    return null;
  }

  try {
    return int.parse(input.trim());
  } catch (e) {
    print('Error: Please enter a valid integer!');
    return null;
  }
}

// Handle character frequency counting
void handleCharacterFrequency() {
  print('\n--- Character Frequency Counter ---');

  String text = getStringInput('Enter text to analyze: ');
  if (text.isEmpty) {
    print('Using sample text: "Hello, World!"');
    text = 'Hello, World!';
  }

  print('\nAnalyzing text: "$text"');

  // Count all characters
  Map<String, int> allChars = FrequencyCounter.countCharacters(text);
  FrequencyDisplay.displayFrequencyTable(allChars, 'All Characters');

  // Count only letters (removing spaces and punctuation)
  String lettersOnly = text.replaceAll(RegExp(r'[^a-zA-Z]'), '');
  if (lettersOnly.isNotEmpty) {
    Map<String, int> letters = FrequencyCounter.countCharacters(
      lettersOnly.toLowerCase(),
    );
    FrequencyDisplay.displayFrequencyTable(letters, 'Letters Only (Lowercase)');
  }

  // Show statistics
  Map<String, dynamic> stats = FrequencyStats.calculateStats(allChars);
  print('\n--- Character Statistics ---');
  stats.forEach((key, value) {
    print('$key: $value');
  });
}

// Handle word frequency counting
void handleWordFrequency() {
  print('\n--- Word Frequency Counter ---');

  String text = getStringInput(
    'Enter text to analyze (multiple sentences/paragraphs): ',
  );
  if (text.isEmpty) {
    print('Using sample text...');
    text =
        'The quick brown fox jumps over the lazy dog. The dog was really lazy, but the fox was quick.';
  }

  print('\nAnalyzing text: "$text"');

  // Ask for case sensitivity
  stdout.write('Case sensitive? (y/n): ');
  String? caseChoice = stdin.readLineSync();
  bool caseSensitive = caseChoice?.toLowerCase() == 'y';

  // Count words
  Map<String, int> words = FrequencyCounter.countWords(
    text,
    caseSensitive: caseSensitive,
  );
  FrequencyDisplay.displayFrequencyTable(words, 'Word Frequencies');

  // Show top 10 most frequent words - Fixed this line
  List<String> wordList = FrequencyCounter.countWords(
    text,
    caseSensitive: caseSensitive,
  ).keys.toList();
  List<MapEntry<String, int>> topWords = FrequencyCounter.getMostFrequent(
    wordList,
    topN: 10,
  );
  FrequencyDisplay.displayTopItems(topWords, 'Top 10 Most Frequent Words');

  // Show statistics
  Map<String, dynamic> stats = FrequencyStats.calculateStats(words);
  print('\n--- Word Statistics ---');
  stats.forEach((key, value) {
    print('$key: $value');
  });
}

// Handle number list frequency counting
void handleNumberFrequency() {
  print('\n--- Number List Frequency Counter ---');

  print('Enter numbers separated by spaces (or commas):');
  String? numberInput = stdin.readLineSync();

  if (numberInput == null || numberInput.trim().isEmpty) {
    print('Using sample data: 1 2 3 2 1 4 5 3 2 1');
    numberInput = '1 2 3 2 1 4 5 3 2 1';
  }

  try {
    // Parse numbers from input (handle both spaces and commas)
    String cleanInput = numberInput.replaceAll(',', ' ');
    List<int> numbers = cleanInput
        .split(RegExp(r'\s+'))
        .where((s) => s.isNotEmpty)
        .map((s) => int.parse(s.trim()))
        .toList();

    print('\nAnalyzing numbers: $numbers');

    // Count frequencies
    Map<int, int> frequencies = FrequencyCounter.countFrequency(numbers);
    FrequencyDisplay.displayFrequencyTable(frequencies, 'Number Frequencies');

    // Show most and least frequent
    List<MapEntry<int, int>> mostFrequent = FrequencyCounter.getMostFrequent(
      numbers,
      topN: 5,
    );
    FrequencyDisplay.displayTopItems(mostFrequent, 'Most Frequent Numbers');

    List<MapEntry<int, int>> leastFrequent = FrequencyCounter.getLeastFrequent(
      numbers,
      bottomN: 5,
    );
    FrequencyDisplay.displayTopItems(leastFrequent, 'Least Frequent Numbers');

    // Show statistics
    Map<String, dynamic> stats = FrequencyStats.calculateStats(frequencies);
    print('\n--- Number Statistics ---');
    stats.forEach((key, value) {
      print('$key: $value');
    });
  } catch (e) {
    print('Error parsing numbers: $e');
  }
}

// Handle digit frequency in a number
void handleDigitFrequency() {
  print('\n--- Digit Frequency Counter ---');

  int? number = getIntegerInput('Enter a number to analyze its digits: ');
  if (number == null) {
    print('Using sample number: 1122334455');
    number = 1122334455;
  }

  print('\nAnalyzing digits in: $number');

  // Count digit frequencies
  Map<int, int> digitFreq = FrequencyCounter.countDigits(number);
  FrequencyDisplay.displayFrequencyTable(digitFreq, 'Digit Frequencies');

  // Show statistics
  Map<String, dynamic> stats = FrequencyStats.calculateStats(digitFreq);
  print('\n--- Digit Statistics ---');
  stats.forEach((key, value) {
    print('$key: $value');
  });

  // Show patterns
  print('\n--- Digit Patterns ---');
  if (digitFreq.isNotEmpty) {
    List<MapEntry<int, int>> sortedDigits = digitFreq.entries.toList();
    sortedDigits.sort((a, b) => b.value.compareTo(a.value));

    print(
      'Most frequent digit: ${sortedDigits.first.key} (appears ${sortedDigits.first.value} times)',
    );
    print(
      'Least frequent digit: ${sortedDigits.last.key} (appears ${sortedDigits.last.value} times)',
    );

    // Check for patterns
    int totalDigits = digitFreq.values.reduce((a, b) => a + b);
    bool isRepeating = digitFreq.values.any((count) => count > totalDigits / 2);
    if (isRepeating) {
      print('Pattern detected: This number has repeating digits!');
    }
  }
}

// Interactive list builder
void handleInteractiveListBuilder() {
  print('\n--- Interactive List Builder ---');
  print(
    'Enter items one by one. Type "done" to finish, "show" to see current list.',
  );

  List<String> items = [];
  String input = '';

  do {
    stdout.write('Enter item ${items.length + 1} (or "done"/"show"): ');
    input = getStringInput('');

    if (input.toLowerCase() == 'show') {
      print('Current items: $items');
      if (items.isNotEmpty) {
        Map<String, int> currentFreq = FrequencyCounter.countFrequency(items);
        FrequencyDisplay.displayFrequencyTable(
          currentFreq,
          'Current Frequencies',
        );
      }
    } else if (input.toLowerCase() != 'done' && input.isNotEmpty) {
      items.add(input);
      print('Added: "$input" (Total items: ${items.length})');
    }
  } while (input.toLowerCase() != 'done');

  if (items.isNotEmpty) {
    print('\nFinal Analysis:');
    Map<String, int> finalFreq = FrequencyCounter.countFrequency(items);
    FrequencyDisplay.displayFrequencyTable(finalFreq, 'Final Item Frequencies');

    // Show statistics
    Map<String, dynamic> stats = FrequencyStats.calculateStats(finalFreq);
    print('\n--- Final Statistics ---');
    stats.forEach((key, value) {
      print('$key: $value');
    });
  } else {
    print('No items were added.');
  }
}

// Generate and analyze random data
void handleRandomDataAnalysis() {
  print('\n--- Random Data Analysis ---');

  int? dataSize = getIntegerInput(
    'Enter number of random items to generate (1-10000): ',
  );
  if (dataSize == null || dataSize <= 0 || dataSize > 10000) {
    print('Using default size: 100');
    dataSize = 100;
  }

  int? maxValue = getIntegerInput('Enter maximum random value (1-100): ');
  if (maxValue == null || maxValue <= 0 || maxValue > 100) {
    print('Using default max value: 20');
    maxValue = 20;
  }

  // Generate random data
  math.Random random = math.Random();
  // maxValue is nullable (int?), ensure non-null for nextInt by asserting it
  List<int> randomData = List.generate(
    dataSize,
    (index) => random.nextInt(maxValue!) + 1,
  );

  print('\nGenerated $dataSize random numbers between 1 and $maxValue');
  print('Sample data: ${randomData.take(20).toList()}...');

  // Analyze frequencies
  Map<int, int> frequencies = FrequencyCounter.countFrequency(randomData);
  FrequencyDisplay.displayFrequencyTable(
    frequencies,
    'Random Data Frequencies',
  );

  // Show distribution statistics
  Map<String, dynamic> stats = FrequencyStats.calculateStats(frequencies);
  print('\n--- Distribution Statistics ---');
  stats.forEach((key, value) {
    print('$key: $value');
  });

  // Expected vs actual frequency analysis
  double expectedFreq = dataSize / maxValue;
  print('\nExpected frequency per number: ${expectedFreq.toStringAsFixed(2)}');

  // Find numbers that deviate significantly from expected frequency
  List<int> overRepresented = [];
  List<int> underRepresented = [];

  frequencies.forEach((number, count) {
    if (count > expectedFreq * 1.5) {
      overRepresented.add(number);
    } else if (count < expectedFreq * 0.5) {
      underRepresented.add(number);
    }
  });

  if (overRepresented.isNotEmpty) {
    print('Over-represented numbers: $overRepresented');
  }
  if (underRepresented.isNotEmpty) {
    print('Under-represented numbers: $underRepresented');
  }
}

// Show frequency statistics menu
void handleFrequencyStatistics() {
  print('\n--- Frequency Statistics Analysis ---');

  // Sample data for demonstration
  List<String> sampleWords = [
    'apple',
    'banana',
    'apple',
    'orange',
    'banana',
    'apple',
    'grape',
    'orange',
    'banana',
    'apple',
    'kiwi',
    'grape',
  ];

  print('Using sample data: $sampleWords');

  Map<String, int> frequencies = FrequencyCounter.countFrequency(sampleWords);

  // Basic frequency display
  FrequencyDisplay.displayFrequencyTable(
    frequencies,
    'Sample Data Frequencies',
  );

  // Detailed statistics
  Map<String, dynamic> stats = FrequencyStats.calculateStats(frequencies);
  print('\n--- Detailed Statistics ---');
  stats.forEach((key, value) {
    print('$key: $value');
  });

  // Percentage distribution
  Map<String, double> percentages = FrequencyStats.calculatePercentages(
    frequencies,
  );
  print('\n--- Percentage Distribution ---');
  percentages.forEach((item, percentage) {
    print('$item: ${percentage.toStringAsFixed(1)}%');
  });

  // Threshold analysis
  int? threshold = getIntegerInput(
    'Enter minimum frequency threshold for filtering: ',
  );
  if (threshold != null && threshold > 0) {
    Map<String, int> filtered = FrequencyCounter.countFrequencyWithThreshold(
      sampleWords,
      threshold,
    );
    FrequencyDisplay.displayFrequencyTable(
      filtered,
      'Items with frequency >= $threshold',
    );
  }
}

// Main function - entry point of the program
void main() {
  print('=== FREQUENCY COUNTER ANALYZER ===');
  print('Developer: Idrisvohra9');
  print('Date: 2025-11-05 07:33:43');
  print('Welcome to the Comprehensive Frequency Counter!');
  print('This program demonstrates Maps, iteration, and data analysis.');

  bool continueProgram = false;

  // Main program loop using do-while
  do {
    displayMainMenu();
    int? choice = getMenuChoice();

    // Switch statement to handle menu options
    switch (choice) {
      case 1:
        handleCharacterFrequency();
        break;

      case 2:
        handleWordFrequency();
        break;

      case 3:
        handleNumberFrequency();
        break;

      case 4:
        print('\n--- File Input Feature ---');
        print('Note: File input would require dart:io File operations.');
        print('For this demo, please use the text input option instead.');
        handleWordFrequency();
        break;

      case 5:
        handleDigitFrequency();
        break;

      case 6:
        handleInteractiveListBuilder();
        break;

      case 7:
        print('\n--- Text Comparison Feature ---');
        print('Compare frequency patterns between two texts:');

        print('\nFirst text:');
        handleWordFrequency();

        print('\nWould you like to analyze a second text? (y/n): ');
        String? compareChoice = stdin.readLineSync();
        if (compareChoice?.toLowerCase() == 'y') {
          print('\nSecond text:');
          handleWordFrequency();
        }
        break;

      case 8:
        handleRandomDataAnalysis();
        break;

      case 9:
        handleFrequencyStatistics();
        break;

      case 10:
        print('\nThank you for using the Frequency Counter Analyzer!');
        print('Key concepts demonstrated:');
        print('- Maps for counting and data storage');
        print('- Iteration through collections');
        print('- Statistical analysis of frequency data');
        print('- Generic programming for type flexibility');
        print('- Data visualization and formatting');
        print('Program created by: Idrisvohra9');
        print('Goodbye!');
        continueProgram = false;
        break;

      default:
        print('Invalid option! Please select a number between 1-10.');
        continueProgram = true;
        break;
    }

    // Continue if user didn't choose exit
    if (choice != 10) {
      continueProgram = true;
      print('\nPress Enter to continue...');
      stdin.readLineSync();
    }
  } while (continueProgram);
}
