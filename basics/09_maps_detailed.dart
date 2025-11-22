// 09_maps_detailed.dart
// Complete guide to Dart Maps - syntax and built-in functions

void main() {
  print('=== DART MAPS COMPREHENSIVE GUIDE ===\n');
  
  // ========================================
  // MAP CREATION & INITIALIZATION
  // ========================================
  
  print('🗺️ MAP CREATION:');
  
  // Different ways to create maps
  Map<String, int> emptyMap = {};
  Map<String, int> emptyMapConstructor = Map<String, int>();
  var agesInferred = {'Alice': 25, 'Bob': 30, 'Charlie': 35};
  Map<String, String> capitals = {
    'France': 'Paris',
    'Japan': 'Tokyo',
    'Brazil': 'Brasília',
    'Germany': 'Berlin'
  };
  
  // Map with mixed types (not recommended in production)
  Map<String, dynamic> mixedMap = {
    'name': 'Alice',
    'age': 25,
    'isStudent': true,
    'grades': [95, 87, 92]
  };
  
  // Map from other iterables
  Map<String, int> fromLists = Map.fromIterables(
    ['a', 'b', 'c'], 
    [1, 2, 3]
  );
  
  // Map with default constructor
  Map<String, List<String>> groupedData = Map<String, List<String>>();
  
  print('Empty map: $emptyMap');
  print('Empty map constructor: $emptyMapConstructor');
  print('Ages: $agesInferred');
  print('Capitals: $capitals');
  print('Mixed map: $mixedMap');
  print('From iterables: $fromLists');
  print('Grouped data: $groupedData');
  print('');
  
  // ========================================
  // MAP PROPERTIES
  // ========================================
  
  print('📊 MAP PROPERTIES:');
  
  Map<String, String> countries = {
    'US': 'United States',
    'UK': 'United Kingdom',
    'CA': 'Canada',
    'AU': 'Australia'
  };
  
  print('Countries: $countries');
  print('Length: ${countries.length}');
  print('Is empty: ${countries.isEmpty}');
  print('Is not empty: ${countries.isNotEmpty}');
  print('Keys: ${countries.keys}');
  print('Values: ${countries.values}');
  print('Entries: ${countries.entries}');
  print('Runtime type: ${countries.runtimeType}');
  print('');
  
  // ========================================
  // ACCESSING VALUES
  // ========================================
  
  print('🔍 ACCESSING VALUES:');
  
  Map<String, double> prices = {
    'apple': 1.50,
    'banana': 0.75,
    'orange': 2.00,
    'grapes': 3.25
  };
  
  print('Prices: $prices');
  
  // Access by key
  double? applePrice = prices['apple'];
  double? pearPrice = prices['pear']; // Returns null if key doesn't exist
  
  print('Apple price: \$${applePrice}');
  print('Pear price: \$${pearPrice}');
  
  // Safe access with null coalescing
  double orangePrice = prices['orange'] ?? 0.0;
  double unknownPrice = prices['unknown'] ?? 0.0;
  
  print('Orange price (safe): \$${orangePrice}');
  print('Unknown price (safe): \$${unknownPrice}');
  
  // Check if key exists
  bool hasApple = prices.containsKey('apple');
  bool hasPear = prices.containsKey('pear');
  
  print('Has apple: $hasApple');
  print('Has pear: $hasPear');
  
  // Check if value exists
  bool hasExpensiveItem = prices.containsValue(3.25);
  bool hasCheapItem = prices.containsValue(0.50);
  
  print('Has \$3.25 item: $hasExpensiveItem');
  print('Has \$0.50 item: $hasCheapItem');
  print('');
  
  // ========================================
  // ADDING & UPDATING VALUES
  // ========================================
  
  print('➕ ADDING & UPDATING:');
  
  Map<String, String> languages = {
    'en': 'English',
    'fr': 'French',
    'es': 'Spanish'
  };
  
  print('Initial languages: $languages');
  
  // Add new key-value pair
  languages['de'] = 'German';
  print('After adding German: $languages');
  
  // Update existing value
  languages['fr'] = 'Français';
  print('After updating French: $languages');
  
  // Add if absent
  languages.putIfAbsent('it', () => 'Italian');
  languages.putIfAbsent('en', () => 'English (UK)'); // Won't overwrite
  print('After putIfAbsent: $languages');
  
  // Add all from another map
  Map<String, String> moreLanguages = {
    'pt': 'Portuguese',
    'ru': 'Russian'
  };
  languages.addAll(moreLanguages);
  print('After addAll: $languages');
  
  // Update with function
  languages.update('en', (value) => value.toUpperCase());
  languages.update('zh', (value) => value, ifAbsent: () => 'Chinese');
  print('After update: $languages');
  print('');
  
  // ========================================
  // REMOVING VALUES
  // ========================================
  
  print('➖ REMOVING VALUES:');
  
  Map<String, int> scores = {
    'Alice': 95,
    'Bob': 87,
    'Charlie': 92,
    'Diana': 98,
    'Eve': 89
  };
  
  print('Initial scores: $scores');
  
  // Remove by key
  int? removedScore = scores.remove('Bob');
  print('Removed Bob (score: $removedScore): $scores');
  
  // Remove where condition is true
  scores.removeWhere((name, score) => score < 90);
  print('After removing scores < 90: $scores');
  
  // Clear all entries
  Map<String, int> tempScores = Map.from(scores);
  tempScores.clear();
  print('After clear: $tempScores');
  print('');
  
  // ========================================
  // ITERATING OVER MAPS
  // ========================================
  
  print('🔄 ITERATION:');
  
  Map<String, String> colors = {
    'red': '#FF0000',
    'green': '#00FF00',
    'blue': '#0000FF',
    'yellow': '#FFFF00'
  };
  
  print('Colors map: $colors');
  
  // Iterate over keys
  print('Keys:');
  for (String key in colors.keys) {
    print('  $key');
  }
  
  // Iterate over values
  print('Values:');
  for (String value in colors.values) {
    print('  $value');
  }
  
  // Iterate over entries
  print('Key-Value pairs:');
  for (MapEntry<String, String> entry in colors.entries) {
    print('  ${entry.key}: ${entry.value}');
  }
  
  // Using forEach
  print('Using forEach:');
  colors.forEach((key, value) {
    print('  $key -> $value');
  });
  print('');
  
  // ========================================
  // FUNCTIONAL OPERATIONS
  // ========================================
  
  print('🎯 FUNCTIONAL OPERATIONS:');
  
  Map<String, int> studentGrades = {
    'Alice': 95,
    'Bob': 78,
    'Charlie': 88,
    'Diana': 92,
    'Eve': 85
  };
  
  print('Student grades: $studentGrades');
  
  // Map transformation
  Map<String, String> gradeLetters = studentGrades.map(
    (name, score) => MapEntry(name, _getGradeLetter(score))
  );
  print('Grade letters: $gradeLetters');
  
  // Map to different type
  Map<String, bool> passing = studentGrades.map(
    (name, score) => MapEntry(name, score >= 80)
  );
  print('Passing students: $passing');
  
  // Filter entries
  Map<String, int> highGrades = Map.fromEntries(
    studentGrades.entries.where((entry) => entry.value >= 90)
  );
  print('High grades (>=90): $highGrades');
  
  // Get all values matching condition
  List<String> passingStudents = studentGrades.entries
      .where((entry) => entry.value >= 80)
      .map((entry) => entry.key)
      .toList();
  print('Passing student names: $passingStudents');
  print('');
  
  // ========================================
  // ADVANCED OPERATIONS
  // ========================================
  
  print('🎯 ADVANCED OPERATIONS:');
  
  // Merge maps with conflict resolution
  Map<String, int> map1 = {'a': 1, 'b': 2, 'c': 3};
  Map<String, int> map2 = {'b': 20, 'c': 30, 'd': 4};
  
  print('Map1: $map1');
  print('Map2: $map2');
  
  // Simple merge (map2 overwrites map1)
  Map<String, int> merged = {...map1, ...map2};
  print('Merged (map2 overwrites): $merged');
  
  // Custom merge function
  Map<String, int> customMerged = Map.from(map1);
  map2.forEach((key, value) {
    customMerged[key] = (customMerged[key] ?? 0) + value;
  });
  print('Custom merged (sum values): $customMerged');
  
  // Invert map (swap keys and values)
  Map<String, int> original = {'one': 1, 'two': 2, 'three': 3};
  Map<int, String> inverted = original.map((k, v) => MapEntry(v, k));
  print('Original: $original');
  print('Inverted: $inverted');
  
  // Group by value
  Map<String, int> items = {
    'apple': 1,
    'banana': 2,
    'orange': 1,
    'grape': 2,
    'kiwi': 3
  };
  
  Map<int, List<String>> groupedByValue = {};
  items.forEach((key, value) {
    groupedByValue.putIfAbsent(value, () => []).add(key);
  });
  print('Items: $items');
  print('Grouped by value: $groupedByValue');
  print('');
  
  // ========================================
  // MAP COMPARISON & EQUALITY
  // ========================================
  
  print('⚖️ MAP COMPARISON:');
  
  Map<String, int> mapA = {'x': 1, 'y': 2, 'z': 3};
  Map<String, int> mapB = {'x': 1, 'y': 2, 'z': 3};
  Map<String, int> mapC = {'z': 3, 'y': 2, 'x': 1}; // Same content, different order
  
  print('MapA: $mapA');
  print('MapB: $mapB');
  print('MapC: $mapC');
  
  // Content equality (order doesn't matter in maps)
  print('mapA == mapB: ${mapA == mapB}');
  print('mapA == mapC: ${mapA == mapC}');
  
  // Reference equality
  print('identical(mapA, mapB): ${identical(mapA, mapB)}');
  
  // Custom deep equality check
  bool mapsEqual<K, V>(Map<K, V> a, Map<K, V> b) {
    if (a.length != b.length) return false;
    for (K key in a.keys) {
      if (!b.containsKey(key) || a[key] != b[key]) return false;
    }
    return true;
  }
  
  print('Custom equality check: ${mapsEqual(mapA, mapC)}');
  print('');
  
  // ========================================
  // SPECIALIZED MAP TYPES
  // ========================================
  
  print('🔧 SPECIALIZED MAPS:');
  
  // LinkedHashMap (maintains insertion order) - default in Dart
  Map<String, int> linkedMap = {'first': 1, 'second': 2, 'third': 3};
  print('LinkedHashMap: $linkedMap');
  
  // HashMap (no guaranteed order, faster for large maps)
  // Note: In current Dart, regular maps are LinkedHashMaps by default
  
  // SplayTreeMap (sorted by keys)
  var sortedMap = <String, int>{'c': 3, 'a': 1, 'b': 2};
  print('Regular map: $sortedMap'); // Maintains insertion order
  
  // Unmodifiable map
  Map<String, String> modifiableMap = {'key1': 'value1', 'key2': 'value2'};
  Map<String, String> unmodifiableMap = Map.unmodifiable(modifiableMap);
  print('Unmodifiable: $unmodifiableMap');
  // unmodifiableMap['key3'] = 'value3'; // This would throw an error
  
  // Const map
  const Map<String, int> constMap = {'one': 1, 'two': 2, 'three': 3};
  print('Const map: $constMap');
  print('');
  
  // ========================================
  // PERFORMANCE TIPS & BEST PRACTICES
  // ========================================
  
  print('⚡ PERFORMANCE & BEST PRACTICES:');
  
  print('✓ Use const for compile-time constant maps');
  print('✓ Use Map.fromIterables() for parallel key-value lists');
  print('✓ Prefer containsKey() over checking if map[key] != null');
  print('✓ Use putIfAbsent() instead of checking and adding separately');
  print('✓ Use removeWhere() for conditional bulk removal');
  print('✓ Use map() for transforming all entries');
  print('✓ Consider Map.unmodifiable() for read-only maps');
  
  // Example of efficient operations
  Map<String, List<int>> efficientGrouping = {};
  List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
  
  for (int num in numbers) {
    String category = num % 2 == 0 ? 'even' : 'odd';
    efficientGrouping.putIfAbsent(category, () => []).add(num);
  }
  
  print('Efficient grouping: $efficientGrouping');
  
  print('\n🎉 Map guide complete!');
}

// Helper function for grade letter conversion
String _getGradeLetter(int score) {
  if (score >= 95) return 'A+';
  if (score >= 90) return 'A';
  if (score >= 85) return 'B+';
  if (score >= 80) return 'B';
  if (score >= 75) return 'C+';
  if (score >= 70) return 'C';
  if (score >= 65) return 'D+';
  if (score >= 60) return 'D';
  return 'F';
}

/*
MAP METHOD SUMMARY:

CREATION:
- {}, Map<K,V>(), Map.fromIterables(), const Map

PROPERTIES:
- .length, .isEmpty, .isNotEmpty
- .keys, .values, .entries

ACCESS:
- map[key], .containsKey(), .containsValue()

MODIFICATION:
- map[key] = value, .putIfAbsent(), .addAll()
- .update(), .updateAll()
- .remove(), .removeWhere(), .clear()

ITERATION:
- for-in with .keys, .values, .entries
- .forEach()

FUNCTIONAL:
- .map(), Map.fromEntries() with .where()

UTILITY:
- Map.from(), Map.unmodifiable()
- Spread operator {...map}
- == operator for content equality
*/