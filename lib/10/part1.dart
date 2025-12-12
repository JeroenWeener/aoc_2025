import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');

  List<(int, List<int>)> data = file
      .readAsLinesSync() //
      .map((l) => l.split(' '))
      .map((e) => (
            e.first //
                .split('')
                .trimSides()
                .map((e) => e == '#')
                .toList()
                .toBits(),
            e //
                .trimSides()
                .map((f) => f
                    .substring(1, f.length - 1)
                    .split(',')
                    .map(int.parse)
                    .toList()
                    .toBits(e.first.length - 2))
                .toList()
          ))
      .toList();

  final r = data.map((e) {
    final (a, b) = e;
    return bfs(a, b);
  }).reduce((a, b) => a + b);

  print(r);
}

extension G on List<bool> {
  int toBits() {
    int n = 1;
    int r = 0;
    for (var i = length - 1; i >= 0; i--) {
      if (this[i]) {
        r ^= n;
      }
      n *= 2;
    }

    return r;
  }
}

extension H on List<int> {
  int toBits(int length) {
    int r = 0;

    for (var element in this) {
      r ^= 1 << (length - 1) >> element;
    }

    return r;
  }
}

int bfs(int goal, List<int> buttons) {
  List<List<int>> q = buttons.map((b) => [b]).toList();
  List<List<int>> v = [];

  while (q.isNotEmpty) {
    List<int> b = q.removeAt(0);
    if (v.contains2(b)) {
      continue;
    }

    v.add(b);

    if (press(goal, b)) {
      return b.length;
    }

    for (var button in buttons) {
      final t = [...b, button]..sort();
      q.add(t);
    }
  }

  throw Exception();
}

bool press(int goal, List<int> buttons) {
  return buttons.reduce((a, b) => a ^ b) == goal;
}

extension E<T> on List<T> {
  List<T> trimSides() {
    final [_, ...m, _] = this;
    return m;
  }

  bool equals(List<T> other) {
    if (length != other.length) return false;

    for (var i = 0; i < length; i++) {
      if (this[i] != other[i]) {
        return false;
      }
    }
    return true;
  }
}

extension E2 on List<List<int>> {
  bool contains2(List<int> element) {
    return any((e) => e.equals(element));
  }
}
