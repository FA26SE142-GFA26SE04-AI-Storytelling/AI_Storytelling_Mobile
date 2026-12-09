import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/models/child_interaction_dto.dart';

import 'kid_interaction_test_kit.dart';

const _r = ListeningAttemptResult.new;

const _puzzle = ReadingInteraction(
  id: 40, type: 'LogicPuzzle', maxChoices: 2, instruction: 'Em hãy đọc dữ kiện rồi chọn đáp án nhé!', prompt: 'Ai ở nhà màu xanh?',
  facts: [
    InteractionFact(id: 1, text: 'Thỏ không ở nhà đỏ.', audioUrl: 'f1.mp3'),
    InteractionFact(id: 2, text: 'Gấu ở nhà vàng.', audioUrl: 'f2.mp3'),
  ],
  options: [InteractionOption(id: 11, text: 'Thỏ'), InteractionOption(id: 12, text: 'Gấu'), InteractionOption(id: 13, text: 'Sóc')],
);

const _compare = ReadingInteraction(
  id: 41, type: 'CompareTable', maxChoices: 2, prompt: 'Thỏ và Gấu giống và khác nhau thế nào?',
  subjects: [InteractionActionItem(id: 1, name: 'Thỏ'), InteractionActionItem(id: 2, name: 'Gấu')],
  compareCards: [
    InteractionOption(id: 21, text: 'Có tai dài'), InteractionOption(id: 22, text: 'Thích mật ong'),
    InteractionOption(id: 23, text: 'Ăn cỏ'), InteractionOption(id: 24, text: 'Biết bơi'),
  ],
);

const _plan = ReadingInteraction(
  id: 42, type: 'ProblemPlan', maxChoices: 2, instruction: 'Em hãy xếp các bước giải quyết nhé!',
  prompt: 'Em làm hỏng đồ chơi của bạn, em sẽ làm gì?', audioUrls: {'prompt': 'p.mp3'},
  planSlots: 4, allowedPlanLengths: [3, 4],
  planCards: [
    InteractionOption(id: 31, text: 'Xin lỗi bạn'), InteractionOption(id: 32, text: 'Tự sửa ngay'), InteractionOption(id: 33, text: 'Nhờ cô giúp'),
    InteractionOption(id: 34, text: 'Bỏ chạy'), InteractionOption(id: 35, text: 'Chờ phép màu'),
  ],
);

const _chain = ReadingInteraction(
  id: 43, type: 'ConsequenceChain', maxChoices: 2, prompt: 'Chuyện gì xảy ra tiếp theo?', chainStart: 'Thỏ chạy quá nhanh', slotCount: 3,
  chainCards: [
    InteractionOption(id: 41, text: 'Thỏ vấp ngã'), InteractionOption(id: 42, text: 'Thỏ khóc'),
    InteractionOption(id: 43, text: 'Mẹ đến dỗ'), InteractionOption(id: 44, text: 'Trời nắng đẹp'),
  ],
);

const _tracks = ReadingInteraction(
  id: 44, type: 'ParallelTracks', maxChoices: 2, prompt: 'Hai bạn gặp nhau thế nào?', meetingSlot: 'meet',
  subjects: [InteractionActionItem(id: 1, name: 'Thỏ'), InteractionActionItem(id: 2, name: 'Gấu')],
  tracks: [
    InteractionTrack(row: 1, subjectOptionId: 1, events: [
      InteractionTrackEvent(position: 1, text: 'Thỏ rời nhà', audioUrl: 'e1.mp3'),
      InteractionTrackEvent(position: 2, slotKey: 'track:1:2'),
    ]),
    InteractionTrack(row: 2, subjectOptionId: 2, events: [
      InteractionTrackEvent(position: 1, slotKey: 'track:2:1'),
      InteractionTrackEvent(position: 2, text: 'Gấu ra cầu', audioUrl: 'e2.mp3'),
    ]),
  ],
  cards: [InteractionOption(id: 51, text: 'Thỏ qua đồi'), InteractionOption(id: 52, text: 'Gấu hái mật'), InteractionOption(id: 53, text: 'Hai bạn gặp nhau')],
);

