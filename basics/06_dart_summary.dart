// 06_dart_summary.dart
// Complete summary of Dart for Python developers

void main() {
  print('=== DART COMPLETE SUMMARY ===\n');
  
  // ========================================
  // 1. BASIC SYNTAX & VARIABLES
  // ========================================
  
  print('1. 📝 BASIC SYNTAX:');
  
  // Variables (Python: x = value)
  String name = 'Alice';         // Explicit type
  var age = 30;                  // Type inference (int)
  const String language = 'Dart'; // Compile-time constant
  final DateTime now = DateTime.now(); // Runtime constant
  
  // String interpolation (Python: f"Hello {name}")
  print('Hello $name, you are $age years old');
  print('You are learning $language at ${now.year}');
  
  // Null safety (major difference from Python)
  String nonNull = 'Cannot be null';
  String? maybeNull = null;
  print('Non-null: $nonNull');
  print('Safe access: ${maybeNull?.length ?? 0}\n');
  
  // ========================================
  // 2. DATA TYPES
  // ========================================
  
  print('2. 🗃️ DATA TYPES:');
  
  // Numbers
  int integer = 42;
  double decimal = 3.14;
  num flexible = 10; // Can be int or double
  
  print('Numbers - Int: $integer, Double: $decimal, Flexible: $flexible');
  
  // Collections
  List<String> fruits = ['apple', 'banana', 'orange'];
  Set<int> uniqueNumbers = {1, 2, 3, 4, 5};
  Map<String, int> ages = {'Alice': 30, 'Bob': 25};
  
  print('List: $fruits');
  print('Set: $uniqueNumbers');
  print('Map: $ages');
  
  // Collection operations (Python-like)
  List<String> upperFruits = fruits.map((f) => f.toUpperCase()).toList();
  List<int> evenNumbers = uniqueNumbers.where((n) => n % 2 == 0).toList();
  
  print('Upper fruits: $upperFruits');
  print('Even numbers: $evenNumbers\n');
  
  // ========================================
  // 3. CONTROL FLOW
  // ========================================
  
  print('3. 🔄 CONTROL FLOW:');
  
  // If-else (similar to Python but with braces)
  if (age >= 18) {
    print('Adult');
  } else {
    print('Minor');
  }
  
  // Switch expression (modern Dart)
  String dayType = switch (DateTime.now().weekday) {
    6 || 7 => 'Weekend',
    _ => 'Weekday'
  };
  print('Today is: $dayType');
  
  // Loops
  for (String fruit in fruits) {
    print('- $fruit');
  }
  
  // While loop
  int count = 0;
  while (count < 3) {
    print('Count: $count');
    count++;
  }
  print('');
  
  // ========================================
  // 4. FUNCTIONS
  // ========================================
  
  print('4. 🔧 FUNCTIONS:');
  
  // Function calls
  String greeting = createGreeting('World');
  print(greeting);
  
  int sum = add(5, 3);
  print('5 + 3 = $sum');
  
  // Arrow function
  var multiply = (int a, int b) => a * b;
  print('4 * 6 = ${multiply(4, 6)}');
  
  // Named parameters
  printUserInfo(name: 'Charlie', age: 28, city: 'New York');
  
  print('');
  
  // ========================================
  // 5. CLASSES & OBJECTS
  // ========================================
  
  print('5. 👤 CLASSES & OBJECTS:');
  
  // Create objects
  var person = Person('Diana', 25);
  var student = Student('Eve', 20, 'S123');
  
  person.introduce();
  student.introduce();
  student.study();
  
  print('Diana is adult: ${person.isAdult}');
  print('');
  
  // ========================================
  // 6. TYPE CASTING & CONVERSION
  // ========================================
  
  print('6. 🔄 TYPE CASTING:');
  
  // String to number (Python: int(), float())
  String numberStr = '123';
  String floatStr = '45.67';
  
  int parsed = int.parse(numberStr);
  double parsedFloat = double.parse(floatStr);
  
  print('Parsed int: $parsed');
  print('Parsed double: $parsedFloat');
  
  // Safe parsing (unique to Dart)
  int? safeParsed = int.tryParse('abc'); // Returns null on error
  print('Safe parse result: $safeParsed');
  
  // Type checking (Python: isinstance())
  dynamic value = 'hello';
  if (value is String) {
    print('Value is a string: $value');
  }
  print('');
  
  // ========================================
  // 7. ERROR HANDLING
  // ========================================
  
  print('7. ⚠️ ERROR HANDLING:');
  
  try {
    int result = int.parse('not_a_number');
    print('Result: $result');
  } catch (e) {
    print('Caught error: ${e.toString().split(': ').last}');
  } finally {
    print('Cleanup code runs here');
  }
  print('');
  
  // ========================================
  // 8. ASYNC PROGRAMMING
  // ========================================
  
  print('8. ⏱️ ASYNC PROGRAMMING:');
  print('Simulating async operation...');
  
  // In a real async function, you'd use await
  Future.delayed(Duration(milliseconds: 100)).then((_) {
    print('Async operation completed!');
  });
  
  print('Code continues while async operation runs...');
  print('');
  
  // ========================================
  // 9. KEY DIFFERENCES FROM PYTHON
  // ========================================
  
  print('9. 🔍 KEY DIFFERENCES FROM PYTHON:');
  print('✓ Semicolons required at end of statements');
  print('✓ Braces {} for code blocks (not indentation)');
  print('✓ Strong typing with null safety');
  print('✓ Explicit type conversion required');
  print('✓ main() function is entry point');
  print('✓ const/final for immutable variables');
  print('✓ String interpolation uses \$ instead of f-strings');
  print('✓ Method chaining is common and powerful');
  print('');
  
  print('🎉 You\'re ready to start coding in Dart!');
}

// ========================================
// FUNCTION DEFINITIONS
// ========================================

String createGreeting(String name) {
  return 'Hello, $name!';
}

int add(int a, int b) {
  return a + b;
}

void printUserInfo({
  required String name,
  required int age,
  String city = 'Unknown'
}) {
  print('User: $name, Age: $age, City: $city');
}

// ========================================
// CLASSES
// ========================================

class Person {
  String name;
  int age;
  
  Person(this.name, this.age);
  
  void introduce() {
    print('Hi, I\'m $name and I\'m $age years old.');
  }
  
  bool get isAdult => age >= 18;
}

class Student extends Person {
  String studentId;
  
  Student(String name, int age, this.studentId) : super(name, age);
  
  @override
  void introduce() {
    print('Hi, I\'m $name, student ID: $studentId');
  }
  
  void study() {
    print('$name is studying hard!');
  }
}

/*
QUICK REFERENCE CHEAT SHEET:

SYNTAX:
Python                  | Dart
------------------------|-------------------------
def function():         | void function() {
if condition:          | if (condition) {
for item in list:      | for (item in list) {
x = 5                  | var x = 5; or int x = 5;
f"Hello {name}"        | 'Hello $name' or "Hello $name"

TYPES:
int, float, str, bool  | int, double, String, bool
list                   | List<T>
dict                   | Map<K, V>
set                    | Set<T>
None                   | null

OPERATIONS:
len(x)                 | x.length
x.append(item)         | x.add(item)
x in list              | list.contains(x)
isinstance(x, Type)    | x is Type
str(x)                 | x.toString()

Remember: Dart is statically typed, null-safe, and requires explicit syntax!
*/