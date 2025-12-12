import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');
  List<String> lines = file.readAsLinesSync();

  int totalJoltage = lines.map(joltage).reduce((a, b) => a + b);
  print(totalJoltage);
}

int joltage(String s) {
  int highestLeft = 0;
  int leftIndex = -1;
  int highestRight = 0;

  for (int i = 0; i < s.length - 1; i++) {
    int c = int.parse(s[i]);
    if (c > highestLeft) {
      highestLeft = c;
      leftIndex = i;
    }
  }

  for (int i = leftIndex + 1; i < s.length; i++) {
    int c = int.parse(s[i]);
    if (c > highestRight) {
      highestRight = c;
    }
  }

  return 10 * highestLeft + highestRight;
}
