import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');
  List<String> lines = file.readAsLinesSync();

  int total = 0;
  List<int> sub = [];
  for (int i = lines.first.length - 1; i >= 0; i--) {
    String c = lines.map((l) => l[i]).join();

    int v = int.parse(c.substring(0, c.length - 1));
    sub.add(v);

    if (c.endsWith('*')) {
      total += sub.reduce((a, b) => a * b);
      sub = [];
      i--;
    }
    if (c.endsWith('+')) {
      total += sub.reduce((a, b) => a + b);
      sub = [];
      i--;
    }
  }

  print(total);
}
