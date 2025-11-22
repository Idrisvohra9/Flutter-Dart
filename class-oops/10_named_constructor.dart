void main() {
  // Normal case:
  Person person1 = Person(name: "Alice", age: 30);
  person1.countryCode = "+1";
  person1.introduce();

  // Person fully registered with country code
  Person person2 = Person.fullyRegister(name: "Bob", age: 25, countryCode: "+44");
  person2.introduce();
}

// We have a use case where we want to register a user but, take the countryCode input later after initialization/registration or if the user wants to provide it initially they can do so. For this case, we can create another named constructor that requires the countryCode by also declaring the countryCode parameter as late (The value might come later).
class Person {
  final String name;
  int age;
  late String countryCode;
  Person({required this.name, required this.age});
  Person.fullyRegister({required this.name, required this.age, required this.countryCode});
  // The constructor is default
  introduce() {
    print("Hello, my name is $name and I am $age years old.");
  }
}
