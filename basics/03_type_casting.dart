// 03_type_casting.dart
// Type casting and conversion in Dart for Python developers

void main() {
  print('=== TYPE CASTING & CONVERSION ===\n');
  
  // ========================================
  // IMPLICIT TYPE CONVERSION (Automatic)
  // ========================================
  
  print('🔄 IMPLICIT CONVERSIONS:');
  
  // In Python: Automatic conversion happens freely
  // In Dart: Limited implicit conversions for safety
  
  int intValue = 42;
  double doubleValue = intValue.toDouble(); // Must be explicit in Dart
  
  // This won't work in Dart (unlike Python):
  // double result = intValue; // Error: can't assign int to double
  
  print('Integer: $intValue');
  print('To double: $doubleValue');
  
  // num type can hold both int and double
  num flexibleNum = 10;      // int assigned to num
  flexibleNum = 10.5;        // double assigned to num
  print('Flexible num: $flexibleNum\n');
  
  // ========================================
  // EXPLICIT TYPE CONVERSION
  // ========================================
  
  print('🎯 EXPLICIT CONVERSIONS:');
  
  // String to numbers
  String numberString = '123';
  String floatString = '45.67';
  
  int parsedInt = int.parse(numberString);           // Like Python's int()
  double parsedDouble = double.parse(floatString);   // Like Python's float()
  
  print('String "$numberString" to int: $parsedInt');
  print('String "$floatString" to double: $parsedDouble');
  
  // Numbers to string
  int number = 456;
  double pi = 3.14159;
  
  String numberToString = number.toString();         // Like Python's str()
  String piToString = pi.toString();
  String piFormatted = pi.toStringAsFixed(2);        // Like Python's f"{pi:.2f}"
  
  print('Int $number to string: "$numberToString"');
  print('Double $pi to string: "$piToString"');
  print('Formatted pi: "$piFormatted"');
  
  // Boolean conversions
  bool truthValue = true;
  String boolToString = truthValue.toString();
  print('Bool $truthValue to string: "$boolToString"\n');
  
  // ========================================
  // SAFE TYPE CASTING
  // ========================================
  
  print('🛡️ SAFE TYPE CASTING:');
  
  // Using 'as' for casting (can throw exception)
  dynamic dynamicValue = '123';
  
  try {
    String stringValue = dynamicValue as String;     // Safe - it is a string
    print('Casted to string: $stringValue');
    
    // This would throw an exception:
    // int intValue = dynamicValue as int;  // Error: String is not int
  } catch (e) {
    print('Casting error: $e');
  }
  
  // Using 'is' for type checking (like Python's isinstance)
  dynamic unknownValue = 42;
  
  if (unknownValue is int) {
    print('$unknownValue is an integer');
    int safeInt = unknownValue; // No casting needed inside the if block
    print('Safe int value: $safeInt');
  }
  
  if (unknownValue is! String) {  // 'is!' means "is not"
    print('$unknownValue is NOT a string');
  }
  
  // Null-aware casting
  String? nullableString = null;
  String defaultValue = nullableString ?? 'default';  // Like Python's or
  print('Null-aware assignment: $defaultValue\n');
  
  // ========================================
  // PARSING WITH ERROR HANDLING
  // ========================================
  
  print('⚠️ SAFE PARSING:');
  
  String validNumber = '789';
  String invalidNumber = 'abc';
  
  // Safe parsing with try-catch (like Python's try-except)
  int? safeParseInt(String value) {
    try {
      return int.parse(value);
    } catch (e) {
      print('Parse error for "$value": $e');
      return null;
    }
  }
  
  int? result1 = safeParseInt(validNumber);
  int? result2 = safeParseInt(invalidNumber);
  
  print('Safe parse "$validNumber": $result1');
  print('Safe parse "$invalidNumber": $result2');
  
  // Using tryParse (Dart's built-in safe parsing)
  int? parsed1 = int.tryParse(validNumber);      // Returns int or null
  int? parsed2 = int.tryParse(invalidNumber);    // Returns null on error
  double? parsed3 = double.tryParse('3.14');
  
  print('tryParse "$validNumber": $parsed1');
  print('tryParse "$invalidNumber": $parsed2');
  print('tryParse "3.14": $parsed3\n');
  
  // ========================================
  // COLLECTION CASTING
  // ========================================
  
  print('📦 COLLECTION CASTING:');
  
  // List casting
  List<dynamic> dynamicList = [1, 2, 3, 'hello'];
  List<int> intList = [1, 2, 3];
  
  // Casting entire list (can throw if types don't match)
  try {
    List<int> castedIntList = intList.cast<int>(); // Safe - all elements are int
    print('Casted int list: $castedIntList');
    
    // This would throw an error:
    // List<int> badCast = dynamicList.cast<int>(); // Error: 'hello' is not int
  } catch (e) {
    print('List casting error: $e');
  }
  
  // Filtering and casting (like Python list comprehension with type checking)
  List<int> numbersOnly = dynamicList
      .where((item) => item is int)    // Filter only integers
      .cast<int>()                     // Cast to List<int>
      .toList();
  
  print('Numbers only: $numbersOnly');
  
  // Map casting
  Map<String, dynamic> dynamicMap = {
    'name': 'Alice',
    'age': 25,
    'active': true
  };
  
  // Extract specific typed values
  String name = dynamicMap['name'] as String;
  int age = dynamicMap['age'] as int;
  bool active = dynamicMap['active'] as bool;
  
  print('Extracted - Name: $name, Age: $age, Active: $active\n');
  
  // ========================================
  // TYPE CONVERSION UTILITIES
  // ========================================
  
  print('🛠️ UTILITY FUNCTIONS:');
  
  // Custom conversion functions
  T? safeCast<T>(dynamic value) {
    return value is T ? value : null;
  }
  
  String? safeStringCast = safeCast<String>('hello');
  int? safeIntCast = safeCast<int>('not a number');
  
  print('Safe string cast: $safeStringCast');
  print('Safe int cast: $safeIntCast');
  
  // Conversion table helper
  void demonstrateConversion<T>(dynamic value, T Function(dynamic) converter) {
    try {
      T result = converter(value);
      print('✅ $value (${value.runtimeType}) → $result (${result.runtimeType})');
    } catch (e) {
      print('❌ $value (${value.runtimeType}) → Error: ${e.toString().split(': ').last}');
    }
  }
  
  print('\nConversion demonstrations:');
  demonstrateConversion('123', (v) => int.parse(v));
  demonstrateConversion('abc', (v) => int.parse(v));
  demonstrateConversion(123, (v) => v.toString());
  demonstrateConversion(3.14, (v) => v.toStringAsFixed(1));
}

/*
TYPE CONVERSION CHEAT SHEET (Python → Dart):

Python                  | Dart Equivalent              | Notes
------------------------|------------------------------|------------------
int(x)                  | int.parse(x) / int.tryParse(x) | tryParse returns null on error
float(x)                | double.parse(x) / double.tryParse(x) | tryParse returns null on error
str(x)                  | x.toString()                 | Works for most types
bool(x)                 | No direct equivalent         | Use explicit logic
isinstance(x, type)     | x is Type                    | Type checking
type(x)                 | x.runtimeType                | Get runtime type
x if x else default     | x ?? default                 | Null coalescing
len(x)                  | x.length                     | For collections/strings

ERROR HANDLING:
Python: try/except      | Dart: try/catch
Python: pass           | Dart: (empty block or return)
*/