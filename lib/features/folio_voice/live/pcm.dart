import 'dart:typed_data';

/// Mic audio sent to Folio: PCM16 little-endian mono at this rate.
const micSampleRate = 16000;

/// Folio's voice: PCM16 little-endian mono at this rate.
const speakerSampleRate = 24000;

/// Converts PCM16 little-endian bytes to samples in [-1, 1] for Web Audio.
///
/// Network frames can split a sample in half, so an odd trailing byte is kept in [carry] and
/// joined to the next chunk. Pass the same [PcmCarry] for every chunk of one stream.
Float32List pcm16ToFloat32(Uint8List bytes, [PcmCarry? carry]) {
  var data = bytes;
  final pending = carry?.byte;
  if (pending != null) {
    data = Uint8List(bytes.length + 1)
      ..[0] = pending
      ..setRange(1, bytes.length + 1, bytes);
    carry!.byte = null;
  }
  final whole = data.length & ~1;
  if (carry != null && whole < data.length) carry.byte = data[data.length - 1];
  final view = ByteData.sublistView(data, 0, whole);
  final out = Float32List(whole ~/ 2);
  for (var i = 0; i < out.length; i++) {
    final s = view.getInt16(i * 2, Endian.little);
    out[i] = s < 0 ? s / 32768 : s / 32767;
  }
  return out;
}

/// The half sample left over between chunks.
class PcmCarry {
  int? byte;
}

/// Seconds of audio in [bytes] of PCM16 mono at [rate].
double pcmSeconds(int bytes, int rate) => bytes / 2 / rate;
