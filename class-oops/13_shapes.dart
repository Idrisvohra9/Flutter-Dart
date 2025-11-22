import 'dart:io';
import 'dart:math';

// Abstract base class for all shapes
// Abstract classes cannot be instantiated directly
abstract class Shape {
  // Protected properties (using underscore for convention)
  String _name;
  String _color;

  // Constructor for the base Shape class
  Shape(this._name, this._color);

  // Getter methods to access private properties
  String get name => _name;
  String get color => _color;

  // Setter methods to modify properties
  set color(String newColor) => _color = newColor;

  // Abstract method - must be implemented by subclasses
  // This forces all shapes to have an area calculation
  double area();

  // Abstract method for perimeter calculation
  double perimeter();

  // Concrete method that can be used by all shapes
  // This method is inherited by all subclasses
  void displayInfo() {
    print('Shape: $_name');
    print('Color: $_color');
    print('Area: ${area().toStringAsFixed(2)} square units');
    print('Perimeter: ${perimeter().toStringAsFixed(2)} units');
  }

  // Virtual method that can be overridden by subclasses
  String getDescription() {
    return 'A $_color $_name with area ${area().toStringAsFixed(2)}';
  }

  // Method to compare shapes by area
  int compareByArea(Shape other) {
    double thisArea = this.area();
    double otherArea = other.area();

    if (thisArea < otherArea) return -1;
    if (thisArea > otherArea) return 1;
    return 0;
  }
}

// Circle class that extends the Shape base class
class Circle extends Shape {
  // Private property specific to Circle
  double _radius;

  // Constructor for Circle
  // Calls the parent constructor using 'super'
  Circle(String color, this._radius) : super('Circle', color) {
    // Validate radius in constructor
    if (_radius <= 0) {
      throw ArgumentError('Radius must be positive');
    }
  }

  // Getter and setter for radius
  double get radius => _radius;

  set radius(double newRadius) {
    if (newRadius <= 0) {
      throw ArgumentError('Radius must be positive');
    }
    _radius = newRadius;
  }

  // Implementation of abstract area method
  @override
  double area() {
    // Area of circle = π * r²
    return pi * _radius * _radius;
  }

  // Implementation of abstract perimeter method
  @override
  double perimeter() {
    // Circumference of circle = 2 * π * r
    return 2 * pi * _radius;
  }

  // Override the getDescription method for Circle-specific info
  @override
  String getDescription() {
    return 'A $color circle with radius ${_radius.toStringAsFixed(2)} and area ${area().toStringAsFixed(2)}';
  }

  // Circle-specific method
  double getDiameter() {
    return 2 * _radius;
  }
  
  // Method to check if a point is inside the circle
  // Assumes circle is centered at origin (0,0)
  bool containsPoint(double x, double y) {
    double distanceFromCenter = sqrt(x * x + y * y);
    return distanceFromCenter <= _radius;
  }

  // Method to scale the circle
  void scale(double factor) {
    if (factor <= 0) {
      throw ArgumentError('Scale factor must be positive');
    }
    _radius *= factor;
  }
}

// Rectangle class that extends the Shape base class
class Rectangle extends Shape {
  // Private properties specific to Rectangle
  double _width;
  double _height;

  // Constructor for Rectangle
  Rectangle(String color, this._width, this._height)
    : super('Rectangle', color) {
    // Validate dimensions in constructor
    if (_width <= 0 || _height <= 0) {
      throw ArgumentError('Width and height must be positive');
    }
  }

  // Getters for width and height
  double get width => _width;
  double get height => _height;

  // Setters with validation
  set width(double newWidth) {
    if (newWidth <= 0) {
      throw ArgumentError('Width must be positive');
    }
    _width = newWidth;
  }

  set height(double newHeight) {
    if (newHeight <= 0) {
      throw ArgumentError('Height must be positive');
    }
    _height = newHeight;
  }

