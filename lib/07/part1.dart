import 'dart:io';

void main(List<String> arguments) {
  File file = File('input.txt');
  List<String> lines = file.readAsLinesSync();

  Set<int> beams = {lines.first.indexOf('S')};
  final (Set<int> _, int splits) = lines.fold((beams, 0), combine);

  print(splits);
}

(Set<int>, int) combine((Set<int>, int) state, String line) {
  var (beams, splits) = state;

  Set<int> bs = {};

  for (int beam in beams) {
    if (line[beam] == '^') {
      splits++;
      bs.add(beam - 1);
      bs.add(beam + 1);
    } else {
      bs.add(beam);
    }
  }

  return (bs, splits);
}
