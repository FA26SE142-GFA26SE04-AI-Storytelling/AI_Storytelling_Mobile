import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/features/kid/home/kid_croak.dart';

void main() {
  test('pickCroak: không lặp kiểu vừa phát, có đủ ≥ 3 kiểu', () {
    expect(kCroakCount, greaterThanOrEqualTo(3));
    final r = math.Random(7);
    final seen = <int>{};
    var prev = -1;
    for (var i = 0; i < 300; i++) {
      final next = pickCroak(prev, r);
      expect(next, inInclusiveRange(0, kCroakCount - 1));
      if (prev >= 0) expect(next, isNot(prev));
      seen.add(next);
      prev = next;
    }
    expect(seen.length, kCroakCount);
  });

  test('croakWav: WAV hợp lệ, độ dài khớp header và có tiếng', () {
    for (var i = 0; i < kCroakCount; i++) {
      final b = croakWav(i);
      expect(String.fromCharCodes(b.sublist(0, 4)), 'RIFF');
      expect(String.fromCharCodes(b.sublist(8, 12)), 'WAVE');
      final bd = b.buffer.asByteData(b.offsetInBytes);
      final dataLen = bd.getUint32(40, Endian.little);
      expect(b.length, 44 + dataLen);
      expect(bd.getUint32(4, Endian.little), b.length - 8);
      // Mỗi kiểu dài khoảng 0.25–0.4 giây ở 22050 Hz.
      final secs = dataLen / 2 / 22050;
      expect(secs, inInclusiveRange(0.25, 0.4));
      var peak = 0;
      for (var k = 44; k < b.length; k += 2) {
        peak = math.max(peak, bd.getInt16(k, Endian.little).abs());
      }
      expect(peak, greaterThan(500));
      expect(identical(croakWav(i), b), isTrue);
    }
  });
}