  // Implementation of abstract area method
  @override
  double area() {
    // Area of rectangle = width * height
    return _width * _height;
  }

  // Implementation of abstract perimeter method
  @override
  double perimeter() {
    // Perimeter of rectangle = 2 * (width + height)
    return 2 * (_width + _height);
  }

  // Override the getDescription method for Rectangle-specific info
  @override
  String getDescription() {
    return 'A $color rectangle with dimensions ${_width.toStringAsFixed(2)} x ${_height.toStringAsFixed(2)} and area ${area().toStringAsFixed(2)}';
  }

  // Rectangle-specific methods
  double getDiagonal() {
    // Diagonal using Pythagorean theorem
    return sqrt(_width * _width + _height * _height);
  }

  bool isSquare() {
    // Check if width equals height (with small tolerance for floating point)
    return (_width - _height).abs() < 0.0001;
  }

  // Method to check if a point is inside the rectangle
  // Assumes rectangle is positioned with bottom-left corner at origin
  bool containsPoint(double x, double y) {
    return x >= 0 && x <= _width && y >= 0 && y <= _height;
  }

  // Method to scale the rectangle
  void scale(double factor) {
    if (factor <= 0) {
      throw ArgumentError('Scale factor must be positive');
    }
    _width *= factor;
    _height *= factor;
  }
}

// Square class that extends Rectangle (inheritance chain)
class Square extends Rectangle {
  // Constructor for Square - only needs one dimension
  Square(String color, double side) : super(color, side, side);

  // Getter for side length
  double get side => width; // Since width == height in a square

  // Setter for side - updates both width and height
  set side(double newSide) {
    if (newSide <= 0) {
      throw ArgumentError('Side length must be positive');
    }
    _width = newSide;
    _height = newSide;
  }

  // Override getDescription for Square
  @override
  String getDescription() {
    return 'A $color square with side length ${side.toStringAsFixed(2)} and area ${area().toStringAsFixed(2)}';
  }

  // Update the name to reflect it's a square
  @override
  String get name => 'Square';
}

// Triangle class extending Shape
class Triangle extends Shape {
  double _base;
  double _height;
  double _side1;
  double _side2;
  double _side3;

  // Constructor for triangle with base, height, and three sides
  Triangle(
    String color,
    this._base,
    this._height,
    this._side1,
    this._side2,
    this._side3,
  ) : super('Triangle', color) {
    if (_base <= 0 ||
        _height <= 0 ||
        _side1 <= 0 ||
        _side2 <= 0 ||
        _side3 <= 0) {
      throw ArgumentError('All dimensions must be positive');
    }

    // Check triangle inequality
    if (!_isValidTriangle()) {
      throw ArgumentError(
        'Invalid triangle: sides do not satisfy triangle inequality',
      );
    }
  }

  // Getters
  double get base => _base;
  double get height => _height;
  double get side1 => _side1;
  double get side2 => _side2;
  double get side3 => _side3;

  // Private method to validate triangle inequality
  bool _isValidTriangle() {
    return (_side1 + _side2 > _side3) &&
        (_side1 + _side3 > _side2) &&
        (_side2 + _side3 > _side1);
  }

  @override
  double area() {
    // Area = (1/2) * base * height
    return 0.5 * _base * _height;
  }

  @override
  double perimeter() {
    return _side1 + _side2 + _side3;
  }

  @override
  String getDescription() {
    return 'A $color triangle with base ${_base.toStringAsFixed(2)}, height ${_height.toStringAsFixed(2)}, and area ${area().toStringAsFixed(2)}';
  }

  // Check if triangle is equilateral
  bool isEquilateral() {
    return (_side1 - _side2).abs() < 0.0001 && (_side2 - _side3).abs() < 0.0001;
  }

  // Check if triangle is isosceles
  bool isIsosceles() {
    return (_side1 - _side2).abs() < 0.0001 ||
        (_side1 - _side3).abs() < 0.0001 ||
        (_side2 - _side3).abs() < 0.0001;
  }
}

