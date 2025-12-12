import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');
  List<String> lines = file.readAsLinesSync();

  int beam = lines.first.indexOf('S');
  int splits = cachedIterate(lines, beam, 0);

  print(splits);
}

final cachedIterate = memoize(iterate);

int iterate(List<String> lines, int beam, int index) {
  if (lines.length == index) {
    return 1;
  }

  if (lines[index][beam] == '^') {
    return cachedIterate(lines, beam - 1, index + 1) +
        cachedIterate(lines, beam + 1, index + 1);
  }

  return cachedIterate(lines, beam, index + 1);
}

R Function(A, B, C) memoize<A, B, C, R>(R Function(A, B, C) fn) {
  final cache = <(B, C), R>{};

  return (A a, B b, C c) {
    if (cache.containsKey((b, c))) {
      return cache[(b, c)] as R;
    }

    R result = fn(a, b, c);
    cache[(b, c)] = result;
    return result;
  };
}
