// 02_data_types.dart
// Comprehensive guide to Dart data types for Python developers

void main() {
  print('=== DART DATA TYPES ===\n');
  
  // ========================================
  // NUMBERS
  // ========================================
  
  print('📊 NUMBERS:');
  
  // Integers (like Python int, but with size limits)
  int smallInt = 42;
  int bigInt = 9223372036854775807; // Max 64-bit signed integer
  
  // Doubles (like Python float)
  double pi = 3.14159;
  double scientificNotation = 1.5e3; // 1500.0
  
  // num type can be either int or double (like Python's dynamic typing)
  num flexibleNumber = 10;    // Can be assigned int
  flexibleNumber = 10.5;      // Or double
  
  print('Integer: $smallInt');
  print('Big integer: $bigInt');
  print('Double: $pi');
  print('Scientific: $scientificNotation');
  print('Flexible number: $flexibleNumber\n');
  
  // ========================================
  // STRINGS
  // ========================================
  
  print('📝 STRINGS:');
  
  // Single or double quotes (like Python)
  String singleQuoted = 'Hello World';
  String doubleQuoted = "Hello World";
  print('Both strings are equal: ${singleQuoted == doubleQuoted}');
  
  // Multi-line strings (like Python's triple quotes)
  String multiLine = '''
  This is a
  multi-line
  string in Dart
  ''';
  
  String rawString = r'Raw string: \n will not be escaped';
  
  // String operations
  String firstName = 'John';
  String lastName = 'Doe';
  String fullName = firstName + ' ' + lastName; // Concatenation
  String interpolated = '$firstName $lastName';   // Interpolation
  
  print('Single quoted: $singleQuoted');
  print('Multi-line: ${multiLine.trim()}');
  print('Raw string: $rawString');
  print('Concatenated: $fullName');
  print('Interpolated: $interpolated');
  print('Length: ${fullName.length}');
  print('Uppercase: ${fullName.toUpperCase()}');
  print('Contains "John": ${fullName.contains("John")}\n');
  
  // ========================================
  // BOOLEANS
  // ========================================
  
  print('🔲 BOOLEANS:');
  
  bool isTrue = true;
  bool isFalse = false;
  
  // Boolean operations (similar to Python)
  bool andResult = isTrue && isFalse;  // Python: and
  bool orResult = isTrue || isFalse;   // Python: or
  bool notResult = !isTrue;            // Python: not
  
  print('True: $isTrue');
  print('False: $isFalse');
  print('AND: $andResult');
  print('OR: $orResult');
  print('NOT: $notResult\n');
  
  // ========================================
  // LISTS (like Python lists)
  // ========================================
  
  print('📋 LISTS:');
  
  // List declaration
  List<int> numbers = [1, 2, 3, 4, 5];           // Typed list
  var fruits = ['apple', 'banana', 'orange'];     // Type inferred
  List<dynamic> mixed = [1, 'hello', true, 3.14]; // Mixed types
  
  // List operations
  numbers.add(6);                    // Like Python's append()
  numbers.addAll([7, 8, 9]);        // Like Python's extend()
  numbers.insert(0, 0);             // Insert at index
  // numbers.forEach(print);
  print('Numbers: $numbers');
  print('Fruits: $fruits');
  print('Mixed: $mixed');
  print('First fruit: ${fruits.first}');
  print('Last fruit: ${fruits.last}');
  print('Length: ${fruits.length}');
  print('Contains banana: ${fruits.contains("banana")}');
  print('Index of apple: ${fruits.indexOf("apple")}\n');
  
  // ========================================
  // SETS (like Python sets)
  // ========================================
  
  print('🔢 SETS:');
  
  Set<String> uniqueFruits = {'apple', 'banana'}; // Will demonstrate adding duplicates
  uniqueFruits.add('apple'); // Adding duplicate - won't change the set
  var numbers2 = <int>{1, 2, 3, 4, 5};
  
  uniqueFruits.add('orange');
  
  print('Unique fruits: $uniqueFruits');
  print('Numbers set: $numbers2');
  print('Contains apple: ${uniqueFruits.contains("apple")}\n');
  
  // ========================================
  // MAPS (like Python dictionaries)
  // ========================================
  
  print('🗺️ MAPS:');
  
  // Map declaration
  Map<String, int> ages = {
    'Alice': 25,
    'Bob': 30,
    'Charlie': 35
  };
  Map<String, int> otherAges = {
    'Aryan': 22,
    'Idris': 21
  };
  
  var capitals = {
    'France': 'Paris',
    'Japan': 'Tokyo',
    'Brazil': 'Brasília'
  };
  
  // Map operations
  ages['David'] = 28;                    // Add new entry
  ages.putIfAbsent('Eve', () => 22);     // Add if key doesn't exist

  ages.addEntries(otherAges.entries);
  print('Ages: $ages');
  print('Ages having 25: ${ages.containsValue(25)}');
  print('Capitals: $capitals');
  print('Alice age: ${ages["Alice"]}');
  print('Keys: ${ages.keys}');
  print('Values: ${ages.values}');
  print('Contains Alice: ${ages.containsKey("Alice")}\n');
  
  // ========================================
  // RUNES (Unicode characters)
  // ========================================
  
  print('🔤 RUNES (Unicode):');
  
  var heart = '\u2665';      // Unicode heart
  var smiley = '\u{1f600}';  // Unicode smiley emoji
  Runes input = Runes('\u2665 \u{1f605}');
  
  print('Heart: $heart');
  print('Smiley: $smiley');
  print('Runes: ${String.fromCharCodes(input)}\n');
  
  // ========================================
  // SYMBOLS (unique to Dart)
  // ========================================
  
  print('🔶 SYMBOLS:');
  
  Symbol sym1 = #hello;
  Symbol sym2 = Symbol('hello');
  
  print('Symbol 1: $sym1');
  print('Symbol 2: $sym2');
  print('Are equal: ${sym1 == sym2}\n');
  
  // ========================================
  // TYPE CHECKING
  // ========================================
  
  print('🔍 TYPE CHECKING:');
  
  dynamic value = 42; // Using dynamic to demonstrate type checking
  
  print('Value: $value');
  print('Is int: ${value is int}');        // Like Python's isinstance()
  print('Is String: ${value is String}');
  print('Runtime type: ${value.runtimeType}');
  
  // Safe casting
  // var stringValue = '123';
  // var number = stringValue as int; // This would throw an error
  
  // Better approach with type checking on dynamic values
  dynamic unknownValue = '123';
  if (unknownValue is String) {
    print('unknownValue is indeed a String: $unknownValue');
  }
}

/*
COMPARISON WITH PYTHON:

Python Type          | Dart Equivalent     | Notes
---------------------|--------------------|-----------------------
int                  | int                | Fixed size in Dart (64-bit)
float                | double             | 64-bit floating point
str                  | String             | Immutable sequences of UTF-16
bool                 | bool               | true/false (lowercase)
list                 | List<T>            | Generics for type safety
dict                 | Map<K, V>          | Key-value pairs with types
set                  | Set<T>             | Unique elements with types
tuple                | Record (Dart 3.0+) | Immutable collections
None                 | null               | With null safety
type()               | runtimeType        | Get object type
isinstance()         | is                 | Type checking
*/