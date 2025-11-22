void main() {
  Person person = Person(name: "Alice", age: 30);
  person.introduce();
}

// We can use a constructor to initialize the variables like so in a concise way (It is called generative constructor) With named required arguments:
class Person {
  String name;
  int age;
  Person({required this.name, required this.age});
  // The constructor is default
  introduce() {
    print(
      "Hello, my name is $name and I am $age years old.",
    );
  }
}
