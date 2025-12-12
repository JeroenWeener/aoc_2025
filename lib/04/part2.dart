import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');
  List<String> lines = file.readAsLinesSync();

  List<(int, int)> cs = locate(lines);
  int leftover = remove(cs).length;

  print(cs.length - leftover);
}

List<(int, int)> locate(List<String> lines) {
  List<(int, int)> cs = [];

  for (int i = 0; i < lines.length; i++) {
    for (int j = 0; j < lines.first.length; j++) {
      if (lines[i][j] == '@') {
        cs.add((i, j));
      }
    }
  }

  return cs;
}

List<(int, int)> remove(List<(int, int)> cs) {
  final leftover = cs.where((c) => !accessible(cs, c));

  if (leftover.length == cs.length) {
    return cs;
  }

  return remove(leftover.toList());
}

bool accessible(List<(int, int)> cs, (int, int) c) {
  final (y, x) = c;

  return [
        (y - 1, x - 1),
        (y - 1, x),
        (y - 1, x + 1),
        (y, x - 1),
        (y, x + 1),
        (y + 1, x - 1),
        (y + 1, x),
        (y + 1, x + 1),
      ].where(cs.contains).length <
      4;
}
