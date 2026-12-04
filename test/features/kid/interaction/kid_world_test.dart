import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_world.dart';
import 'package:ai_storytelling_mobile/models/child_interaction_dto.dart';

import 'kid_interaction_test_kit.dart';

Widget _host(Widget child, {bool disableAnimations = false}) => MaterialApp(
  theme: AppTheme.light(),
  builder: (context, c) => MediaQuery(
    data: MediaQuery.of(context).copyWith(disableAnimations: disableAnimations),
    child: c!,
  ),
  home: Scaffold(body: Stack(fit: StackFit.expand, children: [child])),
);

final _inside = find.descendant(of: find.byType(KidWorldReward), matching: find.byType(Container));

void main() {
  test('mọi loại trong switch của màn đều có thế giới (chia như web)', () {
    final src = File('lib/features/kid/interaction/kid_interaction_screen.dart').readAsStringSync();
    final body = src.substring(src.indexOf('Widget _body()'), src.indexOf('_ => const SizedBox.shrink()'));
    final types = RegExp(r"'([A-Za-z]+)'").allMatches(body).map((m) => m.group(1)!).toSet();
    expect(types, hasLength(26));
    expect([for (final t in types) if (kidWorldOf(t) == null) t], isEmpty);
    int count(KidWorld w) => types.where((t) => kidWorldOf(t) == w).length;
    expect([count(KidWorld.pond), count(KidWorld.detective), count(KidWorld.stage)], [10, 11, 5]);
    expect(kidWorldOf('Khong-co'), isNull);
  });

  group('KidWorldBadge', () {
    for (final (w, label) in [
      (KidWorld.pond, 'Câu cá'),
      (KidWorld.detective, 'Thám tử nhí'),
      (KidWorld.stage, 'Sân khấu'),
    ]) {
      testWidgets('$w hiện nhãn "$label"', (tester) async {
        await tester.pumpWidget(_host(Center(child: KidWorldBadge(world: w))));
        expect(find.text(label), findsOneWidget);
        expect(find.byIcon(w.icon), findsOneWidget);
      });
    }
  });

  group('KidWorldReward', () {
    for (final w in KidWorld.values) {
      testWidgets('$w: hiện rồi tự mờ; tắt hoạt ảnh thì không hiện', (tester) async {
        await tester.pumpWidget(_host(KidWorldReward(world: w)));
        await settle(tester); // 0,8s
        await tester.pump(const Duration(milliseconds: 400));
        expect(_inside, findsWidgets);
        await tester.pump(const Duration(milliseconds: 1500));
        expect(_inside, findsNothing);

        await tester.pumpWidget(_host(KidWorldReward(world: w), disableAnimations: true));
        await tester.pump(const Duration(milliseconds: 400));
        expect(_inside, findsNothing);
      });
    }

    testWidgets('vụ án: con dấu ĐÃ TÌM RA!', (tester) async {
      await tester.pumpWidget(_host(const KidWorldReward(world: KidWorld.detective)));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.text('ĐÃ TÌM RA!'), findsOneWidget);
      await tester.pump(const Duration(milliseconds: 1500));
      await tester.pumpWidget(_host(const KidWorldReward(world: KidWorld.detective), disableAnimations: true));
      expect(find.text('ĐÃ TÌM RA!'), findsNothing);
    });
  });

  group('màn tương tác theo thế giới', () {
    const samples = {
      'Checkpoint': (KidWorld.pond, 'Câu cá'),
      'InferenceQuestion': (KidWorld.detective, 'Thám tử nhí'),
      'RolePlay': (KidWorld.stage, 'Sân khấu'),
    };
    for (final size in const [Size(360, 640), Size(390, 844), Size(1024, 768)]) {
      for (final e in samples.entries) {
        testWidgets('${e.key} @ ${size.width.toInt()}x${size.height.toInt()}: có huy hiệu, không tràn', (tester) async {
          await openStage(tester, ReadingInteraction(
            id: 1, type: e.key, prompt: 'Ai đang khóc thật to ở bên bờ sông vào buổi chiều hôm ấy?',
            modelSentence: 'Chào bạn', maxVoiceRetries: 2,
            options: const [InteractionOption(id: 1, text: 'Thỏ'), InteractionOption(id: 2, text: 'Gấu')],
          ), fake: FakeActions(), size: size);
          expect(find.text(e.value.$2), findsOneWidget);
          expect(tester.takeException(), isNull);
        });
      }
    }

    testWidgets('làm đúng: hiện thưởng một lần (vụ án: con dấu)', (tester) async {
      final fake = FakeActions(results: [
        const ListeningAttemptResult(interactionId: 1, matched: true, feedback: 'Giỏi quá!'),
      ]);
      await openStage(tester, const ReadingInteraction(
        id: 1, type: 'InferenceQuestion', prompt: 'Vì sao?',
        options: [InteractionOption(id: 1, text: 'Vì sợ')],
      ), fake: fake);
      expect(find.text('ĐÃ TÌM RA!'), findsNothing);
      await tapText(tester, 'Vì sợ');
      expect(find.text('ĐÃ TÌM RA!'), findsOneWidget);
      await tester.pump(const Duration(seconds: 2));
      expect(find.text('ĐÃ TÌM RA!'), findsNothing);
    });
  });
}
