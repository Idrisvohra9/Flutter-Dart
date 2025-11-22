// 05_functions_oop.dart
// Functions and Object-Oriented Programming for Python developers

void main() {
  print('=== FUNCTIONS & OOP ===\n');
  
  // ========================================
  // FUNCTION BASICS
  // ========================================
  
  print('🔧 FUNCTION BASICS:');
  
  // Simple function calls
  greetUser('Alice');
  int sum = addNumbers(5, 3);
  print('Sum: $sum');
  
  // Arrow functions (like Python lambdas but more powerful)
  var square = (int x) => x * x;
  var isEven = (int x) => x % 2 == 0;
  
  print('Square of 5: ${square(5)}');
  print('Is 4 even? ${isEven(4)}');
  
  // Functions as variables (like Python)
  Function multiplier = (int a, int b) => a * b;
  print('Multiplier result: ${multiplier(6, 7)}');
  
  // Named parameters (like Python's keyword arguments)
  createUser(name: 'Bob', age: 25, email: 'bob@example.com');
  createUser(name: 'Charlie', email: 'charlie@example.com'); // age is optional
  
  // Optional positional parameters
  int result1 = calculateArea(5);      // Square: 5x5
  int result2 = calculateArea(5, 3);   // Rectangle: 5x3
  print('Square area: $result1, Rectangle area: $result2\n');
  
  // ========================================
  // CLASS BASICS
  // ========================================
  
  print('👤 CLASSES:');
  
  // Creating objects
  Person alice = Person('Alice', 30);
  Person bob = Person.withEmail('Bob', 25, 'bob@example.com');
  
  alice.introduce();
  bob.introduce();
  bob.celebrateBirthday();
  bob.introduce();
  
  print('Alice is adult: ${alice.isAdult}');
  print('Bob details: ${bob.getDetails()}\n');
  
  // ========================================
  // INHERITANCE
  // ========================================
  
  print('🏗️ INHERITANCE:');
  
  Student student = Student('Charlie', 20, 'CS123');
  Teacher teacher = Teacher('Dr. Smith', 45, 'Computer Science');
  
  student.introduce();           // Overridden method
  student.study('Mathematics');
  
  teacher.introduce();           // Overridden method
  teacher.teach('Programming');
  
  print('Student is adult: ${student.isAdult}'); // Inherited property
  print('');
  
  // ========================================
  // ABSTRACT CLASSES & INTERFACES
  // ========================================
  
  print('🎭 ABSTRACT CLASSES:');
  
  Dog dog = Dog('Buddy');
  Cat cat = Cat('Whiskers');
  
  List<Animal> animals = [dog, cat];
  
  for (Animal animal in animals) {
    animal.makeSound();        // Polymorphism
    animal.sleep();           // Shared method
  }
  print('');
  
  // ========================================
  // MIXINS (like Python multiple inheritance)
  // ========================================
  
  print('🔀 MIXINS:');
  
  FlyingCar flyingCar = FlyingCar();
  flyingCar.drive();
  flyingCar.fly();
  
  Airplane airplane = Airplane();
  airplane.fly();
  print('');
  
  // ========================================
  // HIGHER-ORDER FUNCTIONS
  // ========================================
  
  print('🎯 HIGHER-ORDER FUNCTIONS:');
  
  List<int> numbers = [1, 2, 3, 4, 5];
  
  // Functions that take other functions as parameters
  List<int> doubled = applyToList(numbers, (x) => x * 2);
  List<int> filtered = filterList(numbers, (x) => x > 3);
  
  print('Original: $numbers');
  print('Doubled: $doubled');
  print('Filtered (>3): $filtered');
  
  // Function returning a function (like Python closures)
  Function multiplierMaker = createMultiplier(3);
  print('Multiplier by 3 of 7: ${multiplierMaker(7)}');
  print('');
  
  // ========================================
  // ASYNC/AWAIT (like Python asyncio)
  // ========================================
  
  print('⏱️ ASYNC OPERATIONS:');
  
  // Note: In real Dart, you'd use 'await' in an async main()
  // For demonstration purposes, we'll show the structure
  simulateAsyncOperation();
  print('');
}

// ========================================
// FUNCTION DEFINITIONS
// ========================================

// Basic function (like Python def)
void greetUser(String name) {
  print('Hello, $name!');
}

// Function with return type
int addNumbers(int a, int b) {
  return a + b;
}

// Named parameters with defaults (like Python kwargs)
void createUser({
  required String name,     // Required named parameter
  int? age,                // Optional named parameter
  String email = 'noemail@example.com'  // Default value
}) {
  print('User: $name, Age: ${age ?? 'unknown'}, Email: $email');
}

