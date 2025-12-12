import 'dart:io';

typedef P = (int, int, int);

void main(List<String> arguments) {
  File file = File('input.txt');
  List<String> lines = file.readAsLinesSync();

  List<P> js = lines
      .map((l) => l.split(',').map(int.parse).toList())
      .map((p) => (p[0], p[1], p[2]))
      .toList();

  List<(P, P, int)> ds = distances(js)..sort(delta);

  final uf = UnionFind<P>();

  for ((P, P, int) d in ds.take(1000)) {
    final (j1, j2, _) = d;
    uf.union(j1, j2);
  }

  List<List<P>> cs = uf.groups().values.toList()
    ..sort((c1, c2) => c2.length - c1.length);

  int answer = cs.take(3).map((c) => c.length).reduce((a, b) => a * b);

  print(answer);
}

int delta(
  (P, P, int) a,
  (P, P, int) b,
) {
  final (_, _, d1) = a;
  final (_, _, d2) = b;

  return d1 - d2;
}

List<(P, P, int)> distances(List<P> cs) {
  List<(P, P, int)> m = [];

  for (int i = 0; i < cs.length - 1; i++) {
    for (int j = i + 1; j < cs.length; j++) {
      P c1 = cs[i];
      P c2 = cs[j];
      m.add((c1, c2, distance(c1, c2)));
    }
  }

  return m;
}

int distance(P a, P b) {
  final (x1, y1, z1) = a;
  final (x2, y2, z2) = b;

  return (x1 - x2) * (x1 - x2) + (y1 - y2) * (y1 - y2) + (z1 - z2) * (z1 - z2);
}

class UnionFind<T> {
  final parent = <T, T>{};
  final rank = <T, int>{};

  T find(T x) {
    parent.putIfAbsent(x, () => x);

    if (parent[x] != x) {
      parent[x] = find(parent[x] as T);
    }

    return parent[x]!;
  }

  void union(T a, T b) {
    T ra = find(a);
    T rb = find(b);

    if (ra == rb) return;

    int rra = rank[ra] ?? 0;
    int rrb = rank[rb] ?? 0;

    if (rra < rrb) {
      parent[ra] = rb;
    } else if (rra > rrb) {
      parent[rb] = ra;
    } else {
      parent[rb] = ra;
      rank[ra] = rra + 1;
    }
  }

  Map<T, List<T>> groups() {
    final result = <T, List<T>>{};

    for (T item in parent.keys) {
      T root = find(item);
      result.putIfAbsent(root, () => []).add(item);
    }

    return result;
  }
}
