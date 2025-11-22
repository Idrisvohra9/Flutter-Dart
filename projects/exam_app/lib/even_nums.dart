import 'dart:io';

void main(List<String> args) {
  stdout.write("Enter the upper limit: ");
  int limit = int.parse(stdin.readLineSync()!);
  print("Even numbers up to $limit:");
  for (int i = 0; i <= limit; i++) {
    if (i % 2 == 0) {
      print(i);
    }
  }
}
