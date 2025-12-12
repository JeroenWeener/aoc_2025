import 'dart:io';
import 'dart:math';

typedef C = (int, int);
typedef E = (C, C);

void main(List<String> arguments) {
  File file = File('input.txt');
  List<C> cs = file
      .readAsLinesSync()
      .map((l) => l.split(',').map(int.parse).toList())
      .map((e) => (e[0], e[1]))
      .toList();

  List<E> es = zip(cs, cs.skip(1).toList()).toList();
  es.add((cs.last, cs.first));

  int biggestArea = 0;

  for (int i = 0; i < cs.length - 1; i++) {
    for (int j = i + 1; j < cs.length; j++) {
      final (x1, y1) = cs[i];
      final (x2, y2) = cs[j];

      int area = ((x1 - x2).abs() + 1) * ((y1 - y2).abs() + 1);

      if (area > biggestArea && inside(cs[i], cs[j], es)) {
        biggestArea = area;
      }
    }
  }

  print(biggestArea);
}

bool inside(C c1, C c2, List<E> es) {
  return !square(c1, c2).any((e1) => es.any((e2) => intersecting(e1, e2)));
}

List<E> square(C a, C b) {
  final (x1, y1) = a;
  final (x2, y2) = b;

  final x3 = min(x1, x2) + 1;
  final x4 = max(x1, x2) - 1;
  final y3 = min(y1, y2) + 1;
  final y4 = max(y1, y2) - 1;

  return [
    ((x3, y3), (x3, y4)),
    ((x3, y4), (x3, y4)),
    ((x4, y4), (x4, y3)),
    ((x4, y3), (x3, y3)),
  ];
}

bool intersecting(E a, E b) {
  final ((x1, y1), (x2, y2)) = a;
  final ((x3, y3), (x4, y4)) = b;

  if (x1 == x2) {
    return (x1 > min(x3, x4) &&
        x1 < max(x3, x4) &&
        y3 > min(y1, y2) &&
        y3 < max(y1, y2));
  }

  return (y1 > min(y3, y4) &&
      y1 < max(y3, y4) &&
      x3 > min(x1, x2) &&
      x3 < max(x1, x2));
}

Iterable<(A, B)> zip<A, B>(List<A> a, List<B> b) sync* {
  for (int i = 0; i < min(a.length, b.length); i++) {
    yield (a[i], b[i]);
  }
}
