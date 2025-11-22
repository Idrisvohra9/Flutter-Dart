// 11_string_problems.dart
// String manipulation problems with solutions

void main() {
  print('=== STRING PROBLEMS & SOLUTIONS ===\n');
  
  runAllStringProblems();
}

void runAllStringProblems() {
  print('🎯 Problem 1: Reverse a String');
  problem1_reverseString();
  
  print('\n🎯 Problem 2: Check Palindrome');
  problem2_palindrome();
  
  print('\n🎯 Problem 3: Count Character Frequency');
  problem3_characterFrequency();
  
  print('\n🎯 Problem 4: Remove Vowels');
  problem4_removeVowels();
  
  print('\n🎯 Problem 5: Capitalize Words');
  problem5_capitalizeWords();
  
  print('\n🎯 Problem 6: Find Longest Word');
  problem6_longestWord();
  
  print('\n🎯 Problem 7: String Compression');
  problem7_stringCompression();
  
  print('\n🎯 Problem 8: Anagram Checker');
  problem8_anagramChecker();
  
  print('\n🎯 Problem 9: Word Count');
  problem9_wordCount();
  
  print('\n🎯 Problem 10: Caesar Cipher');
  problem10_caesarCipher();
}

// Problem 1: Reverse a String
// Write a function that reverses a string without using built-in reverse method
void problem1_reverseString() {
  print('Problem: Reverse "Hello World"');
  
  String reverseString(String str) {
    String result = '';
    for (int i = str.length - 1; i >= 0; i--) {
      result += str[i];
    }
    return result;
  }
  
  // Alternative solution using StringBuffer for better performance
  String reverseStringOptimized(String str) {
    StringBuffer buffer = StringBuffer();
    for (int i = str.length - 1; i >= 0; i--) {
      buffer.write(str[i]);
    }
    return buffer.toString();
  }
  
  // Built-in solution
  String reverseStringBuiltIn(String str) {
    return str.split('').reversed.join('');
  }
  
  String test = 'Hello World';
  print('Input: "$test"');
  print('Manual reverse: "${reverseString(test)}"');
  print('Optimized: "${reverseStringOptimized(test)}"');
  print('Built-in: "${reverseStringBuiltIn(test)}"');
}

// Problem 2: Check if a String is a Palindrome
void problem2_palindrome() {
  print('Problem: Check if strings are palindromes');
  
  bool isPalindrome(String str) {
    // Remove spaces and convert to lowercase
    String cleaned = str.replaceAll(' ', '').toLowerCase();
    String reversed = cleaned.split('').reversed.join('');
    return cleaned == reversed;
  }
  
  // More efficient solution (no extra string creation)
  bool isPalindromeOptimized(String str) {
    String cleaned = str.replaceAll(' ', '').toLowerCase();
    int left = 0;
    int right = cleaned.length - 1;
    
    while (left < right) {
      if (cleaned[left] != cleaned[right]) {
        return false;
      }
      left++;
      right--;
    }
    return true;
  }
  
  List<String> testCases = ['racecar', 'A man a plan a canal Panama', 'hello', 'Madam'];
  
  for (String test in testCases) {
    print('Input: "$test"');
    print('  Simple: ${isPalindrome(test)}');
    print('  Optimized: ${isPalindromeOptimized(test)}');
  }
}

// Problem 3: Count Character Frequency
void problem3_characterFrequency() {
  print('Problem: Count frequency of each character');
  
  Map<String, int> characterFrequency(String str) {
    Map<String, int> frequency = {};
    
    for (int i = 0; i < str.length; i++) {
      String char = str[i].toLowerCase();
      if (char != ' ') {
        frequency[char] = (frequency[char] ?? 0) + 1;
      }
    }
    
    return frequency;
  }
  
  // Find most frequent character
  String mostFrequentChar(String str) {
    Map<String, int> freq = characterFrequency(str);
    String mostFrequent = '';
    int maxCount = 0;
    
    freq.forEach((char, count) {
      if (count > maxCount) {
        maxCount = count;
        mostFrequent = char;
      }
    });
    
    return mostFrequent;
  }
  
  String test = 'Hello World Programming';
  Map<String, int> result = characterFrequency(test);
  
  print('Input: "$test"');
  print('Character frequencies:');
  result.forEach((char, count) {
    print('  "$char": $count');
  });
  print('Most frequent: "${mostFrequentChar(test)}"');
}

