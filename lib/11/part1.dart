import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');

  Map<String, List<String>> data = Map.fromEntries(
    file
        .readAsLinesSync() //
        .map((line) => line.split(': '))
        .map((e) => MapEntry(
              e.first,
              e.last.split(' '),
            )),
  );

  int answer = dfs(data, 'you');

  print(answer);
}

int dfs(Map<String, List<String>> ps, String c) {
  if (c == 'out') return 1;
  if (!ps.containsKey(c)) return 0;
  return (ps[c]!) //
      .map((next) => dfs(ps, c))
      .reduce((a, b) => a + b);
}