// Utility class for shape operations
class ShapeCalculator {
  // Static method to calculate total area of multiple shapes
  static double calculateTotalArea(List<Shape> shapes) {
    double total = 0;
    for (Shape shape in shapes) {
      total += shape.area();
    }
    return total;
  }

  // Static method to find the largest shape by area
  static Shape? findLargestShape(List<Shape> shapes) {
    if (shapes.isEmpty) return null;

    Shape largest = shapes[0];
    for (Shape shape in shapes) {
      if (shape.area() > largest.area()) {
        largest = shape;
      }
    }
    return largest;
  }

  // Static method to sort shapes by area
  static List<Shape> sortShapesByArea(List<Shape> shapes) {
    List<Shape> sortedShapes = List.from(shapes);
    sortedShapes.sort((a, b) => a.compareByArea(b));
    return sortedShapes;
  }
}

// Function to display menu options
void displayMenu() {
  print('\n=== SHAPE CALCULATOR & ANALYZER ===');
  print('1. Create a Circle');
  print('2. Create a Rectangle');
  print('3. Create a Square');
  print('4. Create a Triangle');
  print('5. Display all shapes');
  print('6. Calculate total area');
  print('7. Find largest shape');
  print('8. Sort shapes by area');
  print('9. Compare two shapes');
  print('10. Shape statistics');
  print('11. Exit');
  print('===================================');
  stdout.write('Select an option (1-11): ');
}

// Function to get double input with validation
double? getDoubleInput(String prompt) {
  stdout.write(prompt);
  String? input = stdin.readLineSync();

  if (input == null || input.trim().isEmpty) {
    print('Error: Please enter a valid number!');
    return null;
  }

  try {
    double value = double.parse(input.trim());
    if (value <= 0) {
      print('Error: Value must be positive!');
      return null;
    }
    return value;
  } catch (e) {
    print('Error: Please enter a valid number!');
    return null;
  }
}

// Function to get string input
String getStringInput(String prompt) {
  stdout.write(prompt);
  String? input = stdin.readLineSync();
  return input?.trim() ?? 'Unknown';
}

// Function to get menu choice
int? getMenuChoice() {
  String? input = stdin.readLineSync();

  if (input == null || input.trim().isEmpty) {
    return null;
  }

  try {
    return int.parse(input.trim());
  } catch (e) {
    return null;
  }
}

// Function to create a circle
Circle? createCircle() {
  print('\n--- Creating a Circle ---');
  String color = getStringInput('Enter color: ');
  double? radius = getDoubleInput('Enter radius: ');

  if (radius == null) return null;

  try {
    return Circle(color, radius);
  } catch (e) {
    print('Error creating circle: $e');
    return null;
  }
}

// Function to create a rectangle
Rectangle? createRectangle() {
  print('\n--- Creating a Rectangle ---');
  String color = getStringInput('Enter color: ');
  double? width = getDoubleInput('Enter width: ');
  double? height = getDoubleInput('Enter height: ');

  if (width == null || height == null) return null;

  try {
    return Rectangle(color, width, height);
  } catch (e) {
    print('Error creating rectangle: $e');
    return null;
  }
}

// Function to create a square
Square? createSquare() {
  print('\n--- Creating a Square ---');
  String color = getStringInput('Enter color: ');
  double? side = getDoubleInput('Enter side length: ');

  if (side == null) return null;

  try {
    return Square(color, side);
  } catch (e) {
    print('Error creating square: $e');
    return null;
  }
}

