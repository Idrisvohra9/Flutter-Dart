void main() {
  Person person = Person("Alice", 30);
  person.introduce();
}

// We can use a constructor to initialize the variables like so in a concise way (It is called generative constructor):
class Person {
  String? name;
  int? age;
  Person(this.name, this.age);
  // The constructor is default
  introduce() {
    print(
      "Hello, my name is ${name ?? "Unknown"} and I am ${age ?? 0} years old.",
    );
  }
}
