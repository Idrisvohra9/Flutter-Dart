void main() {
  Person person1 = Person(name: "Alice", age: 30);
  Person person2 = Person(name: "Bob", age: 25);
  person2.updateEmploymentStatus = false;
  print(person2.employmentStatus);
  person1.introduce();
  person2.introduce();
}

// We can use a constructor to initialize the variables like so in a concise way (It is called generative constructor) With named required arguments and a private variable that can be manipulated by getters and setters (As it is the recommended practice):
class Person {
  String name;
  int age;
  // This makes it a private variable by default set to true
  bool _isEmployed = true;
  bool get employmentStatus => _isEmployed;
  set updateEmploymentStatus(bool status) => _isEmployed = status;

  Person({required this.name, required this.age});
  // The constructor is default
  introduce() {
    print(
      "Hello, my name is $name and I am $age years old. Employment status: ${_isEmployed ? "Employed" : "Unemployed"}",
    );
  }
}