// Function to create a triangle
Triangle? createTriangle() {
  print('\n--- Creating a Triangle ---');
  String color = getStringInput('Enter color: ');
  double? base = getDoubleInput('Enter base: ');
  double? height = getDoubleInput('Enter height: ');
  double? side1 = getDoubleInput('Enter side 1: ');
  double? side2 = getDoubleInput('Enter side 2: ');
  double? side3 = getDoubleInput('Enter side 3: ');

  if (base == null ||
      height == null ||
      side1 == null ||
      side2 == null ||
      side3 == null) {
    return null;
  }

  try {
    return Triangle(color, base, height, side1, side2, side3);
  } catch (e) {
    print('Error creating triangle: $e');
    return null;
  }
}

// Function to display all shapes
void displayAllShapes(List<Shape> shapes) {
  if (shapes.isEmpty) {
    print('\nNo shapes created yet!');
    return;
  }

  print('\n--- All Created Shapes ---');
  for (int i = 0; i < shapes.length; i++) {
    print('\nShape ${i + 1}:');
    shapes[i].displayInfo();
    print('Description: ${shapes[i].getDescription()}');

    // Show additional info based on shape type
    if (shapes[i] is Circle) {
      Circle circle = shapes[i] as Circle;
      print('Diameter: ${circle.getDiameter().toStringAsFixed(2)}');
    } else if (shapes[i] is Rectangle) {
      Rectangle rect = shapes[i] as Rectangle;
      print('Diagonal: ${rect.getDiagonal().toStringAsFixed(2)}');
      if (rect.isSquare()) {
        print('Note: This rectangle is actually a square!');
      }
    } else if (shapes[i] is Triangle) {
      Triangle triangle = shapes[i] as Triangle;
      if (triangle.isEquilateral()) {
        print('Type: Equilateral triangle');
      } else if (triangle.isIsosceles()) {
        print('Type: Isosceles triangle');
      } else {
        print('Type: Scalene triangle');
      }
    }
    print('-' * 40);
  }
}

// Function to compare two shapes
void compareShapes(List<Shape> shapes) {
  if (shapes.length < 2) {
    print('\nNeed at least 2 shapes to compare!');
    return;
  }

  print('\nAvailable shapes:');
  for (int i = 0; i < shapes.length; i++) {
    print('${i + 1}. ${shapes[i].getDescription()}');
  }

  stdout.write('\nEnter first shape number: ');
  int? index1 = getMenuChoice();
  stdout.write('Enter second shape number: ');
  int? index2 = getMenuChoice();

  if (index1 == null ||
      index2 == null ||
      index1 < 1 ||
      index1 > shapes.length ||
      index2 < 1 ||
      index2 > shapes.length) {
    print('Invalid shape selection!');
    return;
  }

  Shape shape1 = shapes[index1 - 1];
  Shape shape2 = shapes[index2 - 1];

  print('\n--- Shape Comparison ---');
  print('Shape 1: ${shape1.getDescription()}');
  print('Shape 2: ${shape2.getDescription()}');

  int comparison = shape1.compareByArea(shape2);
  if (comparison > 0) {
    print('Result: Shape 1 has a larger area');
  } else if (comparison < 0) {
    print('Result: Shape 2 has a larger area');
  } else {
    print('Result: Both shapes have the same area');
  }

  double areaDiff = (shape1.area() - shape2.area()).abs();
  print('Area difference: ${areaDiff.toStringAsFixed(2)} square units');
}

// Function to show shape statistics
void showShapeStatistics(List<Shape> shapes) {
  if (shapes.isEmpty) {
    print('\nNo shapes to analyze!');
    return;
  }

  print('\n--- Shape Statistics ---');
  print('Total shapes: ${shapes.length}');

  // Count shapes by type
  int circles = shapes.where((s) => s is Circle).length;
  int rectangles = shapes.where((s) => s is Rectangle && s is! Square).length;
  int squares = shapes.where((s) => s is Square).length;
  int triangles = shapes.where((s) => s is Triangle).length;

  print('Circles: $circles');
  print('Rectangles: $rectangles');
  print('Squares: $squares');
  print('Triangles: $triangles');

  double totalArea = ShapeCalculator.calculateTotalArea(shapes);
  print('Total area: ${totalArea.toStringAsFixed(2)} square units');

  double averageArea = totalArea / shapes.length;
  print('Average area: ${averageArea.toStringAsFixed(2)} square units');

  Shape? largest = ShapeCalculator.findLargestShape(shapes);
  if (largest != null) {
    print('Largest shape: ${largest.getDescription()}');
  }

  // Find smallest shape
  Shape smallest = shapes[0];
  for (Shape shape in shapes) {
    if (shape.area() < smallest.area()) {
      smallest = shape;
    }
  }
  print('Smallest shape: ${smallest.getDescription()}');
}

