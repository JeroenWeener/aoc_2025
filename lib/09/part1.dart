import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');
  List<(int, int)> cs = file
      .readAsLinesSync()
      .map((l) => l.split(',').map(int.parse).toList())
      .map((e) => (e[0], e[1]))
      .toList();

  int biggestArea = 0;

  for (int i = 0; i < cs.length - 1; i++) {
    for (int j = i + 1; j < cs.length; j++) {
      final (x1, y1) = cs[i];
      final (x2, y2) = cs[j];

      int area = ((x1 - x2).abs() + 1) * ((y1 - y2).abs() + 1);

      if (area > biggestArea) {
        biggestArea = area;
      }
    }
  }

  print(biggestArea);
}
