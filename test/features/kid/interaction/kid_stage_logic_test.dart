import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_interaction_picture_search_body.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_letter_trace.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_slot_board.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_stage_widgets.dart';

void main() {
  test('litEndAt: sáng tới hết chữ đang đọc theo mốc giây', () {
    final t = parseWordTimings('[{"word":"Con","start":0},{"word":"thỏ","start":0.5},{"word":"chạy","start":1.2}]');
    expect(litEndAt('Con thỏ chạy.', t, 0.1), 3);
    expect(litEndAt('Con thỏ chạy.', t, 0.6), 7);
    expect(litEndAt('Con thỏ chạy.', t, 5), 12);
    expect(parseWordTimings('không phải json'), isEmpty);
  });

  test('KidSlots: chạm chọn rồi chạm ô; chạm lại thẻ đang chọn vào ô trống đầu; đổi chỗ khi thả vào ô đã có', () {
    final s = KidSlots(3);
    s.tapCard(5);
    expect(s.selected, 5);
    s.tapSlot(2);
    expect(s.slots, [null, null, 5]);
    s.tapCard(6);
    s.tapCard(6);
    expect(s.slots, [6, null, 5]);
    s.place(0, 5); // 5 từ ô 3 sang ô 1, 6 về ô 3
    expect(s.slots, [5, null, 6]);
    s.tapSlot(0); // không chọn thẻ: trả thẻ về kho
    expect(s.slots, [null, null, 6]);
    expect(s.full, isFalse);
  });

  test('kidTraceFollows: nét dọc trong khung chữ đạt, nét ngoài khung thì gợi ý', () {
    const glyph = Rect.fromLTWH(100, 100, 100, 200);
    final inside = [for (var y = 100.0; y <= 300; y += 10) Offset(150, y)];
    final outside = [for (var y = 0.0; y <= 200; y += 10) Offset(10, y)];
    expect(kidTraceFollows([inside], glyph), isTrue);
    expect(kidTraceFollows([outside], glyph), isFalse);
    expect(kidTraceFollows([inside.take(3).toList()], glyph), isFalse);
  });

  testWidgets('KidTapPicture: x,y 0–1 theo khung ảnh thật (giữ tỉ lệ ảnh)', (tester) async {
    Offset? got;
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.light(),
      home: Scaffold(
        body: SizedBox(
          width: 400,
          child: KidTapPicture(url: 'a.png', ratio: 2, maxHeight: 600, onTap: (o) => got = o),
        ),
      ),
    ));
    final box = tester.getRect(find.byType(AspectRatio));
    expect(box.width / box.height, closeTo(2, 0.01));
    await tester.tapAt(box.topLeft + Offset(box.width * 0.25, box.height * 0.75));
    expect(got!.dx, closeTo(0.25, 0.01));
    expect(got!.dy, closeTo(0.75, 0.01));
  });
}
