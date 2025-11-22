// 12_list_problems.dart
// List (Array) manipulation problems with solutions

void main() {
  print('=== LIST PROBLEMS & SOLUTIONS ===\n');
  
  print('🎯 Problem 1: Find Maximum and Minimum');
  problem1();
  
  print('\n🎯 Problem 2: Remove Duplicates');
  problem2();
  
  print('\n🎯 Problem 3: Reverse Array');
  problem3();
  
  print('\n🎯 Problem 4: Find Second Largest');
  problem4();
  
  print('\n🎯 Problem 5: Merge Two Sorted Arrays');
  problem5();
  
  print('\n🎯 Problem 6: Array Rotation');
  problem6();
  
  print('\n🎯 Problem 7: Find Missing Number');
  problem7();
  
  print('\n🎯 Problem 8: Two Sum Problem');
  problem8();
  
  print('\n🎯 Problem 9: Group Anagrams');
  problem9();
  
  print('\n🎯 Problem 10: Matrix Operations');
  problem10();
  
  print('\n🎉 All list problems completed!');
}

// Problem 1: Find Maximum and Minimum in Array
void problem1() {
  print('Problem: Find max and min in array efficiently');
  
  List<int> numbers = [64, 34, 25, 12, 22, 11, 90, 5, 77, 30];
  print('Array: $numbers');
  
  // Solution 1: Using built-in methods
  int max1 = numbers.reduce((a, b) => a > b ? a : b);
  int min1 = numbers.reduce((a, b) => a < b ? a : b);
  print('Built-in - Max: $max1, Min: $min1');
  
  // Solution 2: Manual iteration
  int max2 = numbers[0];
  int min2 = numbers[0];
  for (int num in numbers) {
    if (num > max2) max2 = num;
    if (num < min2) min2 = num;
  }
  print('Manual - Max: $max2, Min: $min2');
  
  // Solution 3: Find both with index
  int maxIndex = 0;
  int minIndex = 0;
  for (int i = 1; i < numbers.length; i++) {
    if (numbers[i] > numbers[maxIndex]) maxIndex = i;
    if (numbers[i] < numbers[minIndex]) minIndex = i;
  }
  print('With indexes - Max: ${numbers[maxIndex]} at $maxIndex, Min: ${numbers[minIndex]} at $minIndex');
}

// Problem 2: Remove Duplicates from Array
void problem2() {
  print('Problem: Remove duplicates from array');
  
  List<int> withDuplicates = [1, 2, 2, 3, 4, 4, 5, 1, 6, 6];
  print('With duplicates: $withDuplicates');
  
  // Solution 1: Using Set
  List<int> unique1 = withDuplicates.toSet().toList();
  print('Using Set: $unique1');
  
  // Solution 2: Using Map to preserve order
  List<int> unique2 = [];
  Set<int> seen = {};
  for (int num in withDuplicates) {
    if (!seen.contains(num)) {
      seen.add(num);
      unique2.add(num);
    }
  }
  print('Preserving order: $unique2');
  
  // Solution 3: Count occurrences
  Map<int, int> frequency = {};
  for (int num in withDuplicates) {
    frequency[num] = (frequency[num] ?? 0) + 1;
  }
  print('Frequencies: $frequency');
  
  // Get only duplicates
  List<int> duplicates = frequency.entries
      .where((entry) => entry.value > 1)
      .map((entry) => entry.key)
      .toList();
  print('Duplicate values: $duplicates');
}

// Problem 3: Reverse Array in Different Ways
void problem3() {
  print('Problem: Reverse array using different approaches');
  
  List<String> original = ['apple', 'banana', 'cherry', 'date', 'elderberry'];
  print('Original: $original');
  
  // Solution 1: Built-in reversed
  List<String> reversed1 = original.reversed.toList();
  print('Built-in reversed: $reversed1');
  
  // Solution 2: Manual swapping (in-place)
  List<String> forInPlace = [...original];
  for (int i = 0; i < forInPlace.length ~/ 2; i++) {
    String temp = forInPlace[i];
    forInPlace[i] = forInPlace[forInPlace.length - 1 - i];
    forInPlace[forInPlace.length - 1 - i] = temp;
  }
  print('In-place swapping: $forInPlace');
  
  // Solution 3: Using stack approach
  List<String> stack = [];
  for (String item in original) {
    stack.add(item);
  }
  List<String> reversed3 = [];
  while (stack.isNotEmpty) {
    reversed3.add(stack.removeLast());
  }
  print('Stack approach: $reversed3');
}

