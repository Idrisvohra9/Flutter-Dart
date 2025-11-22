// 08_arrays_lists_detailed.dart
// Complete guide to Dart Lists (Arrays) - syntax and built-in functions

void main() {
  print('=== DART LISTS (ARRAYS) COMPREHENSIVE GUIDE ===\n');
  
  // ========================================
  // LIST CREATION & INITIALIZATION
  // ========================================
  
  print('📋 LIST CREATION:');
  
  // Different ways to create lists
  List<int> emptyList = [];
  List<int> numbersTyped = <int>[1, 2, 3, 4, 5];
  var numbersInferred = [1, 2, 3, 4, 5];
  List<String> fruits = ['apple', 'banana', 'orange'];
  
  // Fixed-length list
  List<int> fixedList = List.filled(5, 0); // [0, 0, 0, 0, 0]
  
  // Generated list
  List<int> generated = List.generate(5, (index) => index * 2); // [0, 2, 4, 6, 8]
  
  // List from other iterables
  Set<int> uniqueSet = {1, 2, 3}; // Remove duplicates first
  List<int> fromSet = uniqueSet.toList(); // [1, 2, 3]
  List<String> fromString = 'hello'.split(''); // ['h', 'e', 'l', 'l', 'o']
  
  print('Empty list: $emptyList');
  print('Typed numbers: $numbersTyped');
  print('Inferred numbers: $numbersInferred');
  print('Fruits: $fruits');
  print('Fixed list: $fixedList');
  print('Generated list: $generated');
  print('From set: $fromSet');
  print('From string: $fromString');
  print('');
  
  // ========================================
  // LIST PROPERTIES
  // ========================================
  
  print('📊 LIST PROPERTIES:');
  
  List<String> colors = ['red', 'green', 'blue', 'yellow'];
  
  print('Colors: $colors');
  print('Length: ${colors.length}');
  print('Is empty: ${colors.isEmpty}');
  print('Is not empty: ${colors.isNotEmpty}');
  print('First element: ${colors.first}');
  print('Last element: ${colors.last}');
  print('Single element (if only one): ${['single'].single}');
  print('Runtime type: ${colors.runtimeType}');
  print('Hash code: ${colors.hashCode}');
  print('');
  
  // ========================================
  // ACCESSING ELEMENTS
  // ========================================
  
  print('🔍 ACCESSING ELEMENTS:');
  
  List<int> numbers = [10, 20, 30, 40, 50];
  
  print('Numbers: $numbers');
  print('Element at index 0: ${numbers[0]}');
  print('Element at index 2: ${numbers[2]}');
  print('Last element: ${numbers[numbers.length - 1]}');
  
  // Safe access with elementAt
  print('Element at index 1: ${numbers.elementAt(1)}');
  
  // Getting sublist (like array slicing)
  List<int> sublist = numbers.sublist(1, 4); // From index 1 to 3
  print('Sublist [1:4]: $sublist');
  
  List<int> fromIndex = numbers.sublist(2); // From index 2 to end
  print('From index 2: $fromIndex');
  print('');
  
  // ========================================
  // ADDING ELEMENTS
  // ========================================
  
  print('➕ ADDING ELEMENTS:');
  
  List<String> animals = ['cat', 'dog'];
  print('Initial: $animals');
  
  // Add single element
  animals.add('bird');
  print('After add: $animals');
  
  // Add multiple elements
  animals.addAll(['fish', 'rabbit']);
  print('After addAll: $animals');
  
  // Insert at specific index
  animals.insert(1, 'elephant');
  print('After insert at index 1: $animals');
  
  // Insert multiple at specific index
  animals.insertAll(3, ['lion', 'tiger']);
  print('After insertAll at index 3: $animals');
  print('');
  
  // ========================================
  // REMOVING ELEMENTS
  // ========================================
  
  print('➖ REMOVING ELEMENTS:');
  
  List<String> cities = ['Tokyo', 'London', 'Paris', 'New York', 'Sydney'];
  print('Initial: $cities');
  
  // Remove by value
  bool removed = cities.remove('Paris');
  print('Removed Paris: $removed, List: $cities');
  
  // Remove at index
  String removedCity = cities.removeAt(1);
  print('Removed at index 1: $removedCity, List: $cities');
  
  // Remove last element
  String lastRemoved = cities.removeLast();
  print('Removed last: $lastRemoved, List: $cities');
  
  // Remove range
  cities.addAll(['Berlin', 'Madrid', 'Rome']);
  print('Before range removal: $cities');
  cities.removeRange(2, 4); // Remove from index 2 to 3
  print('After removeRange(2, 4): $cities');
  
  // Remove where condition is true
  List<int> nums = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  nums.removeWhere((num) => num % 2 == 0); // Remove even numbers
  print('Odd numbers only: $nums');
  
  // Clear all elements
  List<String> temp = ['a', 'b', 'c'];
  temp.clear();
  print('After clear: $temp');
  print('');
  
  // ========================================
  // UPDATING ELEMENTS
  // ========================================
  
  print('🔄 UPDATING ELEMENTS:');
  
  List<String> languages = ['Java', 'Python', 'C++'];
  print('Initial: $languages');
  
  // Update single element
  languages[0] = 'Dart';
  print('After updating index 0: $languages');
  
  // Update range
  languages.setRange(1, 3, ['Flutter', 'JavaScript']);
  print('After setRange: $languages');
  
  // Replace range with different length
  List<int> scores = [10, 20, 30, 40, 50];
  scores.replaceRange(1, 4, [25, 35]); // Replace 3 elements with 2
  print('After replaceRange: $scores');
  print('');
  
  // ========================================
  // SEARCHING & CHECKING
  // ========================================
  
  print('🔍 SEARCHING & CHECKING:');
  
  List<String> programmingLanguages = ['Dart', 'Java', 'Python', 'JavaScript', 'C#'];
  
  print('Languages: $programmingLanguages');
  
  // Check if contains
  print('Contains "Dart": ${programmingLanguages.contains("Dart")}');
  print('Contains "Ruby": ${programmingLanguages.contains("Ruby")}');
  
  // Find index
  int dartIndex = programmingLanguages.indexOf('Dart');
  int rubyIndex = programmingLanguages.indexOf('Ruby'); // Returns -1 if not found
  print('Index of "Dart": $dartIndex');
  print('Index of "Ruby": $rubyIndex');
  
  // Find last index
  List<String> repeated = ['a', 'b', 'c', 'b', 'd'];
  print('Repeated list: $repeated');
  print('Last index of "b": ${repeated.lastIndexOf("b")}');
  
  // Check if any/every element matches condition
  List<int> testNumbers = [2, 4, 6, 8, 10];
  bool anyOdd = testNumbers.any((n) => n % 2 == 1);
  bool allEven = testNumbers.every((n) => n % 2 == 0);
  print('Test numbers: $testNumbers');
  print('Any odd: $anyOdd');
  print('All even: $allEven');
  print('');
  
  // ========================================
  // SORTING & REVERSING
  // ========================================
  
  print('🔄 SORTING & REVERSING:');
  
  List<int> unsortedNumbers = [5, 2, 8, 1, 9, 3];
  List<String> unsortedNames = ['Charlie', 'Alice', 'Bob', 'Diana'];
  
  print('Unsorted numbers: $unsortedNumbers');
  print('Unsorted names: $unsortedNames');
  
  // Sort in-place
  List<int> numbersCopy = [...unsortedNumbers];
  numbersCopy.sort();
  print('Sorted numbers: $numbersCopy');
  
  // Sort with custom comparator
  List<String> namesCopy = [...unsortedNames];
  namesCopy.sort((a, b) => a.length.compareTo(b.length)); // Sort by length
  print('Names sorted by length: $namesCopy');
  
  // Reverse
  List<int> numbersReversed = [...unsortedNumbers];
  numbersReversed.sort();
  numbersReversed = numbersReversed.reversed.toList();
  print('Sorted then reversed: $numbersReversed');
  
  // Shuffle
  List<String> shuffleNames = [...unsortedNames];
  shuffleNames.shuffle();
  print('Shuffled names: $shuffleNames');
  print('');
  
  // ========================================
  // FUNCTIONAL OPERATIONS
  // ========================================
  
  print('🎯 FUNCTIONAL OPERATIONS:');
  
  List<int> originalNumbers = [1, 2, 3, 4, 5];
  
  print('Original: $originalNumbers');
  
  // Map - transform each element
  List<int> doubled = originalNumbers.map((n) => n * 2).toList();
  List<String> asStrings = originalNumbers.map((n) => 'Number: $n').toList();
  print('Doubled: $doubled');
  print('As strings: $asStrings');
  
  // Where - filter elements
  List<int> evenOnly = originalNumbers.where((n) => n % 2 == 0).toList();
  List<int> greaterThan3 = originalNumbers.where((n) => n > 3).toList();
  print('Even only: $evenOnly');
  print('Greater than 3: $greaterThan3');
  
  // Reduce - combine all elements into single value
  int sum = originalNumbers.reduce((a, b) => a + b);
  int product = originalNumbers.reduce((a, b) => a * b);
  print('Sum: $sum');
  print('Product: $product');
  
  // Fold - like reduce but with initial value
  int sumWithInitial = originalNumbers.fold(10, (prev, curr) => prev + curr);
  String concatenated = originalNumbers.fold('', (prev, curr) => '$prev$curr');
  print('Sum with initial 10: $sumWithInitial');
  print('Concatenated: "$concatenated"');
  
  // Take and skip
  List<int> firstThree = originalNumbers.take(3).toList();
  List<int> skipTwo = originalNumbers.skip(2).toList();
  print('First 3: $firstThree');
  print('Skip 2: $skipTwo');
  print('');
  
  // ========================================
  // ADVANCED OPERATIONS
  // ========================================
  
  print('🎯 ADVANCED OPERATIONS:');
  
  // Expand - flatten nested lists
  List<List<int>> nestedLists = [[1, 2], [3, 4], [5, 6]];
  List<int> flattened = nestedLists.expand((list) => list).toList();
  print('Nested: $nestedLists');
  print('Flattened: $flattened');
  
  // Group by (custom implementation)
  List<String> words = ['apple', 'apricot', 'banana', 'blueberry', 'cherry'];
  Map<String, List<String>> groupedByFirstLetter = {};
  for (String word in words) {
    String firstLetter = word[0];
    groupedByFirstLetter.putIfAbsent(firstLetter, () => []).add(word);
  }
  print('Grouped by first letter: $groupedByFirstLetter');
  
  // Find first/last matching condition
  List<int> mixedNumbers = [1, 3, 6, 8, 9, 12];
  int firstEven = mixedNumbers.firstWhere((n) => n % 2 == 0);
  int lastEven = mixedNumbers.lastWhere((n) => n % 2 == 0);
  print('Mixed numbers: $mixedNumbers');
  print('First even: $firstEven');
  print('Last even: $lastEven');
  
  // Safe finding with orElse
  int? firstNegative = mixedNumbers.cast<int?>().firstWhere(
    (n) => n! < 0, 
    orElse: () => null
  );
  print('First negative (or null): $firstNegative');
  print('');
  
  // ========================================
  // LIST COMPARISON & EQUALITY
  // ========================================
  
  print('⚖️ LIST COMPARISON:');
  
  List<int> list1 = [1, 2, 3];
  List<int> list2 = [1, 2, 3];
  List<int> list3 = [3, 2, 1];
  
  print('List1: $list1');
  print('List2: $list2');
  print('List3: $list3');
  
  // Reference equality (same object)
  print('list1 == list2: ${list1 == list2}'); // Content equality in Dart
  print('identical(list1, list2): ${identical(list1, list2)}'); // Reference equality
  
  // Custom element-wise comparison
  bool listsEqual(List a, List b) {
    if (a.length != b.length) return false;
    for (int i = 0; i < a.length; i++) {
      if (a[i] != b[i]) return false;
    }
    return true;
  }
  
  print('Custom equality list1 vs list3: ${listsEqual(list1, list3)}');
  print('');
  
  // ========================================
  // IMMUTABLE OPERATIONS
  // ========================================
  
  print('🔒 IMMUTABLE OPERATIONS:');
  
  // Creating copies
  List<int> original = [1, 2, 3, 4, 5];
  List<int> shallowCopy = [...original]; // Spread operator
  List<int> deepCopy = List.from(original);
  List<int> typedCopy = List<int>.from(original);
  
  print('Original: $original');
  print('Deep copy: $deepCopy');
  print('Typed copy: $typedCopy');
  
  // Modify copy to show independence
  shallowCopy.add(6);
  print('After modifying copy: Original=$original, Copy=$shallowCopy');
  
  // Const lists (compile-time constants)
  const List<String> constantFruits = ['apple', 'banana', 'orange'];
  print('Const fruits: $constantFruits');
  // constantFruits.add('grape'); // This would cause an error
  
  // Unmodifiable list
  List<String> modifiableColors = ['red', 'green', 'blue'];
  List<String> unmodifiableColors = List.unmodifiable(modifiableColors);
  print('Unmodifiable colors: $unmodifiableColors');
  // unmodifiableColors.add('yellow'); // This would throw an error
  print('');
  
  // ========================================
  // PERFORMANCE TIPS
  // ========================================
  
  print('⚡ PERFORMANCE TIPS:');
  
  print('✓ Use const for compile-time constant lists');
  print('✓ Use List.filled() for large lists with same initial value');
  print('✓ Use List.generate() for computed initial values');
  print('✓ Prefer removeWhere() over multiple remove() calls');
  print('✓ Use where().first over firstWhere() when element exists');
  print('✓ Use expand() to flatten instead of nested loops');
  print('✓ Use fold() over reduce() when you need an initial value');
  
  print('\n🎉 List guide complete!');
}

/*
LIST METHOD SUMMARY:

CREATION:
- [], List<T>(), List.filled(), List.generate(), List.from()

PROPERTIES:
- .length, .isEmpty, .isNotEmpty, .first, .last, .single

ACCESS:
- list[index], .elementAt(index), .sublist(start, [end])

MODIFICATION:
- .add(), .addAll(), .insert(), .insertAll()
- .remove(), .removeAt(), .removeLast(), .removeRange(), .removeWhere()
- .clear(), .setRange(), .replaceRange()

SEARCHING:
- .contains(), .indexOf(), .lastIndexOf()
- .any(), .every(), .firstWhere(), .lastWhere()

SORTING:
- .sort([comparator]), .reversed, .shuffle()

FUNCTIONAL:
- .map(), .where(), .reduce(), .fold()
- .take(), .skip(), .expand()

UTILITY:
- .toList(), .toSet(), List.from(), List.unmodifiable()
- const List, identical(), spread operator [...]
*/