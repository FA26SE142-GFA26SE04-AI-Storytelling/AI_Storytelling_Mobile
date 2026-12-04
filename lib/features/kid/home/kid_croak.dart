// StreamAudioSource của just_audio còn gắn nhãn thử nghiệm, nhưng là cách duy nhất phát bytes trong bộ nhớ trên di động.
// ignore_for_file: experimental_member_use
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

/// Một tiếng: bắt đầu sau [at] giây, giọng trượt từ [from] về [to] Hz trong [len] giây.
class _Note {
  const _Note(this.at, this.from, this.to, this.len);
  final double at, from, to, len;
}

/// Một kiểu kêu: [wob] là độ rung "ồ ồ" (Hz), [tone] là tần số lọc thông thấp (độ sáng).
class _Style {
  const _Style(this.notes, this.wob, this.tone);
  final List<_Note> notes;
  final double wob, tone;
}

/// Đúng 4 kiểu của croak.ts trên web để hai nơi nghe giống nhau.
const _styles = [
  // ộp ộp: hai tiếng ngắn, tiếng sau trầm hơn
  _Style([_Note(0, 230, 130, .15), _Note(.17, 200, 110, .15)], 35, 1100),
  // ộ...ộp: một tiếng trầm, dài, ồ ồ chậm
  _Style([_Note(0, 170, 85, .3)], 26, 900),
  // ộp ộp ộp: ba tiếng nhanh, cao
  _Style([
    _Note(0, 300, 190, .1),
    _Note(.12, 290, 180, .1),
    _Note(.24, 320, 200, .11),
  ], 44, 1500),
  // rì-bịt: tiếng sau vút lên
  _Style([_Note(0, 160, 120, .13), _Note(.16, 150, 260, .16)], 38, 1300),
];

const kCroakCount = 4;
const _rate = 22050;

/// Chọn kiểu kêu ngẫu nhiên, khác kiểu [prev] vừa kêu ([prev] < 0: chưa kêu lần nào).
int pickCroak(int prev, [math.Random? r]) {
  final rnd = r ?? math.Random();
  if (prev < 0) return rnd.nextInt(kCroakCount);
  final i = rnd.nextInt(kCroakCount - 1);
  return i >= prev ? i + 1 : i;
}

final _wavs = List<Uint8List?>.filled(kCroakCount, null);

/// File WAV (mono, 16-bit, 22050 Hz) của kiểu [index]; tổng hợp một lần rồi giữ lại.
Uint8List croakWav(int index) => _wavs[index] ??= _synth(_styles[index]);

Uint8List _synth(_Style s) {
  final end = s.notes.map((n) => n.at + n.len).reduce(math.max);
  final total = (end * _rate).ceil() + 1;
  final mix = Float64List(total);
  final lp = 1 - math.exp(-2 * math.pi * s.tone / _rate);
  for (final n in s.notes) {
    final start = (n.at * _rate).round();
    final count = (n.len * _rate).round();
    var phase = 0.0, y = 0.0;
    for (var k = 0; k < count && start + k < total; k++) {
      final t = k / _rate;
      // Giọng trượt hàm mũ rồi giữ nguyên ở 93% độ dài, như exponentialRampToValueAtTime.
      final freq =
          n.from * math.pow(n.to / n.from, math.min(t / (n.len * .93), 1));
      phase += freq / _rate;
      final saw = 2 * (phase - phase.floorToDouble()) - 1;
      // Rung biên độ 0.2..1, tách khỏi đường bao để không lách cách.
      final am = .6 + .4 * math.sin(2 * math.pi * s.wob * t);
      y += lp * (saw * am - y);
      // Đường bao: lên hàm mũ tới 0.18 trong 20ms rồi tắt hàm mũ về gần 0.
      final g = t < .02
          ? .0001 * math.pow(.18 / .0001, t / .02)
          : .18 * math.pow(.0001 / .18, (t - .02) / (n.len - .02));
      mix[start + k] += y * g;
    }
  }
  final data = ByteData(44 + total * 2);
  void tag(int o, String text) {
    for (var i = 0; i < text.length; i++) {
      data.setUint8(o + i, text.codeUnitAt(i));
    }
  }

  tag(0, 'RIFF');
  data.setUint32(4, 36 + total * 2, Endian.little);
  tag(8, 'WAVEfmt ');
  data
    ..setUint32(16, 16, Endian.little)
    ..setUint16(20, 1, Endian.little) // PCM
    ..setUint16(22, 1, Endian.little) // mono
    ..setUint32(24, _rate, Endian.little)
    ..setUint32(28, _rate * 2, Endian.little)
    ..setUint16(32, 2, Endian.little)
    ..setUint16(34, 16, Endian.little);
  tag(36, 'data');
  data.setUint32(40, total * 2, Endian.little);
  for (var i = 0; i < total; i++) {
    data.setInt16(
      44 + i * 2,
      (mix[i] * 32767).round().clamp(-32768, 32767),
      Endian.little,
    );
  }
  return data.buffer.asUint8List();
}

/// just_audio không đọc được bytes trong bộ nhớ trực tiếp nên trả lại qua nguồn dạng luồng.
class _WavSource extends StreamAudioSource {
  _WavSource(this.bytes);
  final Uint8List bytes;

  @override
  Future<StreamAudioResponse> request([int? start, int? end]) async {
    final from = start ?? 0, to = end ?? bytes.length;
    return StreamAudioResponse(
      sourceLength: bytes.length,
      contentLength: to - from,
      offset: from,
      stream: Stream.value(bytes.sublist(from, to)),
      contentType: 'audio/wav',
    );
  }
}

/// Phát tiếng ếch kêu: giữ một player dùng lại, mọi lỗi âm thanh đều nuốt im.
class KidCroak {
  AudioPlayer? _player;
  int _last = -1;
  bool _disposed = false;

  Future<void> play() async {
    if (_disposed) return;
    try {
      _last = pickCroak(_last);
      final bytes = croakWav(_last);
      final p = _player ??= AudioPlayer();
      // Web không có proxy cho StreamAudioSource nên dùng data URI.
      await p.setAudioSource(
        kIsWeb
            ? AudioSource.uri(Uri.dataFromBytes(bytes, mimeType: 'audio/wav'))
            : _WavSource(bytes),
      );
      unawaited(p.play().catchError((_) {}));
    } catch (_) {
      // Không có âm thanh thì thôi, không làm hỏng màn sảnh.
    }
  }

  void dispose() {
    _disposed = true;
    try {
      _player?.dispose();
    } catch (_) {}
  }
}