// Problem 4: Find Second Largest Number
void problem4() {
  print('Problem: Find second largest number');
  
  List<int> numbers = [12, 35, 1, 10, 34, 1];
  print('Numbers: $numbers');
  
  // Solution 1: Sort and get second last unique
  List<int> uniqueSorted = numbers.toSet().toList()..sort();
  if (uniqueSorted.length < 2) {
    print('Not enough unique numbers');
    return;
  }
  int secondLargest1 = uniqueSorted[uniqueSorted.length - 2];
  print('After sorting unique: $secondLargest1');
  
  // Solution 2: Two-pass algorithm
  int largest = numbers.reduce((a, b) => a > b ? a : b);
  int secondLargest2 = numbers
      .where((num) => num < largest)
      .fold(numbers[0], (a, b) => a > b ? a : b);
  print('Two-pass algorithm: $secondLargest2');
  
  // Solution 3: Single pass
  int first = numbers[0];
  int second = numbers[0];
  for (int num in numbers) {
    if (num > first) {
      second = first;
      first = num;
    } else if (num > second && num < first) {
      second = num;
    }
  }
  print('Single pass: $second');
}

// Problem 5: Merge Two Sorted Arrays
void problem5() {
  print('Problem: Merge two sorted arrays');
  
  List<int> arr1 = [1, 3, 5, 7, 9];
  List<int> arr2 = [2, 4, 6, 8, 10, 12];
  print('Array 1: $arr1');
  print('Array 2: $arr2');
  
  // Solution 1: Simple concatenate and sort
  List<int> merged1 = [...arr1, ...arr2]..sort();
  print('Concatenate & sort: $merged1');
  
  // Solution 2: Two-pointer technique
  List<int> merged2 = [];
  int i = 0, j = 0;
  
  while (i < arr1.length && j < arr2.length) {
    if (arr1[i] <= arr2[j]) {
      merged2.add(arr1[i]);
      i++;
    } else {
      merged2.add(arr2[j]);
      j++;
    }
  }
  
  // Add remaining elements
  while (i < arr1.length) {
    merged2.add(arr1[i]);
    i++;
  }
  while (j < arr2.length) {
    merged2.add(arr2[j]);
    j++;
  }
  
  print('Two-pointer technique: $merged2');
  
  // Find common elements
  Set<int> common = Set.from(arr1).intersection(Set.from(arr2));
  print('Common elements: ${common.toList()}');
}

// Problem 6: Array Rotation
void problem6() {
  print('Problem: Rotate array left and right');
  
  List<int> array = [1, 2, 3, 4, 5, 6, 7];
  int positions = 3;
  
  print('Original: $array');
  print('Rotate by: $positions positions');
  
  // Left rotation
  List<int> leftRotated = [];
  for (int i = positions; i < array.length; i++) {
    leftRotated.add(array[i]);
  }
  for (int i = 0; i < positions; i++) {
    leftRotated.add(array[i]);
  }
  print('Left rotated: $leftRotated');
  
  // Right rotation
  List<int> rightRotated = [];
  for (int i = array.length - positions; i < array.length; i++) {
    rightRotated.add(array[i]);
  }
  for (int i = 0; i < array.length - positions; i++) {
    rightRotated.add(array[i]);
  }
  print('Right rotated: $rightRotated');
  
  // Using built-in methods
  List<int> leftBuiltIn = [...array.skip(positions), ...array.take(positions)];
  List<int> rightBuiltIn = [...array.skip(array.length - positions), ...array.take(array.length - positions)];
  print('Left (built-in): $leftBuiltIn');
  print('Right (built-in): $rightBuiltIn');
}

// Problem 7: Find Missing Number
void problem7() {
  print('Problem: Find missing number in sequence');
  
  // Array from 1 to n with one missing number
  List<int> nums = [1, 2, 4, 5, 6]; // Missing 3
  int n = nums.length + 1; // Should have n numbers
  
  print('Array: $nums');
  print('Should contain numbers 1 to $n');
  
  // Solution 1: Sum formula
  int expectedSum = n * (n + 1) ~/ 2;
  int actualSum = nums.reduce((a, b) => a + b);
  int missing1 = expectedSum - actualSum;
  print('Using sum formula: Missing = $missing1');
  
  // Solution 2: XOR approach
  int xorAll = 0;
  int xorArray = 0;
  
  for (int i = 1; i <= n; i++) {
    xorAll ^= i;
  }
  
  for (int num in nums) {
    xorArray ^= num;
  }
  
  int missing2 = xorAll ^ xorArray;
  print('Using XOR: Missing = $missing2');
  
  // Solution 3: Set difference
  Set<int> complete = Set.from(List.generate(n, (i) => i + 1));
  Set<int> given = Set.from(nums);
  Set<int> missing3 = complete.difference(given);
  print('Using Set difference: Missing = ${missing3.first}');
  
  // Find multiple missing numbers
  List<int> incomplete = [1, 2, 5, 6, 8]; // Missing 3, 4, 7
  int maxNum = 8;
  Set<int> completeSet = Set.from(List.generate(maxNum, (i) => i + 1));
  Set<int> incompleteSet = Set.from(incomplete);
  List<int> allMissing = completeSet.difference(incompleteSet).toList()..sort();
  print('Multiple missing from $incomplete: $allMissing');
}

