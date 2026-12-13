import 'dart:io';
import 'dart:typed_data';

/// Points de code couverts par une police TrueType/OpenType, lus dans sa
/// table `cmap` (sous-tables Unicode de format 4 et 12). Sans dépendance.
Set<int> fontCodePoints(String path) {
  final data = ByteData.sublistView(File(path).readAsBytesSync());
  final numTables = data.getUint16(4);
  int? cmap;
  for (var i = 0; i < numTables; i++) {
    final record = 12 + 16 * i;
    final tag = String.fromCharCodes([
      for (var j = 0; j < 4; j++) data.getUint8(record + j),
    ]);
    if (tag == 'cmap') cmap = data.getUint32(record + 8);
  }
  if (cmap == null) throw FormatException('pas de table cmap : $path');

  final codes = <int>{};
  final subtables = data.getUint16(cmap + 2);
  for (var i = 0; i < subtables; i++) {
    final platform = data.getUint16(cmap + 4 + 8 * i);
    final encoding = data.getUint16(cmap + 6 + 8 * i);
    final unicode =
        platform == 0 || (platform == 3 && (encoding == 1 || encoding == 10));
    if (!unicode) continue;
    final offset = cmap + data.getUint32(cmap + 8 + 8 * i);
    switch (data.getUint16(offset)) {
      case 4:
        final segX2 = data.getUint16(offset + 6);
        final ends = offset + 14;
        final starts = ends + segX2 + 2;
        final deltas = starts + segX2;
        final rangeOffsets = deltas + segX2;
        for (var s = 0; s < segX2 ~/ 2; s++) {
          final end = data.getUint16(ends + 2 * s);
          final start = data.getUint16(starts + 2 * s);
          final delta = data.getInt16(deltas + 2 * s);
          final rangeOffset = data.getUint16(rangeOffsets + 2 * s);
          for (var c = start; c <= end && c != 0xFFFF; c++) {
            int glyph;
            if (rangeOffset == 0) {
              glyph = (c + delta) & 0xFFFF;
            } else {
              final at = rangeOffsets + 2 * s + rangeOffset + 2 * (c - start);
              final g = data.getUint16(at);
              glyph = g == 0 ? 0 : (g + delta) & 0xFFFF;
            }
            if (glyph != 0) codes.add(c);
          }
        }
      case 12:
        final groups = data.getUint32(offset + 12);
        for (var g = 0; g < groups; g++) {
          final at = offset + 16 + 12 * g;
          final start = data.getUint32(at);
          final end = data.getUint32(at + 4);
          for (var c = start; c <= end; c++) {
            codes.add(c);
          }
        }
    }
  }
  return codes;
}