// Problem 4: Remove Vowels from String
void problem4_removeVowels() {
  print('Problem: Remove all vowels from string');
  
  String removeVowels(String str) {
    String vowels = 'aeiouAEIOU';
    String result = '';
    
    for (int i = 0; i < str.length; i++) {
      if (!vowels.contains(str[i])) {
        result += str[i];
      }
    }
    
    return result;
  }
  
  // Using built-in methods
  String removeVowelsRegex(String str) {
    return str.replaceAll(RegExp(r'[aeiouAEIOU]'), '');
  }
  
  // Keep only vowels
  String keepOnlyVowels(String str) {
    String vowels = 'aeiouAEIOU';
    String result = '';
    
    for (int i = 0; i < str.length; i++) {
      if (vowels.contains(str[i])) {
        result += str[i];
      }
    }
    
    return result;
  }
  
  String test = 'Hello World Programming';
  print('Input: "$test"');
  print('Remove vowels (manual): "${removeVowels(test)}"');
  print('Remove vowels (regex): "${removeVowelsRegex(test)}"');
  print('Keep only vowels: "${keepOnlyVowels(test)}"');
}

// Problem 5: Capitalize First Letter of Each Word
void problem5_capitalizeWords() {
  print('Problem: Capitalize first letter of each word');
  
  String capitalizeWords(String str) {
    List<String> words = str.split(' ');
    List<String> capitalizedWords = [];
    
    for (String word in words) {
      if (word.isNotEmpty) {
        String capitalized = word[0].toUpperCase() + word.substring(1).toLowerCase();
        capitalizedWords.add(capitalized);
      }
    }
    
    return capitalizedWords.join(' ');
  }
  
  // Alternative using map
  String capitalizeWordsMap(String str) {
    return str
        .split(' ')
        .where((word) => word.isNotEmpty)
        .map((word) => word[0].toUpperCase() + word.substring(1).toLowerCase())
        .join(' ');
  }
  
  // Capitalize only first letter of sentence
  String capitalizeSentence(String str) {
    if (str.isEmpty) return str;
    return str[0].toUpperCase() + str.substring(1);
  }
  
  List<String> testCases = [
    'hello world dart programming',
    'the QUICK brown FOX',
    'multiple   spaces   between   words'
  ];
  
  for (String test in testCases) {
    print('Input: "$test"');
    print('  Capitalize words: "${capitalizeWords(test)}"');
    print('  Using map: "${capitalizeWordsMap(test)}"');
    print('  Sentence case: "${capitalizeSentence(test)}"');
  }
}

// Problem 6: Find Longest Word in String
void problem6_longestWord() {
  print('Problem: Find the longest word in a string');
  
  String findLongestWord(String str) {
    List<String> words = str.split(' ').where((word) => word.isNotEmpty).toList();
    
    if (words.isEmpty) return '';
    
    String longest = words[0];
    for (String word in words) {
      if (word.length > longest.length) {
        longest = word;
      }
    }
    
    return longest;
  }
  
  // Find all words with maximum length
  List<String> findAllLongestWords(String str) {
    List<String> words = str.split(' ').where((word) => word.isNotEmpty).toList();
    
    if (words.isEmpty) return [];
    
    int maxLength = words.map((word) => word.length).reduce((a, b) => a > b ? a : b);
    return words.where((word) => word.length == maxLength).toList();
  }
  
  // Find shortest word
  String findShortestWord(String str) {
    List<String> words = str.split(' ').where((word) => word.isNotEmpty).toList();
    
    if (words.isEmpty) return '';
    
    String shortest = words[0];
    for (String word in words) {
      if (word.length < shortest.length) {
        shortest = word;
      }
    }
    
    return shortest;
  }
  
  String test = 'The quick brown fox jumps over the lazy programming dog';
  print('Input: "$test"');
  print('Longest word: "${findLongestWord(test)}"');
  print('All longest words: ${findAllLongestWords(test)}');
  print('Shortest word: "${findShortestWord(test)}"');
}

