import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/widgets/kid_panel.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_interaction_feedback_bar.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_stage_widgets.dart';
import 'package:ai_storytelling_mobile/models/child_interaction_dto.dart';

import 'kid_interaction_test_kit.dart';

const _r = ListeningAttemptResult.new;
const _landscape = Size(844, 390);
const _portrait = Size(390, 844);

const _checkpoint = ReadingInteraction(
  id: 1, type: 'Checkpoint', kind: 'Literal', prompt: 'Ai đang khóc thật to ở bên bờ sông?',
  options: [InteractionOption(id: 1, text: 'Thỏ'), InteractionOption(id: 2, text: 'Gấu'), InteractionOption(id: 3, text: 'Mèo')],
);

void main() {
  group('xoay ngang (844x390): sân khấu vừa khung, phản hồi ở cột phải', () {
    final samples = <String, ReadingInteraction>{
      'Checkpoint': _checkpoint,
      'TrueFalse': const ReadingInteraction(id: 7, type: 'TrueFalse', statements: [InteractionCard(id: 1, text: 'Thỏ đội chiếc nón xanh')]),
      'PictureSearch': const ReadingInteraction(id: 6, type: 'PictureSearch', prompt: 'Tìm cái nón đỏ', searchTarget: 'cái nón đỏ'),
      'EventOrdering': const ReadingInteraction(id: 9, type: 'EventOrdering', options: [
        InteractionOption(id: 1, text: 'Thỏ ra khỏi nhà', imageUrl: 'a'),
        InteractionOption(id: 2, text: 'Thỏ gặp Gấu', imageUrl: 'b'),
        InteractionOption(id: 3, text: 'Hai bạn về nhà', imageUrl: 'c')]),
      'CompareTable': const ReadingInteraction(id: 41, type: 'CompareTable', prompt: 'So sánh hai bạn',
          subjects: [InteractionActionItem(id: 1, name: 'Thỏ'), InteractionActionItem(id: 2, name: 'Gấu')],
          compareCards: [InteractionOption(id: 21, text: 'Biết nhảy'), InteractionOption(id: 22, text: 'Biết leo')]),
    };
    for (final e in samples.entries) {
      testWidgets('${e.key}: không tràn, nút chính nằm cột phải', (tester) async {
        await openStage(tester, e.value, fake: FakeActions(), size: _landscape, pictureUrl: 'x');
        expect(tester.takeException(), isNull);
        // Nút chính (Để sau, hoặc Đọc tiếp nếu loại này tự xong) nằm trong cột phải, không tràn khỏi khung.
        final button = tester.getRect(find.descendant(of: find.byType(KidInteractionFeedbackBar), matching: find.byType(KidBtn3D)));
        expect(button.left, greaterThan(_landscape.width - 250)); // cột phải rộng 180-240
        expect(button.bottom, lessThanOrEqualTo(_landscape.height));
        expect(button.width, greaterThan(100));
      });
    }

    testWidgets('Checkpoint: tranh + đáp án đầu tiên nằm trong khung nhìn, không cần cuộn', (tester) async {
      await openStage(tester, _checkpoint, fake: FakeActions(), size: _landscape, pictureUrl: 'x');
      final screen = Offset.zero & _landscape;
      final picture = tester.getRect(find.byType(KidStagePicture));
      expect(screen.contains(picture.topLeft) && screen.contains(picture.bottomRight - const Offset(1, 1)), isTrue, reason: '$picture');
      final first = tester.getRect(find.text('Mèo')); // id 1 xáo theo web: Mèo, Thỏ, Gấu
      expect(first.bottom, lessThanOrEqualTo(_landscape.height));
      expect(first.top, greaterThan(0));
    });
  });

  testWidgets('dọc (390x844): bố cục cũ, dải dưới ngang', (tester) async {
    await openStage(tester, _checkpoint, fake: FakeActions(), size: _portrait);
    final skip = tester.getRect(find.text('ĐỂ SAU'));
    expect(skip.center.dy, greaterThan(_portrait.height - 120));
    expect(skip.width, greaterThan(60));
    expect(skip.center.dx, closeTo(_portrait.width / 2, 40));
  });

  testWidgets('xoay giữa chừng khi đã trả lời: ghi chú + Đọc tiếp còn, hẹn giờ không chạy lại, chỉ pop một lần', (tester) async {
    final fake = FakeActions(results: [_r(interactionId: 1, matched: true, feedback: 'Giỏi quá!')]);
    final opened = await openStage(tester, _checkpoint, fake: fake, size: _portrait);
    await tapText(tester, 'Thỏ');
    expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 2000));
    tester.view.physicalSize = _landscape;
    await settle(tester);
    expect(tester.takeException(), isNull);
    expect(find.text('Giỏi quá!'), findsOneWidget);
    expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    expect(tester.getRect(find.text('ĐỌC TIẾP')).left, greaterThan(_landscape.width - 250));
    expect(opened.closed, isFalse);
    // Nhịp chờ 4 giây tính từ lúc xong (không tính lại khi xoay): còn ~1 giây nữa là tự đóng.
    await tester.pump(const Duration(milliseconds: 1500));
    await settle(tester);
    expect(opened.popped?.resume, isTrue);
    await tester.pump(const Duration(seconds: 6));
    expect(tester.takeException(), isNull);
  });

  testWidgets('xoay ngang rồi dọc giữa chừng: trạng thái thân (câu TrueFalse đang ở) được giữ', (tester) async {
    final fake = FakeActions(results: [_r(interactionId: 7, matched: true, completed: false)]);
    await openStage(tester, const ReadingInteraction(id: 7, type: 'TrueFalse', statements: [
      InteractionCard(id: 71, text: 'Câu một'), InteractionCard(id: 72, text: 'Câu hai'),
    ]), fake: fake, size: _portrait);
    await tester.tap(find.byIcon(Icons.check_rounded));
    await settle(tester);
    await tester.tap(find.text('Câu tiếp'));
    await settle(tester);
    expect(find.text('Câu hai'), findsOneWidget);
    tester.view.physicalSize = _landscape;
    await settle(tester);
    expect(find.text('Câu hai'), findsOneWidget);
    tester.view.physicalSize = _portrait;
    await settle(tester);
    expect(find.text('Câu hai'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
