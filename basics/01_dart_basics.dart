// 01_dart_basics.dart
// Introduction to Dart for Python Developers
// This file covers basic syntax, variables, and fundamental differences

void main() {
  print('Welcome to Dart! 🎯');
  print('This is like Python\'s print() function');
  
  // ========================================
  // VARIABLES & CONSTANTS
  // ========================================
  
  // In Python: name = "Alice"
  // In Dart: You can specify types or use 'var' for type inference
  String name = "Alice";          // Explicit type
  var age = 25;                   // Type inferred as int
  var height = 5.8;               // Type inferred as double
  
  // Constants (like Python's variables you don't reassign)
  const String language = "Dart"; // Compile-time constant
  final String framework = "Flutter"; // Runtime constant
  
  print('Name: $name, Age: $age, Height: $height');
  print('Language: $language, Framework: $framework');
  
  // ========================================
  // STRING INTERPOLATION
  // ========================================
  
  // Python: f"Hello {name}, you are {age} years old"
  // Dart: Use $ for simple variables, ${} for expressions
  print('Hello $name, you are $age years old');
  print('Next year you\'ll be ${age + 1}');
  
  // ========================================
  // NULL SAFETY (Major difference from Python)
  // ========================================
  
  // Dart has sound null safety - variables can't be null by default
  String nonNullableString = "This cannot be null";
  String? nullableString = null; // ? makes it nullable
  
  // Safe navigation (like Python's walrus operator but different)
  print('Nullable string length: ${nullableString?.length ?? 0}');
  
  // ========================================
  // FUNCTIONS
  // ========================================
  
  // Simple function (like Python def)
  greetUser("Bob", 30);
  
  // Function with return type
  int result = addNumbers(10, 20);
  print('Addition result: $result');
  
  // Arrow function (like Python lambda but more powerful)
  var multiply = (int a, int b) => a * b;
  print('Multiplication: ${multiply(5, 6)}');
  
  // ========================================
  // CONTROL FLOW
  // ========================================
  
  // If-else (similar to Python but with braces)
  if (age >= 18) {
    print('Adult');
  } else if (age >= 13) {
    print('Teenager');
  } else {
    print('Child');
  }
  
  // Switch statement (more powerful than Python's match)
  String dayType = getDayType(3);
  print('Day 3 is: $dayType');
  
  // ========================================
  // LOOPS
  // ========================================
  
  // For loop (similar to Python's range)
  print('\nFor loop:');
  for (int i = 0; i < 5; i++) {
    print('Count: $i');
  }
  
  // For-in loop (like Python's for item in list)
  List<String> fruits = ['apple', 'banana', 'orange'];
  print('\nFor-in loop:');
  for (String fruit in fruits) {
    print('Fruit: $fruit');
  }
  
  // While loop (same as Python)
  print('\nWhile loop:');
  int counter = 0;
  while (counter < 3) {
    print('Counter: $counter');
    counter++;
  }
}

// Function definition (like Python's def)
void greetUser(String name, int age) {
  print('Hello $name! You are $age years old.');
}

// Function with return type
int addNumbers(int a, int b) {
  return a + b;
}

// Switch expression (Dart 3.0+)
String getDayType(int day) {
  return switch (day) {
    1 || 7 => 'Weekend',
    2 || 3 || 4 || 5 || 6 => 'Weekday',
    _ => 'Invalid day'
  };
}

/*
KEY DIFFERENCES FROM PYTHON:
1. Semicolons are required at the end of statements
2. Braces {} are required for code blocks (no indentation-based blocks)
3. Strong typing with null safety
4. main() function is the entry point (like if __name__ == "__main__")
5. String interpolation uses $ instead of f-strings
6. Variables must be declared with type or var/const/final
*/