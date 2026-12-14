import 'dart:convert';
import 'dart:typed_data';

/// The pose JSON travels inside the PNG as a `tEXt` chunk, so a saved pose
/// can be opened again later without any database migration; the picture
/// stays an ordinary private PNG everywhere else (export, sync, viewer).
const kPosePngKeyword = 'hema-pose';

const _signature = [137, 80, 78, 71, 13, 10, 26, 10];

bool isPng(List<int> bytes) {
  if (bytes.length < 8) return false;
  for (var i = 0; i < 8; i++) {
    if (bytes[i] != _signature[i]) return false;
  }
  return true;
}

/// `data:image/png;base64,...` -> bytes (null if it is not a PNG).
Uint8List? decodePngDataUrl(String dataUrl) {
  final comma = dataUrl.indexOf(',');
  if (!dataUrl.startsWith('data:image/png') || comma < 0) return null;
  try {
    final bytes = base64Decode(dataUrl.substring(comma + 1));
    return isPng(bytes) ? bytes : null;
  } on FormatException {
    return null;
  }
}

final List<int> _crcTable = List<int>.generate(256, (n) {
  var c = n;
  for (var k = 0; k < 8; k++) {
    c = (c & 1) != 0 ? 0xEDB88320 ^ (c >> 1) : c >> 1;
  }
  return c;
});

int _crc32(List<int> data) {
  var c = 0xFFFFFFFF;
  for (final b in data) {
    c = _crcTable[(c ^ b) & 0xFF] ^ (c >> 8);
  }
  return c ^ 0xFFFFFFFF;
}

void _u32(BytesBuilder out, int v) =>
    out.add([(v >> 24) & 0xFF, (v >> 16) & 0xFF, (v >> 8) & 0xFF, v & 0xFF]);

int _readU32(List<int> b, int o) =>
    (b[o] << 24) | (b[o + 1] << 16) | (b[o + 2] << 8) | b[o + 3];

/// Returns [png] with the pose JSON added right after `IHDR` (an older
/// pose chunk is replaced). Non-PNG input is returned unchanged.
Uint8List embedPoseJson(Uint8List png, String json) {
  if (!isPng(png) || png.length < 33) return png;
  final out = BytesBuilder(copy: false)..add(png.sublist(0, 8));
  var o = 8;
  var inserted = false;
  while (o + 12 <= png.length) {
    final len = _readU32(png, o);
    final end = o + 12 + len;
    if (end > png.length) break;
    final type = String.fromCharCodes(png.sublist(o + 4, o + 8));
    final isOldPose =
        type == 'tEXt' &&
        _keywordOf(png.sublist(o + 8, o + 8 + len)) == kPosePngKeyword;
    if (!isOldPose) out.add(png.sublist(o, end));
    if (type == 'IHDR' && !inserted) {
      final data = [
        ...latin1.encode(kPosePngKeyword),
        0,
        ...utf8.encode(json), // JSON from the editor is plain ASCII
      ];
      final typeAndData = [...ascii.encode('tEXt'), ...data];
      _u32(out, data.length);
      out.add(typeAndData);
      _u32(out, _crc32(typeAndData));
      inserted = true;
    }
    o = end;
  }
  return out.takeBytes();
}

String? _keywordOf(List<int> data) {
  final zero = data.indexOf(0);
  if (zero <= 0) return null;
  return latin1.decode(data.sublist(0, zero));
}

/// The pose JSON stored by [embedPoseJson], or null.
String? readPoseJson(List<int> png) {
  if (!isPng(png)) return null;
  var o = 8;
  while (o + 12 <= png.length) {
    final len = _readU32(png, o);
    if (o + 12 + len > png.length) return null;
    final type = String.fromCharCodes(png.sublist(o + 4, o + 8));
    if (type == 'tEXt') {
      final data = png.sublist(o + 8, o + 8 + len);
      if (_keywordOf(data) == kPosePngKeyword) {
        try {
          return utf8.decode(data.sublist(data.indexOf(0) + 1));
        } on FormatException {
          return null;
        }
      }
    }
    if (type == 'IDAT' || type == 'IEND') return null;
    o += 12 + len;
  }
  return null;
}
