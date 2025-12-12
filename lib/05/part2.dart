import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');
  String input = file.readAsStringSync().trim();

  List<(int, int)> ranges = input
      .split('\r\n\r\n')
      .first
      .split('\r\n')
      .map((s) => (int.parse(s.split('-').first), int.parse(s.split('-').last)))
      .toList()
    ..sort((a, b) {
      final (l1, h1) = a;
      final (l2, h2) = b;

      return l1 < l2
          ? -1
          : l1 > l2
              ? 1
              : h1 < h2
                  ? -1
                  : 1;
    });

  List<(int, int)> rs = [ranges.first];

  for (final (cl, ch) in ranges.skip(1)) {
    final (pl, ph) = rs.last;
    if (cl > ph) {
      rs.add((cl, ch));
    } else if (ch > ph) {
      rs.add((ph + 1, ch));
    }
  }

  print(rs.map(size).reduce((a, b) => a + b));
}

int size((int, int) r) {
  final (l, h) = r;
  return h - l + 1;
}
