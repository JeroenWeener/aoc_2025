import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');
  List<String> lines = file.readAsLinesSync().map((s) => s.trim()).toList();

  final [...ns, ops] = lines;

  Iterable<List<int>> numbers =
      ns.map((n) => n.split(RegExp(r'\s+')).map(int.parse).toList());

  List<int Function(List<int>)> operations = ops
      .split(RegExp(r'\s+'))
      .map((op) => op == '+' ? add : multiply)
      .toList();

  int total = 0;

  for (int i = 0; i < numbers.first.length; i++) {
    total += operations[i](numbers.map((n) => n[i]).toList());
  }

  print(total);
}

int add(List<int> ns) => ns.reduce((a, b) => a + b);
int multiply(List<int> ns) => ns.reduce((a, b) => a * b);
