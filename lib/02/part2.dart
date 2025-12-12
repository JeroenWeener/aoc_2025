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
  Iterable<int> ds = divisors(s.length);
  for (int d in ds) {
    List<String> segments = chop(s, d).toList();
    if (allEqual(segments)) {
      return true;
    }
  }
  return false;
}

bool allEqual(List<String> ss) {
  for (int i = 1; i < ss.length; i++) {
    if (ss.first != ss[i]) {
      return false;
    }
  }
  return true;
}

Iterable<String> chop(String s, int n) sync* {
  for (var i = 0; i < s.length; i += n) {
    yield s.substring(i, i + n);
  }
}

Iterable<int> divisors(int n) {
  return [1, 2, 3, 4, 5].where((i) => i < n).where((i) => n % i == 0);
}
