import 'dart:io';

void main(List<String> args) {
  stdout.write("Enter the size of the pattern: ");
  int size = int.parse(stdin.readLineSync()!);

  for (int i = 0; i <= size; i++) {
    for (int j = size; j > i; j--) {
      stdout.write(' ');
    }
    for (int j = 0; j < i; j++) {
      stdout.write('* ');
    }
    stdout.writeln();
  }
}
