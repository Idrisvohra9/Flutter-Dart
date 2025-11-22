void main() {
  Person person = Person(name: "Alice", age: 30);
  person.countryCode = "+1";
  person.countryCode = "+91"; // Re-assigning will cause a runtime error
  person.introduce();
}

// We have a use case where we want to register a user but, take the countryCode input later after initialization/registration. In this case, we can use the late keyword and omit the variable's name in the constructor for later initialization.
class Person {
  final String name;
  int age;
  late final String countryCode;
  Person({required this.name, required this.age});
  // The constructor is default
  introduce() {
    print("Hello, my name is $name and I am $age years old.");
  }
}