// Problem 7: String Compression (Run-Length Encoding)
void problem7_stringCompression() {
  print('Problem: Compress string using run-length encoding');
  
  String compressString(String str) {
    if (str.isEmpty) return str;
    
    StringBuffer result = StringBuffer();
    int count = 1;
    
    for (int i = 1; i <= str.length; i++) {
      if (i < str.length && str[i] == str[i - 1]) {
        count++;
      } else {
        result.write(str[i - 1]);
        if (count > 1) {
          result.write(count);
        }
        count = 1;
      }
    }
    
    return result.toString();
  }
  
  // Decompress string
  String decompressString(String str) {
    StringBuffer result = StringBuffer();
    
    for (int i = 0; i < str.length; i++) {
      String char = str[i];
      
      if (i + 1 < str.length && _isDigit(str[i + 1])) {
        int count = int.parse(str[i + 1]);
        for (int j = 0; j < count; j++) {
          result.write(char);
        }
        i++; // Skip the digit
      } else {
        result.write(char);
      }
    }
    
    return result.toString();
  }
  
  bool _isDigit(String char) {
    return int.tryParse(char) != null;
  }
  
  List<String> testCases = ['aaabbccccdddd', 'abc', 'aabbcc', 'aaaa'];
  
  for (String test in testCases) {
    String compressed = compressString(test);
    String decompressed = decompressString(compressed);
    print('Original: "$test"');
    print('  Compressed: "$compressed"');
    print('  Decompressed: "$decompressed"');
    print('  Valid: ${test == decompressed}');
  }
}

// Problem 8: Check if Two Strings are Anagrams
void problem8_anagramChecker() {
  print('Problem: Check if two strings are anagrams');
  
  bool areAnagrams(String str1, String str2) {
    // Remove spaces and convert to lowercase
    String cleaned1 = str1.replaceAll(' ', '').toLowerCase();
    String cleaned2 = str2.replaceAll(' ', '').toLowerCase();
    
    if (cleaned1.length != cleaned2.length) {
      return false;
    }
    
    // Sort characters and compare
    List<String> chars1 = cleaned1.split('')..sort();
    List<String> chars2 = cleaned2.split('')..sort();
    
    return chars1.join() == chars2.join();
  }
  
  // Alternative using character frequency
  bool areAnagramsFreq(String str1, String str2) {
    String cleaned1 = str1.replaceAll(' ', '').toLowerCase();
    String cleaned2 = str2.replaceAll(' ', '').toLowerCase();
    
    if (cleaned1.length != cleaned2.length) {
      return false;
    }
    
    Map<String, int> freq1 = {};
    Map<String, int> freq2 = {};
    
    for (String char in cleaned1.split('')) {
      freq1[char] = (freq1[char] ?? 0) + 1;
    }
    
    for (String char in cleaned2.split('')) {
      freq2[char] = (freq2[char] ?? 0) + 1;
    }
    
    return freq1.toString() == freq2.toString();
  }
  
  List<List<String>> testPairs = [
    ['listen', 'silent'],
    ['evil', 'vile'],
    ['hello', 'bello'],
    ['The Eyes', 'They See'],
    ['conversation', 'voices rant on']
  ];
  
  for (List<String> pair in testPairs) {
    String str1 = pair[0];
    String str2 = pair[1];
    print('Pair: "$str1" & "$str2"');
    print('  Sorting method: ${areAnagrams(str1, str2)}');
    print('  Frequency method: ${areAnagramsFreq(str1, str2)}');
  }
}

