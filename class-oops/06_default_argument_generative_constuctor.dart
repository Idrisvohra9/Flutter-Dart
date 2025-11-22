void main() {
  Person person1 = Person(name: "Alice", age: 30);
  Person person2 = Person(name: "Bob", age: 25, isEmployed: true);

  person1.introduce();
  person2.introduce();
}

// We can use a constructor to initialize the variables like so in a concise way (It is called generative constructor) With named required arguments and a default value:
class Person {
  String name;
  int age;
  bool isEmployed;
  Person({required this.name, required this.age, this.isEmployed = false});
  // The constructor is default
  introduce() {
    print(
      "Hello, my name is $name and I am $age years old. Employment status: ${isEmployed ? "Employed" : "Unemployed"}",
    );
  }
}
