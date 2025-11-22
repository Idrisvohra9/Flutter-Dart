void main() {
  Person person = Person();
  person.name = "Alice";
  person.age = 30;
  person.introduce();
}

// There is always a default constructor provided by dart so we can omit if we do not want to initialize variables in it
class Person {
  String? name;
  int? age;
  // The constructor is default
  introduce() {
    print(
      "Hello, my name is ${name ?? "Unknown"} and I am ${age ?? 0} years old.",
    );
  }
}
