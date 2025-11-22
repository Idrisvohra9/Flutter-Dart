void main() {
  Person person = Person(name: "Alice", age: 30);
  person.introduce();
}

// We can use a constructor to initialize the variables like so in a concise way (It is called generative constructor) with optional and named parameters:
class Person {
  String? name;
  int? age;
  Person({this.name, this.age});
  // The constructor is default
  introduce() {
    print(
      "Hello, my name is ${name ?? "Unknown"} and I am ${age ?? 0} years old.",
    );
  }
}
