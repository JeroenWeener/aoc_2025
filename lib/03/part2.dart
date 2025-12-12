import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');
  List<String> lines = file.readAsLinesSync();

  int totalJoltage = lines.map(joltage).reduce((a, b) => a + b);
  print(totalJoltage);
}

int joltage(String s) {
  List<int> highests = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];
  List<int> indices = [-1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0];

  for (int j = 0; j < 12; j++) {
    for (int i = indices[j] + 1; i < s.length - 12 + 1 + j; i++) {
      int c = int.parse(s[i]);
      if (c > highests[j]) {
        highests[j] = c;
        indices[j + 1] = i;
      }
    }
  }

  return highests.reduce((a, b) => 10 * a + b);
}
