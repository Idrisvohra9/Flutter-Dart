bool returnEven(int elem) => elem % 2 == 0;
void main(List<String> args) {
  List<int> numbers = [3, 1, 4, 1, 5, 9, 2, 6, 5];
  numbers.forEach(returnEven);
  // if (numbers.contains(0)){
  //   print("haa bhaiyaaji");
  // }else{
  //   print("Naa bhaiyaaji");
  // }
  print(minmax(numbers));
}

List<int> minmax(List<int> numbers) {
  if (numbers.isEmpty) {
    throw ArgumentError('The list cannot be empty');
  }

  int min = numbers[0];
  int max = numbers[0];

  for (int number in numbers) {
    if (number < min) {
      min = number;
    }
    if (number > max) {
      max = number;
    }
  }

  return [min, max];
}