// Problem 8: Two Sum Problem
void problem8() {
  print('Problem: Find two numbers that add up to target');
  
  List<int> nums = [2, 7, 11, 15, 3, 6];
  int target = 9;
  
  print('Array: $nums');
  print('Target sum: $target');
  
  // Solution 1: Brute force
  List<int>? result1;
  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] + nums[j] == target) {
        result1 = [i, j];
        break;
      }
    }
    if (result1 != null) break;
  }
  
  if (result1 != null) {
    print('Brute force: indices $result1, values [${nums[result1[0]]}, ${nums[result1[1]]}]');
  }
  
  // Solution 2: Hash map approach
  Map<int, int> numToIndex = {};
  List<int>? result2;
  
  for (int i = 0; i < nums.length; i++) {
    int complement = target - nums[i];
    if (numToIndex.containsKey(complement)) {
      result2 = [numToIndex[complement]!, i];
      break;
    }
    numToIndex[nums[i]] = i;
  }
  
  if (result2 != null) {
    print('Hash map: indices $result2, values [${nums[result2[0]]}, ${nums[result2[1]]}]');
  }
  
  // Find all pairs that sum to target
  List<List<int>> allPairs = [];
  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] + nums[j] == target) {
        allPairs.add([nums[i], nums[j]]);
      }
    }
  }
  print('All pairs summing to $target: $allPairs');
}

// Problem 9: Group Anagrams
void problem9() {
  print('Problem: Group strings that are anagrams');
  
  List<String> words = ['eat', 'tea', 'tan', 'ate', 'nat', 'bat'];
  print('Words: $words');
  
  Map<String, List<String>> groups = {};
  
  for (String word in words) {
    // Create a key by sorting the characters
    List<String> chars = word.split('')..sort();
    String key = chars.join('');
    
    if (!groups.containsKey(key)) {
      groups[key] = [];
    }
    groups[key]!.add(word);
  }
  
  print('Anagram groups:');
  groups.forEach((key, group) {
    print('  Key "$key": $group');
  });
  
  // Get only groups with more than one word
  List<List<String>> anagramGroups = groups.values
      .where((group) => group.length > 1)
      .toList();
  
  print('Groups with anagrams: $anagramGroups');
}

// Problem 10: Matrix Operations
void problem10() {
  print('Problem: Basic matrix operations with 2D lists');
  
  List<List<int>> matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9]
  ];
  
  print('Matrix:');
  for (List<int> row in matrix) {
    print('  $row');
  }
  
  // Transpose matrix
  List<List<int>> transposed = [];
  for (int col = 0; col < matrix[0].length; col++) {
    List<int> newRow = [];
    for (int row = 0; row < matrix.length; row++) {
      newRow.add(matrix[row][col]);
    }
    transposed.add(newRow);
  }
  
  print('Transposed:');
  for (List<int> row in transposed) {
    print('  $row');
  }
  
  // Get diagonal elements
  List<int> mainDiagonal = [];
  List<int> antiDiagonal = [];
  
  for (int i = 0; i < matrix.length; i++) {
    mainDiagonal.add(matrix[i][i]);
    antiDiagonal.add(matrix[i][matrix.length - 1 - i]);
  }
  
  print('Main diagonal: $mainDiagonal');
  print('Anti diagonal: $antiDiagonal');
  
  // Sum of each row and column
  print('Row sums:');
  for (int i = 0; i < matrix.length; i++) {
    int rowSum = matrix[i].reduce((a, b) => a + b);
    print('  Row $i: $rowSum');
  }
  
  print('Column sums:');
  for (int col = 0; col < matrix[0].length; col++) {
    int colSum = 0;
    for (int row = 0; row < matrix.length; row++) {
      colSum += matrix[row][col];
    }
    print('  Column $col: $colSum');
  }
  
  // Find maximum element and its position
  int max = matrix[0][0];
  int maxRow = 0;
  int maxCol = 0;
  
  for (int i = 0; i < matrix.length; i++) {
    for (int j = 0; j < matrix[i].length; j++) {
      if (matrix[i][j] > max) {
        max = matrix[i][j];
        maxRow = i;
        maxCol = j;
      }
    }
  }
  
  print('Maximum element: $max at position [$maxRow, $maxCol]');
}

/*
SUMMARY OF LIST PROBLEMS:

1. Min/Max Finding - Different approaches to find extremes
2. Remove Duplicates - Set operations and manual filtering
3. Array Reversal - Multiple reversal techniques
4. Second Largest - Efficient algorithms without full sorting
5. Merge Sorted Arrays - Two-pointer technique
6. Array Rotation - Left/right rotation algorithms
7. Missing Number - Mathematical and XOR approaches
8. Two Sum - Hash map optimization of brute force
9. Group Anagrams - String sorting and grouping
10. Matrix Operations - 2D array manipulations

KEY CONCEPTS COVERED:
- Array traversal and indexing
- Two-pointer technique
- Hash map for optimization
- Set operations for uniqueness
- Sorting and comparison algorithms
- Mathematical formulas (sum, XOR)
- 2D array (matrix) operations
- Functional programming with where, map, reduce
*/