// Problem 9: Count Words in a String
void problem9_wordCount() {
  print('Problem: Count words in string (handle multiple spaces)');
  
  int countWords(String str) {
    return str.trim().split(RegExp(r'\s+')).where((word) => word.isNotEmpty).length;
  }
  
  // Detailed word analysis
  Map<String, dynamic> analyzeWords(String str) {
    List<String> words = str.trim().split(RegExp(r'\s+')).where((word) => word.isNotEmpty).toList();
    
    return {
      'wordCount': words.length,
      'characterCount': str.length,
      'characterCountNoSpaces': str.replaceAll(' ', '').length,
      'averageWordLength': words.isEmpty ? 0 : words.map((w) => w.length).reduce((a, b) => a + b) / words.length,
      'longestWord': words.isEmpty ? '' : words.reduce((a, b) => a.length > b.length ? a : b),
      'shortestWord': words.isEmpty ? '' : words.reduce((a, b) => a.length < b.length ? a : b),
    };
  }
  
  List<String> testCases = [
    'Hello world',
    '  Multiple   spaces   between   words  ',
    'Single',
    '',
    '   ',
    'The quick brown fox jumps over the lazy dog'
  ];
  
  for (String test in testCases) {
    Map<String, dynamic> analysis = analyzeWords(test);
    print('Text: "$test"');
    print('  Word count: ${analysis["wordCount"]}');
    print('  Characters: ${analysis["characterCount"]}');
    print('  Chars (no spaces): ${analysis["characterCountNoSpaces"]}');
    print('  Avg word length: ${analysis["averageWordLength"].toStringAsFixed(1)}');
    print('  Longest: "${analysis["longestWord"]}"');
    print('  Shortest: "${analysis["shortestWord"]}"');
  }
}

// Problem 10: Caesar Cipher Encryption/Decryption
void problem10_caesarCipher() {
  print('Problem: Implement Caesar cipher encryption and decryption');
  
  String caesarEncrypt(String text, int shift) {
    StringBuffer result = StringBuffer();
    
    for (int i = 0; i < text.length; i++) {
      String char = text[i];
      
      if (char.toUpperCase().codeUnitAt(0) >= 65 && char.toUpperCase().codeUnitAt(0) <= 90) {
        // Handle letters
        bool isUpperCase = char == char.toUpperCase();
        char = char.toUpperCase();
        
        int charCode = char.codeUnitAt(0);
        int shiftedCode = ((charCode - 65 + shift) % 26) + 65;
        String shiftedChar = String.fromCharCode(shiftedCode);
        
        result.write(isUpperCase ? shiftedChar : shiftedChar.toLowerCase());
      } else {
        // Keep non-letters unchanged
        result.write(char);
      }
    }
    
    return result.toString();
  }
  
  String caesarDecrypt(String text, int shift) {
    return caesarEncrypt(text, -shift);
  }
  
  // Brute force decoder (try all shifts)
  List<String> caesarBruteForce(String encryptedText) {
    List<String> results = [];
    
    for (int shift = 0; shift < 26; shift++) {
      String decoded = caesarDecrypt(encryptedText, shift);
      results.add('Shift $shift: $decoded');
    }
    
    return results;
  }
  
  String test = 'Hello World Programming!';
  int shift = 3;
  
  String encrypted = caesarEncrypt(test, shift);
  String decrypted = caesarDecrypt(encrypted, shift);
  
  print('Original: "$test"');
  print('Encrypted (shift $shift): "$encrypted"');
  print('Decrypted: "$decrypted"');
  print('Correct: ${test == decrypted}');
  
  print('\nBrute force decode of "$encrypted":');
  List<String> bruteResults = caesarBruteForce(encrypted);
  for (int i = 0; i < 5; i++) { // Show first 5 results
    print('  ${bruteResults[i]}');
  }
  print('  ... (${bruteResults.length - 5} more)');
  
  print('\n🎉 All string problems completed!');
}

/*
SUMMARY OF STRING PROBLEMS:

1. Reverse String - Manual iteration vs built-in methods
2. Palindrome Check - String manipulation and comparison
3. Character Frequency - Map usage for counting
4. Remove Vowels - Character filtering and regex
5. Capitalize Words - String splitting and transformation
6. Longest Word - List processing and comparison
7. String Compression - Run-length encoding algorithm
8. Anagram Checker - Sorting and frequency analysis
9. Word Count - Regex for handling multiple spaces
10. Caesar Cipher - Character manipulation and modular arithmetic

KEY CONCEPTS COVERED:
- String iteration and character access
- String building with StringBuffer for performance
- Regular expressions for pattern matching
- Map usage for frequency counting
- List processing and functional methods
- Character code manipulation
- Algorithm optimization techniques
*/