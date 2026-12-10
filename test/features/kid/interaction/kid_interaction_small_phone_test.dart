import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/features/kid/interaction/kid_fit_box.dart';
import 'package:ai_storytelling_mobile/models/child_interaction_dto.dart';

import 'kid_interaction_test_kit.dart';

/// Phần chơi (cuộn được) của sân khấu: 0 = vừa màn, bé không phải cuộn mới thấy nút trả lời.
double _overflow(WidgetTester tester) => tester
    .state<ScrollableState>(find.ancestor(of: find.byType(KidFitBox), matching: find.byType(Scrollable)).first)
    .position
    .maxScrollExtent;

void main() {
  setUpAll(loadKidFonts);

  // Điện thoại nhỏ để dọc (Android 360x640, iPhone SE) và cỡ thường: nút trả lời không bị dải "Để sau" che.
  for (final size in const [Size(360, 640), Size(375, 667), Size(390, 844)]) {
    for (final type in const ['TrueFalse', 'FollowAction', 'EventOrdering', 'SentenceBuilder', 'Checkpoint']) {
      testWidgets('$type ${size.width.toInt()}x${size.height.toInt()}: phần chơi vừa màn, không cần cuộn', (tester) async {
        await openStage(tester, kidAge67Samples[type]!, fake: FakeActions(), size: size, pictureUrl: 'x');
        expect(tester.takeException(), isNull);
        expect(_overflow(tester), 0);
      });
    }
  }

  // Sau khi sai, dải dưới hiện thêm lời gợi ý và thẻ về chỗ cũ: nút "Nghe lại cảnh" vẫn phải thấy ngay.
  for (final size in const [Size(360, 640), Size(390, 844)]) {
    testWidgets('EventOrdering ${size.width.toInt()}x${size.height.toInt()}: sai thì "Nghe lại cảnh" vẫn trong màn', (tester) async {
      final fake = FakeActions(results: [
        const ListeningAttemptResult(interactionId: 9, matched: false, canRetry: true, replaySceneIndexes: [1],
            feedback: 'Con hãy nhớ lại các bước làm của ba bạn và thử lại nhé.'),
      ]);
      final it = kidAge67Samples['EventOrdering']!;
      await openStage(tester, it, fake: fake, size: size);
      for (final o in it.options) {
        await tapText(tester, o.text);
        await tapText(tester, o.text);
      }
      await tapText(tester, 'Xong');
      expect(find.text('Nghe lại cảnh 2'), findsOneWidget);
      expect(_overflow(tester), 0);
    });
  }
}
