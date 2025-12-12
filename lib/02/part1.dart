import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');
  String line = file.readAsStringSync();

  int sum = line
      .split(',')
      .map((s) => s.split('-').map(int.parse))
      .expand(unfold)
      .where(invalid)
      .reduce((a, b) => a + b);

  print(sum);
}

Iterable<int> unfold(Iterable<int> range) sync* {
  for (int i = range.first; i <= range.last; i++) {
    yield i;
  }
}

bool invalid(int i) {
  String s = i.toString();
  int middle = s.length ~/ 2;
  return s.substring(0, middle) == s.substring(middle);
}
