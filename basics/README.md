# Dart Basics for Python Developers

Welcome! This repository contains a comprehensive guide to learning Dart syntax and fundamentals, specifically designed for developers coming from Python.

## 📚 Learning Path

Work through these files in order for the best learning experience:

### 1. `01_dart_basics.dart` - Foundation
- Basic syntax comparison with Python
- Variables and constants
- String interpolation
- Control flow (if/else, loops)
- Function basics
- Key differences from Python

### 2. `02_data_types.dart` - Data Types Deep Dive
- Numbers (int, double, num)
- Strings and string operations
- Booleans
- Lists (like Python lists)
- Sets (like Python sets)
- Maps (like Python dictionaries)
- Runes and Symbols
- Type checking

### 3. `03_type_casting.dart` - Type Conversion
- Implicit vs explicit conversion
- Safe type casting with `as` and `is`
- Parsing strings to numbers
- Error handling with try-catch
- Collection type casting
- Custom conversion utilities

### 4. `04_collections_advanced.dart` - Advanced Collections
- List operations (map, where, reduce)
- Advanced map operations
- Set operations (union, intersection)
- Functional programming patterns
- Custom collection classes
- Performance tips

### 5. `05_functions_oop.dart` - Functions and OOP
- Function types and higher-order functions
- Named and optional parameters
- Classes and constructors
- Inheritance and polymorphism
- Abstract classes
- Mixins (multiple inheritance)
- Async programming basics

### 6. `06_dart_summary.dart` - Complete Summary
- All concepts in one executable file
- Quick reference comparisons
- Key differences cheat sheet
- Ready-to-run examples

## 🚀 How to Run

Each file is a complete Dart program that you can run individually:

```bash
# Run any file with the Dart VM
dart 01_dart_basics.dart
dart 02_data_types.dart
# ... and so on
```

Or run them in VS Code with the Dart extension installed.

## 🔍 Key Differences from Python

| Aspect | Python | Dart |
|--------|--------|------|
| **Syntax** | Indentation-based | Brace-based with semicolons |
| **Typing** | Dynamic by default | Static with type inference |
| **Null Safety** | No built-in null safety | Sound null safety |
| **String Interpolation** | `f"Hello {name}"` | `'Hello $name'` |
| **Entry Point** | `if __name__ == "__main__"` | `void main() {}` |
| **Collections** | `list`, `dict`, `set` | `List<T>`, `Map<K,V>`, `Set<T>` |
| **Type Checking** | `isinstance(x, type)` | `x is Type` |
| **Error Handling** | `try/except` | `try/catch` |

## 📖 Learning Tips

1. **Start with `01_dart_basics.dart`** - It covers the foundational concepts
2. **Run each file** - See the output and experiment with the code
3. **Read the comments** - They explain concepts and compare with Python
4. **Modify the examples** - Change values and see what happens
5. **Use the summary file** - `06_dart_summary.dart` as a quick reference

## 🎯 What You'll Learn

By the end of this guide, you'll understand:
- ✅ Dart syntax and how it differs from Python
- ✅ Dart's type system and null safety
- ✅ All major data types and their operations
- ✅ Type casting and conversion techniques
- ✅ Advanced collection manipulation
- ✅ Object-oriented programming in Dart
- ✅ Functional programming concepts
- ✅ Error handling patterns
- ✅ Basic async programming

## 🔗 Next Steps

After completing this guide:
1. **Flutter Development** - Use Dart to build mobile/web apps
2. **Server-side Dart** - Build backend services
3. **Advanced Topics** - Generics, advanced async, testing
4. **Dart Packages** - Explore the pub.dev ecosystem

## 🤝 Tips for Python Developers

- **Embrace the type system** - It catches errors early and improves code quality
- **Use null safety** - It prevents null reference exceptions
- **Leverage the tooling** - Dart has excellent IDE support and formatting
- **Think in terms of immutability** - Use `const` and `final` when possible
- **Explore the ecosystem** - Many packages available at pub.dev

Happy coding! 🎯✨