// Main function - entry point of the program
void main() {
  print('=== SHAPE CALCULATOR & ANALYZER ===');
  print('Developer: Idrisvohra9');
  print('Date: 2025-11-05 07:27:43');
  print('Welcome to the Shape Management System!');
  print('This program demonstrates inheritance and polymorphism in Dart.');

  // List to store all created shapes
  List<Shape> shapes = [];
  bool continueProgram = false;

  // Main program loop using do-while
  do {
    displayMenu();
    int? choice = getMenuChoice();

    // Switch statement to handle menu options
    switch (choice) {
      case 1:
        Circle? circle = createCircle();
        if (circle != null) {
          shapes.add(circle);
          print('Circle created successfully!');
          circle.displayInfo();
        }
        break;

      case 2:
        Rectangle? rectangle = createRectangle();
        if (rectangle != null) {
          shapes.add(rectangle);
          print('Rectangle created successfully!');
          rectangle.displayInfo();
        }
        break;

      case 3:
        Square? square = createSquare();
        if (square != null) {
          shapes.add(square);
          print('Square created successfully!');
          square.displayInfo();
        }
        break;

      case 4:
        Triangle? triangle = createTriangle();
        if (triangle != null) {
          shapes.add(triangle);
          print('Triangle created successfully!');
          triangle.displayInfo();
        }
        break;

      case 5:
        displayAllShapes(shapes);
        break;

      case 6:
        if (shapes.isEmpty) {
          print('\nNo shapes created yet!');
        } else {
          double total = ShapeCalculator.calculateTotalArea(shapes);
          print(
            '\nTotal area of all shapes: ${total.toStringAsFixed(2)} square units',
          );
        }
        break;

      case 7:
        Shape? largest = ShapeCalculator.findLargestShape(shapes);
        if (largest != null) {
          print('\nLargest shape:');
          largest.displayInfo();
        } else {
          print('\nNo shapes created yet!');
        }
        break;

      case 8:
        if (shapes.isEmpty) {
          print('\nNo shapes to sort!');
        } else {
          List<Shape> sorted = ShapeCalculator.sortShapesByArea(shapes);
          print('\nShapes sorted by area (smallest to largest):');
          for (int i = 0; i < sorted.length; i++) {
            print('${i + 1}. ${sorted[i].getDescription()}');
          }
        }
        break;

      case 9:
        compareShapes(shapes);
        break;

      case 10:
        showShapeStatistics(shapes);
        break;

      case 11:
        print('\nThank you for using the Shape Calculator!');
        print('Total shapes created: ${shapes.length}');
        if (shapes.isNotEmpty) {
          double totalArea = ShapeCalculator.calculateTotalArea(shapes);
          print(
            'Total area calculated: ${totalArea.toStringAsFixed(2)} square units',
          );
        }
        print('Program created by: Idrisvohra9');
        print('Goodbye!');
        continueProgram = false;
        break;

      default:
        print('Invalid option! Please select a number between 1-11.');
        continueProgram = true;
        break;
    }

    // Continue if user didn't choose exit
    if (choice != 11) {
      continueProgram = true;
      print('\nPress Enter to continue...');
      stdin.readLineSync();
    }
  } while (continueProgram);
}
