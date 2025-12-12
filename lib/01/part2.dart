import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');
  List<String> lines = file.readAsLinesSync();

  int pointer = 50;
  int zeroes = 0;

  for (String line in lines) {
    int direction = line[0] == 'L' ? 1 : -1;
    int value = int.parse(line.substring(1));

    for (int i = 0; i < value; i++) {
      pointer += direction;
      pointer %= 100;
      if (pointer == 0) {
        zeroes++;
      }
    }
  }

  print(zeroes);
}