// Optional positional parameters
int calculateArea(int width, [int? height]) {
  return width * (height ?? width); // If height not provided, assume square
}

// ========================================
// CLASSES
// ========================================

// Basic class (like Python class)
class Person {
  String name;
  int age;
  String? email;
  
  // Constructor (like Python __init__)
  Person(this.name, this.age, [this.email]);
  
  // Named constructor (unique to Dart)
  Person.withEmail(this.name, this.age, this.email);
  
  // Method
  void introduce() {
    print('Hi, I\'m $name and I\'m $age years old.');
  }
  
  void celebrateBirthday() {
    age++;
    print('🎉 Happy birthday! Now I\'m $age years old.');
  }
  
  // Getter (like Python @property)
  bool get isAdult => age >= 18;
  
  // Method with return value
  String getDetails() {
    return 'Name: $name, Age: $age, Email: ${email ?? 'Not provided'}';
  }
}

// ========================================
// INHERITANCE
// ========================================

// Inheritance (like Python class Child(Parent))
class Student extends Person {
  String studentId;
  
  Student(String name, int age, this.studentId) : super(name, age);
  
  // Override method (like Python method overriding)
  @override
  void introduce() {
    print('Hi, I\'m $name, a student with ID $studentId.');
  }
  
  void study(String subject) {
    print('$name is studying $subject.');
  }
}

class Teacher extends Person {
  String subject;
  
  Teacher(String name, int age, this.subject) : super(name, age);
  
  @override
  void introduce() {
    print('Hello, I\'m $name, and I teach $subject.');
  }
  
  void teach(String topic) {
    print('$name is teaching $topic.');
  }
}

// ========================================
// ABSTRACT CLASSES (like Python ABC)
// ========================================

abstract class Animal {
  String name;
  
  Animal(this.name);
  
  // Abstract method (must be implemented by subclasses)
  void makeSound();
  
  // Concrete method (can be inherited)
  void sleep() {
    print('$name is sleeping...');
  }
}

class Dog extends Animal {
  Dog(String name) : super(name);
  
  @override
  void makeSound() {
    print('$name says: Woof!');
  }
}

class Cat extends Animal {
  Cat(String name) : super(name);
  
  @override
  void makeSound() {
    print('$name says: Meow!');
  }
}

// ========================================
// MIXINS (like Python multiple inheritance)
// ========================================

mixin Flyable {
  void fly() {
    print('Flying through the sky!');
  }
}

mixin Drivable {
  void drive() {
    print('Driving on the road!');
  }
}

// Using mixins
class FlyingCar with Drivable, Flyable {
  // This class has both fly() and drive() methods
}

class Airplane with Flyable {
  // This class has only fly() method
}

// ========================================
// HIGHER-ORDER FUNCTIONS
// ========================================

List<T> applyToList<T>(List<T> list, T Function(T) transform) {
  return list.map(transform).toList();
}

List<T> filterList<T>(List<T> list, bool Function(T) predicate) {
  return list.where(predicate).toList();
}

Function createMultiplier(int factor) {
  return (int value) => value * factor;
}

// ========================================
// ASYNC FUNCTIONS (like Python async/await)
// ========================================

Future<String> fetchUserData(String userId) async {
  // Simulate network delay
  await Future.delayed(Duration(seconds: 1));
  return 'User data for $userId';
}

Future<void> simulateAsyncOperation() async {
  print('Starting async operation...');
  
  try {
    String result = await fetchUserData('123');
    print('Result: $result');
  } catch (e) {
    print('Error: $e');
  }
  
  print('Async operation completed.');
}

/*
OOP COMPARISON (Python → Dart):

Python Feature           | Dart Equivalent              | Notes
------------------------|-------------------------------|------------------
class ClassName:        | class ClassName {             | Braces instead of colons
def __init__(self):     | ClassName(parameters)         | Constructor syntax
self.attribute          | this.attribute                | 'this' instead of 'self'
@property               | get propertyName =>           | Getter syntax
def method(self):       | void method() {               | Method definition
super().__init__()      | super(parameters)             | Super constructor call
class Child(Parent):    | class Child extends Parent    | Inheritance syntax
@abstractmethod         | Abstract class + override     | Abstract methods
isinstance(obj, Type)   | obj is Type                   | Type checking
*args, **kwargs         | Named/optional parameters     | Parameter handling

ASYNC COMPARISON:
async def func():       | Future<T> func() async        | Async function
await expression        | await expression              | Await syntax
asyncio.run()          | main() with async             | Running async code
*/