Map<String, dynamic> _p(int card, String slot) => {'edgeIndex': 0, 'cardOptionId': card, 'slotKey': slot};

/// Chọn thẻ (chạm chữ) rồi chạm ô thả thứ [n] trong các dấu "+" đang hiện.
Future<void> _drop(WidgetTester tester, String card, int n) async {
  await tapText(tester, card);
  final slot = find.byIcon(Icons.add_rounded).at(n);
  await tester.ensureVisible(slot);
  await tester.pump();
  await tester.tap(slot);
  await settle(tester);
}

double _y(WidgetTester tester, String text) => tester.getCenter(find.text(text).first).dy;

void main() {
  group('tuổi 10', () {
    testWidgets('LogicPuzzle: dữ kiện tự đọc; chọn sai thì chọn lại (thẻ đã chọn không chọn nữa); đúng thì giải thích', (tester) async {
      final audio = FakeAudio();
      final fake = FakeActions(results: [
        _r(interactionId: 40, matched: false, canRetry: true, feedback: 'Em thử lại nhé.'),
        _r(interactionId: 40, matched: true, completed: true, usedFactOptionIds: const [1], explanation: 'Vì thỏ không ở nhà đỏ.'),
      ]);
      await openStage(tester, _puzzle, fake: fake, audio: audio);
      expect(audio.played, containsAllInOrder(['f1.mp3', 'f2.mp3']));
      await tapText(tester, 'Gấu');
      await tapText(tester, 'Gấu');
      expect(fake.requests, [{'optionId': 12}]);
      expect(find.text('ĐỌC TIẾP'), findsNothing);
      await tapText(tester, 'Thỏ');
      expect(fake.requests.last, {'optionId': 11});
      expect(find.text('Vì thỏ không ở nhà đỏ.'), findsOneWidget);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('CompareTable: gửi đủ thẻ theo cột; lần 2 giữ thẻ đúng, thẻ chưa đúng về khay', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 41, matched: false, canRetry: true, cardResults: const [
          ListeningCardResult(cardOptionId: 21, matched: true), ListeningCardResult(cardOptionId: 22, matched: true),
          ListeningCardResult(cardOptionId: 23, matched: true), ListeningCardResult(cardOptionId: 24, matched: false),
        ]),
        _r(interactionId: 41, matched: true, completed: true),
      ]);
      await openStage(tester, _compare, fake: fake);
      expect(find.text('Chỉ có ở Thỏ'), findsOneWidget);
      for (final (card, zone) in [('Có tai dài', 'Chỉ có ở Thỏ'), ('Thích mật ong', 'Chỉ có ở Gấu'), ('Ăn cỏ', 'Cả hai'), ('Biết bơi', 'Chỉ có ở Thỏ')]) {
        await tapText(tester, card);
        await tapText(tester, zone);
      }
      await tapText(tester, 'Xong');
      expect(fake.requests.last, {'placements': [
        _p(21, 'column:1'), _p(22, 'column:3'), _p(23, 'column:2'), _p(24, 'column:1'),
      ]});
      expect(find.text('ĐỌC TIẾP'), findsNothing);
      await tapText(tester, 'Có tai dài'); // đã khoá: chạm không làm thẻ rời ô
      await tapText(tester, 'Biết bơi');
      await tapText(tester, 'Chỉ có ở Gấu');
      await tapText(tester, 'Xong');
      expect(fake.requests.last, {'placements': [
        _p(21, 'column:1'), _p(22, 'column:3'), _p(23, 'column:2'), _p(24, 'column:3'),
      ]});
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('CompareTable hết lượt: xếp theo modelPlacements', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 41, matched: false, revealed: true, completed: true, canRetry: false, modelPlacements: const [
          ListeningPlacement(cardOptionId: 21, slotKey: 'column:1'), ListeningPlacement(cardOptionId: 22, slotKey: 'column:3'),
          ListeningPlacement(cardOptionId: 23, slotKey: 'column:2'), ListeningPlacement(cardOptionId: 24, slotKey: 'column:3'),
        ]),
      ]);
      await openStage(tester, _compare, fake: fake);
      for (final card in ['Có tai dài', 'Thích mật ong', 'Ăn cỏ', 'Biết bơi']) {
        await tapText(tester, card);
        await tapText(tester, 'Cả hai');
      }
      await tapText(tester, 'Xong');
      final one = _y(tester, 'Chỉ có ở Thỏ'), both = _y(tester, 'Cả hai'), two = _y(tester, 'Chỉ có ở Gấu');
      expect(_y(tester, 'Có tai dài'), inInclusiveRange(one, both));
      expect(_y(tester, 'Ăn cỏ'), inInclusiveRange(both, two));
      expect(_y(tester, 'Thích mật ong'), greaterThan(two));
      expect(_y(tester, 'Biết bơi'), greaterThan(two));
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('ProblemPlan: xếp liền từ Bước 1; chưa hợp lý thì đánh dấu (không chữ "sai"), đổi thì mất dấu; xong hiện ưu điểm / hạn chế', (tester) async {
      final audio = FakeAudio();
      final fake = FakeActions(results: [
        _r(interactionId: 42, matched: false, canRetry: true, valid: false, firstDivergence: 1, infeasibleOptionIds: const [34]),
        _r(interactionId: 42, matched: true, completed: true, valid: true, planSteps: const [
          ListeningPlanStep(optionId: 31, positive: 'Bạn biết em thật lòng.', limitation: 'Đồ chơi vẫn hỏng.', positiveAudioUrl: 'p1.mp3', limitationAudioUrl: 'l1.mp3'),
          ListeningPlanStep(optionId: 32, positive: 'Đồ chơi được sửa.', limitation: 'Em có thể sửa chưa khéo.', positiveAudioUrl: 'p2.mp3', limitationAudioUrl: 'l2.mp3'),
          ListeningPlanStep(optionId: 33, positive: 'Cô giúp nhanh hơn.', limitation: 'Cô đang bận.', positiveAudioUrl: 'p3.mp3', limitationAudioUrl: 'l3.mp3'),
        ]),
      ]);
      await openStage(tester, _plan, fake: fake, audio: audio);
      expect(find.text('Em làm hỏng đồ chơi của bạn, em sẽ làm gì?'), findsOneWidget); // thẻ Vấn đề ở thân, không lặp ở đầu khung
      expect(find.text('Bước 4'), findsOneWidget);
      for (final c in ['Xin lỗi bạn', 'Tự sửa ngay', 'Bỏ chạy']) {
        await tapText(tester, c);
        await tapText(tester, c);
      }
      await tapText(tester, 'Xong');
      expect(fake.requests.last, {'placements': [_p(31, 'slot:1'), _p(32, 'slot:2'), _p(34, 'slot:3')]});
      expect(find.text('Khó làm được'), findsOneWidget);
      expect(find.text('Xem lại thứ tự'), findsOneWidget);
      expect(find.textContaining('sai'), findsNothing);
      await tapText(tester, 'Bỏ chạy'); // trả thẻ về khay
      expect(find.text('Khó làm được'), findsNothing);
      expect(find.text('Xem lại thứ tự'), findsNothing);
      await tapText(tester, 'Nhờ cô giúp');
      await tapText(tester, 'Nhờ cô giúp');
      await tapText(tester, 'Xong');
      expect(fake.requests.last, {'placements': [_p(31, 'slot:1'), _p(32, 'slot:2'), _p(33, 'slot:3')]});
      expect(find.text('Đồ chơi được sửa.'), findsOneWidget);
      expect(find.text('Cô đang bận.'), findsOneWidget);
      expect(audio.played, containsAllInOrder(['p1.mp3', 'l1.mp3', 'p2.mp3', 'l2.mp3', 'p3.mp3', 'l3.mp3']));
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('ProblemPlan hết lượt: xếp theo modelPlanOptionIds', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 42, matched: false, revealed: true, completed: true, canRetry: false, modelPlanOptionIds: const [32, 31, 33, 35]),
      ]);
      await openStage(tester, _plan, fake: fake);
      for (final c in ['Xin lỗi bạn', 'Tự sửa ngay', 'Nhờ cô giúp']) {
        await tapText(tester, c);
        await tapText(tester, c);
      }
      await tapText(tester, 'Xong');
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
      final ys = [for (final c in ['Tự sửa ngay', 'Xin lỗi bạn', 'Nhờ cô giúp', 'Chờ phép màu', 'Bỏ chạy']) _y(tester, c)];
      expect([...ys]..sort(), ys);
    });

    testWidgets('ConsequenceChain: lần 2 giữ ô đúng (khoá), ô chưa đúng trống lại; xong đọc câu và giải thích thẻ còn lại', (tester) async {
      final audio = FakeAudio();
      final fake = FakeActions(results: [
        _r(interactionId: 43, matched: false, canRetry: true, linkResults: const [
          ListeningSlotResult(slotKey: 'slot:1', cardOptionId: 41, matched: true), ListeningSlotResult(slotKey: 'slot:2', cardOptionId: 44),
          ListeningSlotResult(slotKey: 'slot:3', cardOptionId: 43, matched: true),
        ]),
        _r(interactionId: 43, matched: true, completed: true,
            chainSentences: const [
              ListeningChainSentence(effectOptionId: 42, text: 'Vì thỏ vấp ngã nên thỏ khóc.', audioUrl: 'c1.mp3'),
              ListeningChainSentence(effectOptionId: 43, text: 'Vì thỏ khóc nên mẹ đến dỗ.', audioUrl: 'c2.mp3'),
            ],
            distractorExplanations: const [ListeningEditorExplanation(optionId: 44, text: 'Trời nắng không làm thỏ ngã.', audioUrl: 'd.mp3')]),
      ]);
      await openStage(tester, _chain, fake: fake, audio: audio);
      expect(find.text('Thỏ chạy quá nhanh'), findsOneWidget);
      await _drop(tester, 'Thỏ vấp ngã', 0);
      await _drop(tester, 'Trời nắng đẹp', 0);
      await _drop(tester, 'Mẹ đến dỗ', 0);
      await tapText(tester, 'Xong');
      expect(fake.requests.last, {'placements': [_p(41, 'slot:1'), _p(44, 'slot:2'), _p(43, 'slot:3')]});
      expect(find.byIcon(Icons.add_rounded), findsOneWidget); // chỉ ô 2 trống lại
      await tapText(tester, 'Thỏ vấp ngã'); // ô đã khoá: chạm không gỡ thẻ
      expect(find.byIcon(Icons.add_rounded), findsOneWidget);
      await _drop(tester, 'Thỏ khóc', 0);
      await tapText(tester, 'Xong');
      expect(fake.requests.last, {'placements': [_p(41, 'slot:1'), _p(42, 'slot:2'), _p(43, 'slot:3')]});
      expect(find.text('Vì thỏ khóc nên mẹ đến dỗ.'), findsOneWidget);
      expect(find.text('Vì sao các thẻ còn lại không thuộc chuỗi'), findsOneWidget);
      expect(find.text('Trời nắng không làm thỏ ngã.'), findsOneWidget);
      expect(audio.played, containsAllInOrder(['c1.mp3', 'c2.mp3', 'd.mp3']));
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('ConsequenceChain hết lượt: xếp theo modelPlacements', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 43, matched: false, revealed: true, completed: true, canRetry: false, modelPlacements: const [
          ListeningPlacement(cardOptionId: 41, slotKey: 'slot:1'), ListeningPlacement(cardOptionId: 42, slotKey: 'slot:2'),
          ListeningPlacement(cardOptionId: 43, slotKey: 'slot:3'),
        ]),
      ]);
      await openStage(tester, _chain, fake: fake);
      await _drop(tester, 'Mẹ đến dỗ', 0);
      await _drop(tester, 'Thỏ khóc', 0);
      await _drop(tester, 'Thỏ vấp ngã', 0);
      await tapText(tester, 'Xong');
      expect(_y(tester, 'Thỏ vấp ngã'), lessThan(_y(tester, 'Thỏ khóc')));
      expect(_y(tester, 'Thỏ khóc'), lessThan(_y(tester, 'Mẹ đến dỗ')));
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('ParallelTracks: gửi mọi ô trống + meet; lần 2 giữ ô đúng; xong hiện giải thích và mũi tên giữa hai hàng', (tester) async {
      final audio = FakeAudio();
      final fake = FakeActions(results: [
        _r(interactionId: 44, matched: false, canRetry: true, slotResults: const [
          ListeningSlotResult(slotKey: 'track:1:2', cardOptionId: 51, matched: true),
          ListeningSlotResult(slotKey: 'track:2:1', cardOptionId: 52), ListeningSlotResult(slotKey: 'meet', cardOptionId: 53),
        ]),
        _r(interactionId: 44, matched: true, completed: true, crossExplanation: 'Hai bạn gặp nhau ở cầu.', crossExplanationAudioUrl: 'x.mp3',
            crossLinks: const [ListeningCrossLink(fromRow: 1, toRow: 2)]),
      ]);
      await openStage(tester, _tracks, fake: fake, audio: audio);
      expect(find.text('Điểm gặp nhau'), findsOneWidget);
      await _drop(tester, 'Thỏ qua đồi', 0); // track:1:2
      await _drop(tester, 'Gấu hái mật', 1); // track:2:1 (dấu + còn lại: meet, track:2:1)
      await _drop(tester, 'Hai bạn gặp nhau', 0); // meet
      await tapText(tester, 'Xong');
      expect(fake.requests.last, {'placements': [_p(51, 'track:1:2'), _p(52, 'track:2:1'), _p(53, 'meet')]});
      expect(find.byIcon(Icons.add_rounded), findsNWidgets(2));
      await _drop(tester, 'Hai bạn gặp nhau', 1); // track:2:1
      await _drop(tester, 'Gấu hái mật', 0); // meet
      await tapText(tester, 'Xong');
      expect(fake.requests.last, {'placements': [_p(51, 'track:1:2'), _p(53, 'track:2:1'), _p(52, 'meet')]});
      expect(find.text('Hai bạn gặp nhau ở cầu.'), findsOneWidget);
      expect(find.text('Hàng 1'), findsOneWidget);
      expect(find.text('Hàng 2'), findsOneWidget);
      expect(audio.played, contains('x.mp3'));
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('ParallelTracks hết lượt: điền theo modelPlacements', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 44, matched: false, revealed: true, completed: true, canRetry: false, modelPlacements: const [
          ListeningPlacement(cardOptionId: 53, slotKey: 'track:1:2'), ListeningPlacement(cardOptionId: 51, slotKey: 'track:2:1'),
          ListeningPlacement(cardOptionId: 52, slotKey: 'meet'),
        ]),
      ]);
      await openStage(tester, _tracks, fake: fake, size: const Size(820, 1180));
      await _drop(tester, 'Thỏ qua đồi', 0);
      await _drop(tester, 'Gấu hái mật', 0);
      await _drop(tester, 'Hai bạn gặp nhau', 0);
      await tapText(tester, 'Xong');
      expect(find.byIcon(Icons.add_rounded), findsNothing);
      // Hàng 1: ô điền "Hai bạn gặp nhau", rồi ô gặp nhau "Gấu hái mật", rồi hàng 2: ô điền "Thỏ qua đồi".
      expect(_y(tester, 'Hai bạn gặp nhau'), lessThan(_y(tester, 'Gấu hái mật')));
      expect(_y(tester, 'Gấu hái mật'), lessThan(_y(tester, 'Thỏ qua đồi')));
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });
  });

  group('Bỏ qua dừng tiếng và đóng (tuổi 10)', () {
    for (final it in [_puzzle, _compare, _plan, _chain, _tracks]) {
      testWidgets(it.type, (tester) async {
        final audio = FakeAudio();
        final opened = await openStage(tester, it, fake: FakeActions(), audio: audio);
        await tapText(tester, 'ĐỂ SAU');
        expect(audio.stops, greaterThan(0));
        expect(opened.popped?.resume, isTrue);
      });
    }
  });

  group('không tràn chữ (tuổi 10)', () {
    const long = 'Một câu rất dài để kiểm tra chữ xuống dòng gọn gàng trong thẻ và ô thả của bé';
    final samples = <String, ReadingInteraction>{
      'LogicPuzzle': ReadingInteraction(id: 40, type: 'LogicPuzzle', prompt: long, facts: [
        for (var i = 1; i <= 4; i++) InteractionFact(id: i, text: '$i. $long', audioUrl: 'f.mp3'),
      ], options: [for (var i = 11; i <= 14; i++) InteractionOption(id: i, text: long)]),
      'CompareTable': ReadingInteraction(id: 41, type: 'CompareTable', prompt: long,
          subjects: const [InteractionActionItem(id: 1, name: 'Thỏ Trắng Nhỏ Xinh'), InteractionActionItem(id: 2, name: 'Gấu Nâu Khổng Lồ')],
          compareCards: [for (var i = 21; i <= 28; i++) InteractionOption(id: i, text: long, audioUrl: 'c.mp3')]),
      'ProblemPlan': ReadingInteraction(id: 42, type: 'ProblemPlan', instruction: long, prompt: long, planSlots: 4, allowedPlanLengths: const [3, 4],
          planCards: [for (var i = 31; i <= 36; i++) InteractionOption(id: i, text: long)]),
      'ConsequenceChain': ReadingInteraction(id: 43, type: 'ConsequenceChain', prompt: long, chainStart: long, slotCount: 3,
          chainCards: [for (var i = 41; i <= 45; i++) InteractionOption(id: i, text: long)]),
      'ParallelTracks': ReadingInteraction(id: 44, type: 'ParallelTracks', prompt: long, meetingSlot: 'meet',
          subjects: const [InteractionActionItem(id: 1, name: 'Thỏ Trắng Nhỏ Xinh'), InteractionActionItem(id: 2, name: 'Gấu Nâu Khổng Lồ')],
          tracks: [
            for (final r in [1, 2])
              InteractionTrack(row: r, subjectOptionId: r, events: [
                InteractionTrackEvent(position: 1, text: long, audioUrl: 'e.mp3'),
                InteractionTrackEvent(position: 2, slotKey: 'track:$r:2'),
                InteractionTrackEvent(position: 3, text: long),
                InteractionTrackEvent(position: 4, slotKey: 'track:$r:4'),
              ]),
          ],
          cards: [for (var i = 51; i <= 55; i++) InteractionOption(id: i, text: long)]),
    };
    for (final size in const [Size(360, 640), Size(390, 844), Size(1024, 1366), Size(844, 390)]) {
      for (final e in samples.entries) {
        testWidgets('${e.key} @ ${size.width.toInt()}x${size.height.toInt()}', (tester) async {
          await openStage(tester, e.value, fake: FakeActions(), size: size);
          expect(tester.takeException(), isNull);
        });
      }
    }
  });
}
