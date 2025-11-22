// 04_collections_advanced.dart
// Advanced collection operations for Python developers

// Creating a simple stack (like Python's list used as stack)
class Stack<T> {
  final List<T> _items = [];
  
  void push(T item) => _items.add(item);
  T? pop() => _items.isNotEmpty ? _items.removeLast() : null;
  T? peek() => _items.isNotEmpty ? _items.last : null;
  bool get isEmpty => _items.isEmpty;
  int get length => _items.length;
  
  @override
  String toString() => 'Stack($_items)';
}

void main() {
  print('=== ADVANCED COLLECTIONS ===\n');
  
  // ========================================
  // LIST OPERATIONS (like Python lists)
  // ========================================
  
  print('📋 ADVANCED LIST OPERATIONS:');
  
  List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  List<String> names = ['Alice', 'Bob', 'Charlie', 'Diana', 'Eve'];
  
  // Python-style list comprehensions using map/where/fold
  
  // Python: [x * 2 for x in numbers]
  List<int> doubled = numbers.map((x) => x * 2).toList();
  print('Doubled: $doubled');
  
  // Python: [x for x in numbers if x % 2 == 0]
  List<int> evenNumbers = numbers.where((x) => x % 2 == 0).toList();
  print('Even numbers: $evenNumbers');
  
  // Python: [x * 2 for x in numbers if x > 5]
  List<int> doubledFiltered = numbers
      .where((x) => x > 5)
      .map((x) => x * 2)
      .toList();
  print('Doubled numbers > 5: $doubledFiltered');
  
  // Python: sum(numbers)
  int sum = numbers.reduce((a, b) => a + b);
  print('Sum: $sum');
  
  // Python: max(numbers), min(numbers)
  int maximum = numbers.reduce((a, b) => a > b ? a : b);
  int minimum = numbers.reduce((a, b) => a < b ? a : b);
  print('Max: $maximum, Min: $minimum');
  
  // List slicing (like Python slicing)
  print('First 3: ${numbers.take(3).toList()}');        // numbers[:3]
  print('Last 3: ${numbers.skip(numbers.length - 3).toList()}'); // numbers[-3:]
  print('Skip 2, take 3: ${numbers.skip(2).take(3).toList()}');  // numbers[2:5]
  
  // Sorting (like Python's sorted())
  List<String> sortedNames = [...names]..sort();        // Copy and sort
  List<String> namesByLength = [...names]; // Create a copy for sorting
  namesByLength.sort((a, b) => a.length.compareTo(b.length));   // Sort by length
  print('Sorted names: $sortedNames');
  print('By length: $namesByLength\n');
  
  // ========================================
  // MAP OPERATIONS (like Python dictionaries)
  // ========================================
  
  print('🗺️ ADVANCED MAP OPERATIONS:');
  
  Map<String, int> scores = {
    'Alice': 95,
    'Bob': 87,
    'Charlie': 92,
    'Diana': 98
  };
  
  // Python: {k: v for k, v in scores.items() if v > 90}
  Map<String, int> highScores = Map.fromEntries(
    scores.entries.where((entry) => entry.value > 90)
  );
  print('High scores (>90): $highScores');
  
  // Python: {k: v * 1.1 for k, v in scores.items()}
  Map<String, double> boostedScores = scores.map(
    (key, value) => MapEntry(key, value * 1.1)
  );
  print('Boosted scores: $boostedScores');
  
  // Merging maps (like Python's dict.update())
  Map<String, int> newScores = {'Frank': 89, 'Grace': 96};
  Map<String, int> allScores = {...scores, ...newScores};
  print('All scores: $allScores');
  
  // Getting with default (like Python's dict.get())
  int aliceScore = scores['Alice'] ?? 0;        // Like scores.get('Alice', 0)
  int unknownScore = scores['Unknown'] ?? 0;    // Like scores.get('Unknown', 0)
  print('Alice score: $aliceScore, Unknown score: $unknownScore\n');
  
  // ========================================
  // SET OPERATIONS (like Python sets)
  // ========================================
  
  print('🔢 ADVANCED SET OPERATIONS:');
  
  Set<int> set1 = {1, 2, 3, 4, 5};
  Set<int> set2 = {4, 5, 6, 7, 8};
  
  // Python set operations
  Set<int> union = set1.union(set2);              // set1 | set2
  Set<int> intersection = set1.intersection(set2); // set1 & set2
  Set<int> difference = set1.difference(set2);     // set1 - set2
  
  print('Set1: $set1');
  print('Set2: $set2');
  print('Union: $union');
  print('Intersection: $intersection');
  print('Difference: $difference');
  
  // Checking relationships
  bool isSubset = {1, 2}.every((element) => set1.contains(element));
  bool isSuperset = set1.containsAll({1, 2});
  print('Is {1,2} subset of set1: $isSubset');
  print('Is set1 superset of {1,2}: $isSuperset\n');
  
  // ========================================
  // FUNCTIONAL PROGRAMMING
  // ========================================
  
  print('🔧 FUNCTIONAL OPERATIONS:');
  
  List<String> words = ['hello', 'world', 'dart', 'programming'];
  
  // forEach (like Python's for loop)
  print('Words:');
  words.forEach((word) => print('  - $word'));
  
  // any/every (like Python's any()/all())
  bool hasLongWord = words.any((word) => word.length > 5);
  bool allShortWords = words.every((word) => word.length < 20);
  print('Has long word: $hasLongWord');
  print('All short words: $allShortWords');
  
  // firstWhere/lastWhere (like Python's next() with filter)
  String? firstLongWord = words.firstWhere(
    (word) => word.length > 5,
    orElse: () => 'none'
  );
  print('First long word: $firstLongWord');
  
  // Chaining operations (like Python's method chaining)
  List<String> result = words
      .where((word) => word.length > 4)     // Filter
      .map((word) => word.toUpperCase())    // Transform
      .toList();                            // Collect
  print('Processed words: $result\n');
  
  // ========================================
  // CUSTOM COLLECTIONS
  // ========================================
  
  print('📚 CUSTOM COLLECTIONS:');
  
  Stack<String> stack = Stack<String>();
  stack.push('first');
  stack.push('second');
  stack.push('third');
  
  print('Stack: $stack');
  print('Pop: ${stack.pop()}');
  print('Peek: ${stack.peek()}');
  print('Stack after operations: $stack');
  
  // Creating a counter (like Python's collections.Counter)
  Map<String, int> countWords(List<String> words) {
    Map<String, int> counts = {};
    for (String word in words) {
      counts[word] = (counts[word] ?? 0) + 1;
    }
    return counts;
  }
  
  List<String> text = ['apple', 'banana', 'apple', 'cherry', 'banana', 'apple'];
  Map<String, int> wordCounts = countWords(text);
  print('Word counts: $wordCounts\n');
  
  // ========================================
  // PERFORMANCE TIPS
  // ========================================
  
  print('⚡ PERFORMANCE TIPS:');
  
  // Use const for compile-time constants
  const List<String> constList = ['a', 'b', 'c'];  // Efficient
  final List<String> finalList = ['a', 'b', 'c'];  // Runtime constant
  
  print('Const list: $constList');
  print('Final list: $finalList');
  
  // Use appropriate collection types
  print('Use Set for uniqueness, List for order, Map for key-value');
  print('Use where().first instead of firstWhere() when you know element exists');
  print('Use expand() to flatten nested collections');
  
  // Example of expand (like Python's itertools.chain.from_iterable)
  List<List<int>> nested = [[1, 2], [3, 4], [5, 6]];
  List<int> flattened = nested.expand((list) => list).toList();
  print('Nested: $nested');
  print('Flattened: $flattened');
}

/*
COLLECTION OPERATIONS CHEAT SHEET (Python → Dart):

Python                     | Dart Equivalent                    | Notes
---------------------------|------------------------------------|--------------------------
[x for x in lst]          | lst.map((x) => x).toList()        | Map and collect
[x for x in lst if cond]  | lst.where((x) => cond).toList()   | Filter and collect
sum(lst)                  | lst.reduce((a,b) => a + b)        | Fold operation
max(lst)                  | lst.reduce((a,b) => a>b?a:b)      | Find maximum
any(lst)                  | lst.any((x) => condition)         | Check if any match
all(lst)                  | lst.every((x) => condition)       | Check if all match
lst[:3]                   | lst.take(3).toList()              | Take first n
lst[-3:]                  | lst.skip(len-3).toList()          | Skip to last n
dict.get(key, default)    | map[key] ?? default               | Get with default
set1 | set2               | set1.union(set2)                  | Set union
set1 & set2               | set1.intersection(set2)           | Set intersection
*/