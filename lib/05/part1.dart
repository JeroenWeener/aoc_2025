import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');
  String input = file.readAsStringSync().trim();

  Iterable<(int, int)> ranges = input.split('\r\n\r\n').first.split('\r\n').map(
      (s) => (int.parse(s.split('-').first), int.parse(s.split('-').last)));
  Iterable<int> ingredients =
      input.split('\r\n\r\n').last.split('\r\n').map(int.parse);

  int n = ingredients.where((i) => ranges.any((r) => r.contains(i))).length;

  print(n);
}

extension E on (int, int) {
  bool contains(int i) {
    final (l, h) = this;
    return i >= l && i <= h;
  }
}
