import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_fit_box.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_interaction_picture_search_body.dart';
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
      testWidgets('${e.key}: không tràn, nút X (Để sau) ở góc trên phải trong khung', (tester) async {
        await openStage(tester, e.value, fake: FakeActions(), size: _landscape, pictureUrl: 'x');
        expect(tester.takeException(), isNull);
        // Loại tự xong ngay (Tìm tranh khi không có tranh) thì X đã đổi thành Đọc tiếp, cùng chỗ.
        final x = find.byTooltip('Để sau');
        final skip = tester.getRect(x.evaluate().isNotEmpty ? x : find.text('Đọc tiếp'));
        expect(skip.right, lessThanOrEqualTo(_landscape.width));
        expect(skip.top, greaterThanOrEqualTo(0));
        expect(skip.left, greaterThan(_landscape.width - 200));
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

  testWidgets('dọc (390x844): không chia màn; trả lời xong thì lời khen ở bong bóng, X đổi thành Đọc tiếp ở góc trên', (tester) async {
    final fake = FakeActions(results: [_r(interactionId: 1, matched: true, feedback: 'Giỏi quá!')]);
    await openStage(tester, _checkpoint, fake: fake, size: _portrait);
    expect(find.byTooltip('Để sau'), findsOneWidget);
    await tapText(tester, 'Thỏ');
    expect(find.byTooltip('Để sau'), findsNothing);
    final next = tester.getRect(find.text('Đọc tiếp'));
    expect(next.center.dy, lessThan(120));
    expect(next.right, lessThanOrEqualTo(_portrait.width));
    // Lời khen thay câu hỏi, nằm trên phần chơi.
    expect(find.text('Giỏi quá!'), findsOneWidget);
    expect(tester.getRect(find.text('Giỏi quá!')).bottom, lessThan(tester.getRect(find.text('Thỏ')).top));
  });

  testWidgets('xoay giữa chừng khi đã trả lời: ghi chú + Đọc tiếp còn, hẹn giờ không chạy lại, chỉ pop một lần', (tester) async {
    final fake = FakeActions(results: [_r(interactionId: 1, matched: true, feedback: 'Giỏi quá!')]);
    final opened = await openStage(tester, _checkpoint, fake: fake, size: _portrait);
    await tapText(tester, 'Thỏ');
    expect(find.text('Đọc tiếp'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 2000));
    tester.view.physicalSize = _landscape;
    await settle(tester);
    expect(tester.takeException(), isNull);
    expect(find.text('Giỏi quá!'), findsOneWidget);
    expect(find.text('Đọc tiếp'), findsOneWidget);
    expect(tester.getRect(find.text('Đọc tiếp')).left, greaterThan(_landscape.width - 250));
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

  group('xoay ngang: thu phần chơi vừa khung (KidFitBox), không bắt bé cuộn', () {
    setUpAll(loadKidFonts); // font thật như máy thật; mặc định test dùng Ahem (chữ rộng hơn nhiều)

    final all = <String, ReadingInteraction>{
      ...kidAge67Samples,
      ...kidAge89Samples,
      ...kidAge10SamplesWith('Thỏ nhờ gấu mang giỏ nấm'),
      'PicturePrediction': const ReadingInteraction(id: 2, type: 'PicturePrediction', prompt: 'Chuyện gì sẽ xảy ra tiếp theo?', options: [
        InteractionOption(id: 1, text: 'A', imageUrl: 'a'), InteractionOption(id: 2, text: 'B', imageUrl: 'b'), InteractionOption(id: 3, text: 'C', imageUrl: 'c')]),
      'FillBlank': const ReadingInteraction(id: 3, type: 'FillBlank', prompt: 'Điền chữ', maskedSentence: 'Con _ chạy nhanh', hint: 'gợi ý'),
    };
    // Nội dung quá nhiều so với 390px: thu tới 0.75 (chữ còn ~15px) vẫn chưa vừa nên phải cuộn.
    const stillScrolls = {'RelationshipMap', 'WhatIf', 'LogicPuzzle', 'CompareTable', 'ParallelTracks'};

    test('đủ 26 loại', () => expect(all.length, 26));

    for (final e in all.entries) {
      testWidgets('${e.key} @ 844x390', (tester) async {
        await openStage(tester, e.value, fake: FakeActions(), size: _landscape, pictureUrl: 'x');
        expect(tester.takeException(), isNull);
        final box = tester.renderObject<RenderKidFitBox>(find.byType(KidFitBox));
        final scroll = tester.state<ScrollableState>(find.byType(Scrollable).first).position.maxScrollExtent;
        expect(box.scale, greaterThanOrEqualTo(0.75));
        if (stillScrolls.contains(e.key)) {
          expect(box.scale, 0.75); // đã thu hết mức cho phép mới phải cuộn
        } else {
          expect(scroll, 0, reason: '${e.key} scale=${box.scale}');
        }
      });
    }

    testWidgets('chạm tranh khi bị thu nhỏ vẫn ra toạ độ 0–1 đúng', (tester) async {
      Offset? got;
      await tester.pumpWidget(MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: SizedBox(
            width: 400,
            child: SingleChildScrollView(
              child: KidFitBox(maxHeight: 160, child: KidTapPicture(url: 'a.png', ratio: 2, maxHeight: 600, onTap: (o) => got = o)),
            ),
          ),
        ),
      ));
      expect(tester.renderObject<RenderKidFitBox>(find.byType(KidFitBox)).scale, closeTo(0.8, 0.01));
      final ar = find.byType(AspectRatio);
      final r = Rect.fromPoints(tester.getTopLeft(ar), tester.getBottomRight(ar)); // theo toạ độ màn hình (đã thu)
      expect(r.width, lessThan(tester.getSize(ar).width)); // vẽ nhỏ hơn kích thước bố trí
      await tester.tapAt(r.topLeft + Offset(r.width * 0.25, r.height * 0.75));
      expect(got!.dx, closeTo(0.25, 0.01));
      expect(got!.dy, closeTo(0.75, 0.01));
    });

    testWidgets('EventOrdering: kéo thẻ vào ô khi bị thu nhỏ vẫn thả đúng', (tester) async {
      final fake = FakeActions(results: [_r(interactionId: 9, matched: true)]);
      await openStage(tester, ReadingInteraction(id: 9, type: 'EventOrdering', options: [
        for (var i = 1; i <= 5; i++) InteractionOption(id: i, text: 'Sự kiện số $i xảy ra', imageUrl: 'p$i'),
      ]), fake: fake, size: _landscape);
      final box = tester.renderObject<RenderKidFitBox>(find.byType(KidFitBox));
      expect(box.scale, lessThan(1)); // đang bị thu
      final empty = find.byIcon(Icons.add_rounded);
      final before = empty.evaluate().length;
      expect(before, 5);
      final from = tester.getCenter(find.text('Sự kiện số 3 xảy ra'));
      final to = tester.getCenter(empty.first);
      final g = await tester.startGesture(from);
      await g.moveTo(from + (to - from) / 2);
      await g.moveTo(to);
      await g.up();
      await settle(tester);
      expect(empty.evaluate().length, before - 1);
      // Ô đầu tiên giờ chứa thẻ vừa thả (vị trí theo phép thu).
      expect(find.byIcon(Icons.add_rounded).evaluate().length, 4);
    });
  });
}
