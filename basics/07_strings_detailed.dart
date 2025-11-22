// 07_strings_detailed.dart
// Complete guide to Dart Strings - syntax and built-in functions

void main() {
  print('=== DART STRINGS COMPREHENSIVE GUIDE ===\n');
  
  // ========================================
  // STRING CREATION & LITERALS
  // ========================================
  
  print('📝 STRING CREATION:');
  
  // Different ways to create strings
  String singleQuotes = 'Hello World';
  String doubleQuotes = "Hello World";
  String emptyString = '';
  String? nullableString = null;
  
  print('Single vs double quotes equal: ${singleQuotes == doubleQuotes}');
  print('Empty string length: ${emptyString.length}');
  print('Nullable string: ${nullableString ?? "null value"}');
  
  // Multi-line strings
  String multiLine = '''
  This is a multi-line string.
  It can span multiple lines.
  Very useful for long text.
  ''';
  
  String multiLineDouble = """
  Alternative multi-line syntax
  using double quotes.
  """;
  
  // Raw strings (no escape sequences processed)
  String rawString = r'Raw string: \n \t \\ will not be escaped';
  String normalString = 'Normal string: \n \t \\ will be escaped';
  
  print('Single quotes: $singleQuotes');
  print('Multi-line: ${multiLine.trim()}');
  print('Multi-line double: ${multiLineDouble.trim()}');
  print('Raw string: $rawString');
  print('Normal string: $normalString');
  print('');
  
  // ========================================
  // STRING INTERPOLATION
  // ========================================
  
  print('🔗 STRING INTERPOLATION:');
  
  String name = 'Alice';
  int age = 25;
  double height = 5.8;
  
  // Simple interpolation with $
  String simple = 'Name: $name, Age: $age';
  
  // Expression interpolation with ${}
  String complex = 'Hello $name! Next year you will be ${age + 1} years old.';
  String calculation = 'Area: ${height * 2} square units';
  String conditional = 'Status: ${age >= 18 ? "Adult" : "Minor"}';
  
  print('Simple: $simple');
  print('Complex: $complex');
  print('Calculation: $calculation');
  print('Conditional: $conditional');
  print('');
  
  // ========================================
  // STRING PROPERTIES
  // ========================================
  
  print('📊 STRING PROPERTIES:');
  
  String text = 'Hello Dart Programming';
  
  print('Text: "$text"');
  print('Length: ${text.length}');
  print('Is empty: ${text.isEmpty}');
  print('Is not empty: ${text.isNotEmpty}');
  print('Hash code: ${text.hashCode}');
  print('Runtime type: ${text.runtimeType}');
  print('');
  
  // ========================================
  // CHARACTER ACCESS & MANIPULATION
  // ========================================
  
  print('🔍 CHARACTER ACCESS:');
  
  // Accessing characters by index
  String word = 'Programming';
  print('Word: $word');
  print('First character: ${word[0]}');
  print('Last character: ${word[word.length - 1]}');
  print('Character at index 3: ${word[3]}');
  
  // Getting character codes
  String char = 'A';
  int charCode = char.codeUnitAt(0);
  print('Character "$char" has code: $charCode');
  
  // Creating string from character codes
  List<int> codes = [72, 101, 108, 108, 111]; // "Hello"
  String fromCodes = String.fromCharCodes(codes);
  print('From codes $codes: "$fromCodes"');
  print('');
  
  // ========================================
  // CASE CONVERSION
  // ========================================
  
  print('🔄 CASE CONVERSION:');
  
  String mixedCase = 'Hello Dart World';
  
  print('Original: $mixedCase');
  print('Uppercase: ${mixedCase.toUpperCase()}');
  print('Lowercase: ${mixedCase.toLowerCase()}');
  
  // First letter capitalization (custom function)
  String capitalize(String input) {
    if (input.isEmpty) return input;
    return input[0].toUpperCase() + input.substring(1).toLowerCase();
  }
  
  print('Capitalized: ${capitalize(mixedCase)}');
  print('');
  
  // ========================================
  // STRING SEARCHING & CHECKING
  // ========================================
  
  print('🔍 STRING SEARCHING:');
  
  String sentence = 'Dart is a great programming language for mobile development';
  
  print('Sentence: "$sentence"');
  
  // Contains checking
  print('Contains "Dart": ${sentence.contains("Dart")}');
  print('Contains "Java": ${sentence.contains("Java")}');
  print('Contains "DART" (case sensitive): ${sentence.contains("DART")}');
  
  // Index finding
  print('Index of "great": ${sentence.indexOf("great")}');
  print('Index of "programming": ${sentence.indexOf("programming")}');
  print('Index of "missing": ${sentence.indexOf("missing")}'); // Returns -1
  
  // Last index finding
  String repeated = 'programming in dart, dart programming';
  print('Text: "$repeated"');
  print('First index of "dart": ${repeated.indexOf("dart")}');
  print('Last index of "dart": ${repeated.lastIndexOf("dart")}');
  
  // Starting and ending checks
  print('Starts with "Dart": ${sentence.startsWith("Dart")}');
  print('Ends with "development": ${sentence.endsWith("development")}');
  print('');
  
  // ========================================
  // STRING MODIFICATION
  // ========================================
  
  print('✂️ STRING MODIFICATION:');
  
  String original = '  Hello Dart World  ';
  
  print('Original: "$original"');
  print('Trimmed: "${original.trim()}"');
  print('Trim left: "${original.trimLeft()}"');
  print('Trim right: "${original.trimRight()}"');
  
  // Padding
  String short = 'Hi';
  print('Original: "$short"');
  print('Pad left (10 chars): "${short.padLeft(10)}"');
  print('Pad left with *: "${short.padLeft(10, '*')}"');
  print('Pad right (10 chars): "${short.padRight(10)}"');
  print('Pad right with -: "${short.padRight(10, '-')}"');
  
  // Replacement
  String textToReplace = 'I love Java programming';
  print('Original: $textToReplace');
  print('Replace Java with Dart: ${textToReplace.replaceAll("Java", "Dart")}');
  print('Replace first "a": ${textToReplace.replaceFirst("a", "@")}');
  
  // Substring
  String longText = 'Flutter and Dart are awesome';
  print('Original: $longText');
  print('Substring(0, 7): "${longText.substring(0, 7)}"');
  print('Substring(12): "${longText.substring(12)}"');
  print('');
  
  // ========================================
  // STRING SPLITTING & JOINING
  // ========================================
  
  print('✂️🔗 SPLITTING & JOINING:');
  
  String csv = 'apple,banana,orange,grape';
  String sentence2 = 'Dart is awesome for development';
  
  // Splitting
  List<String> fruits = csv.split(',');
  List<String> words = sentence2.split(' ');
  
  print('CSV: $csv');
  print('Split by comma: $fruits');
  print('Sentence: $sentence2');
  print('Split by space: $words');
  
  // Joining
  String joined = fruits.join(' | ');
  String rejoined = words.join('-');
  
  print('Fruits joined with " | ": $joined');
  print('Words joined with "-": $rejoined');
  
  // Split with pattern
  String longCsv = 'a,b,c,d,e,f,g';
  List<String> allParts = longCsv.split(',');
  List<String> limitedParts = allParts.take(3).toList(); // Take first 3
  print('All parts: $allParts');
  print('Limited parts (first 3): $limitedParts');
  print('');
  
  // ========================================
  // STRING COMPARISON
  // ========================================
  
  print('⚖️ STRING COMPARISON:');
  
  String str1 = 'apple';
  String str2 = 'Apple';
  String str3 = 'banana';
  String str4 = 'apple';
  
  // Equality comparison
  print('str1 == str4: ${str1 == str4}');
  print('str1 == str2: ${str1 == str2}'); // Case sensitive
  
  // Case insensitive comparison
  bool caseInsensitiveEqual = str1.toLowerCase() == str2.toLowerCase();
  print('Case insensitive equal: $caseInsensitiveEqual');
  
  // Lexicographic comparison
  print('str1.compareTo(str3): ${str1.compareTo(str3)}'); // -1 (apple < banana)
  print('str3.compareTo(str1): ${str3.compareTo(str1)}'); // 1 (banana > apple)
  print('str1.compareTo(str4): ${str1.compareTo(str4)}'); // 0 (equal)
  print('');
  
  // ========================================
  // ADVANCED STRING OPERATIONS
  // ========================================
  
  print('🎯 ADVANCED OPERATIONS:');
  
  String complexText = 'The quick brown fox jumps over the lazy dog';
  
  // Character frequency
  Map<String, int> charFrequency = {};
  for (int i = 0; i < complexText.length; i++) {
    String char = complexText[i].toLowerCase();
    if (char != ' ') {
      charFrequency[char] = (charFrequency[char] ?? 0) + 1;
    }
  }
  print('Character frequency: $charFrequency');
  
  // Word count
  List<String> allWords = complexText.toLowerCase().split(' ');
  Map<String, int> wordCount = {};
  for (String word in allWords) {
    wordCount[word] = (wordCount[word] ?? 0) + 1;
  }
  print('Word count: $wordCount');
  
  // Reverse string
  String reversed = complexText.split('').reversed.join('');
  print('Reversed: $reversed');
  
  // Check if palindrome
  String palindromeTest = 'racecar';
  String normalized = palindromeTest.toLowerCase().replaceAll(' ', '');
  bool isPalindrome = normalized == normalized.split('').reversed.join('');
  print('Is "$palindromeTest" a palindrome? $isPalindrome');
  print('');
  
  // ========================================
  // UNICODE & SPECIAL CHARACTERS
  // ========================================
  
  print('🌍 UNICODE & SPECIAL CHARACTERS:');
  
  // Unicode characters
  String heart = '\u2665';
  String smiley = '\u{1F600}';
  String greek = '\u03B1\u03B2\u03B3'; // αβγ
  
  print('Heart: $heart');
  print('Smiley: $smiley');
  print('Greek letters: $greek');
  
  // Escape sequences
  String escaped = 'Line 1\nLine 2\tTabbed\r\nWindows line ending';
  print('Escaped string:\n$escaped');
  
  // Raw string vs normal string
  String rawPath = r'C:\Users\Name\Documents';
  String normalPath = 'C:\\Users\\Name\\Documents';
  print('Raw path: $rawPath');
  print('Normal path: $normalPath');
  print('');
  
  // ========================================
  // STRING VALIDATION
  // ========================================
  
  print('✅ STRING VALIDATION:');
  
  // Email validation (simple)
  bool isValidEmail(String email) {
    return email.contains('@') && email.contains('.') && email.length > 5;
  }
  
  // Number validation
  bool isNumeric(String str) {
    return double.tryParse(str) != null;
  }
  
  // Alphabetic validation
  bool isAlphabetic(String str) {
    return RegExp(r'^[a-zA-Z]+$').hasMatch(str);
  }
  
  List<String> testEmails = ['user@email.com', 'invalid.email', 'test@domain.co'];
  List<String> testNumbers = ['123', '45.67', 'abc', '12.34.56'];
  List<String> testAlpha = ['Hello', 'Hello123', 'OnlyLetters'];
  
  print('Email validation:');
  for (String email in testEmails) {
    print('  "$email": ${isValidEmail(email)}');
  }
  
  print('Number validation:');
  for (String num in testNumbers) {
    print('  "$num": ${isNumeric(num)}');
  }
  
  print('Alphabetic validation:');
  for (String alpha in testAlpha) {
    print('  "$alpha": ${isAlphabetic(alpha)}');
  }
  print('');
  
  // ========================================
  // STRING BUILDER PATTERN
  // ========================================
  
  print('🏗️ STRING BUILDER:');
  
  // For building large strings efficiently
  StringBuffer buffer = StringBuffer();
  buffer.write('Building a string ');
  buffer.write('piece by piece ');
  buffer.writeln('with line ending');
  buffer.writeAll(['item1', 'item2', 'item3'], ', ');
  
  String builtString = buffer.toString();
  print('Built string: $builtString');
  
  // Clear and reuse
  buffer.clear();
  buffer.write('New content');
  print('After clear: ${buffer.toString()}');
  print('');
  
  print('🎉 String guide complete!');
}

/*
STRING METHOD SUMMARY:

CREATION & PROPERTIES:
- String() constructor, literals '', "", ''''''
- .length, .isEmpty, .isNotEmpty, .hashCode

CHARACTER ACCESS:
- string[index], .codeUnitAt(index)
- String.fromCharCodes(codes)

CASE CONVERSION:
- .toUpperCase(), .toLowerCase()

SEARCHING:
- .contains(string), .indexOf(string), .lastIndexOf(string)
- .startsWith(string), .endsWith(string)

MODIFICATION:
- .trim(), .trimLeft(), .trimRight()
- .padLeft(width, [padding]), .padRight(width, [padding])
- .replaceAll(from, to), .replaceFirst(from, to)
- .substring(start, [end])

SPLITTING & JOINING:
- .split(pattern, [limit])
- List.join(separator)

COMPARISON:
- == operator, .compareTo(other)

ADVANCED:
- StringBuffer for efficient string building
- Unicode support with \u and \u{}
- Raw strings with r''
*/