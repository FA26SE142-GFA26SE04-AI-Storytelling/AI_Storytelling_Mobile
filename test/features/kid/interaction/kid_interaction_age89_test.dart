import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/features/kid/interaction/kid_stage_widgets.dart';
import 'package:ai_storytelling_mobile/models/child_interaction_dto.dart';

import 'kid_interaction_test_kit.dart';

const _r = ListeningAttemptResult.new;

const _alternate = ReadingInteraction(
  id: 20, type: 'AlternateReading', maxVoiceRetries: 2, characters: ['Thỏ', 'Gấu'],
  audioUrls: {'match': 'match.mp3'},
  lines: [
    InteractionLine(id: 1, speaker: 'Thỏ', text: 'Chào Gấu', audioUrl: 'l1.mp3'),
    InteractionLine(id: 2, speaker: 'Gấu', text: 'Chào Thỏ', audioUrl: 'l2.mp3'),
    InteractionLine(id: 3, speaker: 'Thỏ', text: 'Đi chơi nhé', audioUrl: 'l3.mp3'),
  ],
);

void main() {
  group('tuổi 8', () {
    testWidgets('AlternateReading: chọn vai → gửi speaker trước, máy đọc lượt kia, mic theo lineId, hết đoạn thì khen',
        (tester) async {
      final audio = FakeAudio();
      final fake = FakeActions(results: [_r(interactionId: 20, speaker: 'Gấu', completed: true)], readResults: [readResult()]);
      await openStage(tester, _alternate, fake: fake, audio: audio);
      await tapText(tester, 'Gấu');
      expect(fake.requests.single, {'speaker': 'Gấu'});
      expect(audio.played, contains('l1.mp3'));
      expect(find.text('ĐỌC TIẾP'), findsNothing);
      await tapText(tester, 'Nói');
      await tapText(tester, 'Dừng');
      expect(fake.lineIds, [2]);
      expect(audio.played, containsAllInOrder(['l1.mp3', 'l3.mp3', 'match.mp3']));
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('AlternateReading mở lại giữa chừng: Backend giữ vai cũ → mic theo vai Backend trả', (tester) async {
      final fake = FakeActions(results: [_r(interactionId: 20, speaker: 'Thỏ', completed: true)], readResults: [readResult()]);
      await openStage(tester, _alternate, fake: fake);
      await tapText(tester, 'Gấu');
      // Vai là Thỏ: lượt đầu (Thỏ) chờ bé đọc.
      await tapText(tester, 'Bỏ qua', first: true);
      await tapText(tester, 'Bỏ qua', first: true);
      expect(fake.reads, isEmpty);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('InferenceQuestion: chưa đúng thì hiện manh mối, chọn lại; đúng thì giải thích', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 21, matched: false, canRetry: true, clueSpans: const [ListeningClueSpan(start: 0, end: 7)],
            feedback: 'Nhìn kỹ lại nhé.'),
        _r(interactionId: 21, matched: true, completed: true, explanation: 'Vì thỏ run và nghe tiếng sói.',
            clueSpans: const [ListeningClueSpan(start: 0, end: 7)]),
      ]);
      await openStage(tester, const ReadingInteraction(
        id: 21, type: 'InferenceQuestion', prompt: 'Vì sao thỏ trốn?', passage: 'Thỏ run khi nghe tiếng sói.',
        maxChoices: 2,
        options: [InteractionOption(id: 1, text: 'Vì sợ sói'), InteractionOption(id: 2, text: 'Vì buồn ngủ')],
      ), fake: fake);
      await tapText(tester, 'Vì buồn ngủ');
      expect(find.byType(KidMarkedText), findsOneWidget);
      expect(find.text('ĐỌC TIẾP'), findsNothing);
      await tapText(tester, 'Vì sợ sói');
      expect(fake.requests, [{'optionId': 2}, {'optionId': 1}]);
      expect(find.text('Vì thỏ run và nghe tiếng sói.'), findsOneWidget);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('CauseEffect: chạm chuyện rồi chạm lí do, kéo thả; xong đọc "Vì… nên…"', (tester) async {
      final audio = FakeAudio();
      final fake = FakeActions(results: [
        _r(interactionId: 22, matched: false, canRetry: true, optionId: 11, feedback: 'Bé thử lại nhé.'),
        _r(interactionId: 22, matched: true, optionId: 11, matchedCauseOptionId: 21),
        _r(interactionId: 22, matched: true, optionId: 12, matchedCauseOptionId: 22, completed: true, feedback: 'Giỏi!',
            chainSentences: const [
              ListeningChainSentence(effectOptionId: 11, text: 'Vì trời mưa nên thỏ ở nhà.', audioUrl: 'c1.mp3'),
              ListeningChainSentence(effectOptionId: 12, text: 'Vì đói nên gấu đi ăn.', audioUrl: 'c2.mp3'),
            ]),
      ]);
      await openStage(tester, const ReadingInteraction(id: 22, type: 'CauseEffect', maxChoices: 2,
        effects: [InteractionCard(id: 11, text: 'Thỏ ở nhà'), InteractionCard(id: 12, text: 'Gấu đi ăn')],
        causes: [InteractionCard(id: 21, text: 'Trời mưa'), InteractionCard(id: 22, text: 'Gấu đói')],
      ), fake: fake, audio: audio);
      await tapText(tester, 'Thỏ ở nhà');
      await tapText(tester, 'Gấu đói');
      expect(fake.requests.last, {'optionId': 11, 'targetOptionId': 22});
      expect(find.text('ĐỌC TIẾP'), findsNothing);
      final from = tester.getCenter(find.text('Trời mưa'));
      final g = await tester.startGesture(from);
      await g.moveBy(const Offset(0, -20));
      await g.moveTo(tester.getCenter(find.text('Thỏ ở nhà')));
      await g.up();
      await settle(tester);
      expect(fake.requests.last, {'optionId': 11, 'targetOptionId': 21});
      await tapText(tester, 'Gấu đói');
      await tapText(tester, 'Gấu đi ăn');
      expect(fake.requests.last, {'optionId': 12, 'targetOptionId': 22});
      expect(find.text('Vì trời mưa nên thỏ ở nhà.'), findsOneWidget);
      expect(audio.played, containsAllInOrder(['c1.mp3', 'c2.mp3']));
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('SceneTitle hết lượt: hiện giải thích; ThoughtBubble: biểu lộ cảm xúc', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 23, matched: false, canRetry: true, feedback: 'Tiêu đề này chỉ nói một chi tiết.'),
        _r(interactionId: 23, matched: false, revealed: true, correctOptionId: 1, explanation: 'Tiêu đề bao quát cả cảnh.'),
      ]);
      await openStage(tester, const ReadingInteraction(id: 23, type: 'SceneTitle', prompt: 'Tên cảnh?', sceneImageUrl: 's.png',
          options: [InteractionOption(id: 1, text: 'Chuyến đi'), InteractionOption(id: 2, text: 'Cái nón'), InteractionOption(id: 3, text: 'Cây')]),
          fake: fake);
      await tapText(tester, 'Cái nón');
      expect(find.text('Tiêu đề này chỉ nói một chi tiết.'), findsOneWidget);
      await tapText(tester, 'Cây');
      expect(find.text('Tiêu đề bao quát cả cảnh.'), findsOneWidget);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);

      final fake2 = FakeActions(results: [_r(interactionId: 24, matched: true, revealEmotion: 'vui', feedback: 'Đúng rồi!')]);
      await openStage(tester, const ReadingInteraction(id: 24, type: 'ThoughtBubble', prompt: 'Thỏ nghĩ gì?',
          options: [InteractionOption(id: 1, text: 'Mình vui quá'), InteractionOption(id: 2, text: 'Mình sợ')]), fake: fake2);
      expect(find.byType(KidThoughtBubble), findsNWidgets(2));
      await tapText(tester, 'Mình vui quá');
      expect(find.text('😊'), findsOneWidget);
    });
  });

  group('tuổi 9', () {
    const trial = ReadingInteraction(
      id: 30, type: 'CharacterTrial', situation: 'Thỏ đi chơi không xin phép mẹ.', allowsFreeAnswer: true, freeAnswerMaxLength: 100,
      instruction: 'Em hãy nghe tình huống rồi chọn nhận định và lý do của mình nhé!',
      verdicts: [InteractionVerdict(code: 'reasonable', label: 'Hợp lý'), InteractionVerdict(code: 'notYet', label: 'Chưa hợp lý')],
      reasons: [InteractionOption(id: 31, text: 'Vì thỏ muốn vui')],
    );

    testWidgets('CharacterTrial: nhận định + lí do → hai mặt, không đúng sai', (tester) async {
      final fake = FakeActions(results: [_r(interactionId: 30, completed: true, positive: 'Thỏ dám khám phá.', limitation: 'Mẹ sẽ lo.')]);
      await openStage(tester, trial, fake: fake);
      expect(find.text('Thỏ đi chơi không xin phép mẹ.'), findsOneWidget);
      await tapText(tester, 'Chưa hợp lý');
      await tapText(tester, 'Vì thỏ muốn vui');
      expect(fake.requests.single, {'verdict': 'notYet', 'reasonOptionId': 31});
      expect(find.text('Thỏ dám khám phá.'), findsOneWidget);
      expect(find.text('Mẹ sẽ lo.'), findsOneWidget);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('CharacterTrial: gõ ý riêng; nói thì lưu ghi âm TRƯỚC rồi gửi freeVoice', (tester) async {
      var fake = FakeActions(results: [_r(interactionId: 30, completed: true, feedback: 'Cảm ơn con đã chia sẻ!')]);
      await openStage(tester, trial, fake: fake);
      await tapText(tester, 'Hợp lý');
      await tester.enterText(find.byType(TextField), 'Vì thỏ thích chơi');
      await tapText(tester, 'Gửi');
      expect(fake.requests.single, {'verdict': 'reasonable', 'freeText': 'Vì thỏ thích chơi'});
      expect(find.text('Cảm ơn con đã chia sẻ!'), findsOneWidget);

      fake = FakeActions(results: [_r(interactionId: 30, completed: true)]);
      await openStage(tester, trial, fake: fake);
      await tapText(tester, 'Hợp lý');
      await tapText(tester, 'Nói');
      await tapText(tester, 'Dừng');
      expect(fake.calls, ['free:fake.wav', 'attempt']);
      expect(fake.requests.single, {'verdict': 'reasonable', 'freeVoice': true});
    });

    testWidgets('FindWrongDetail: chạm câu rồi chọn chi tiết; chọn lại 1 lần; hết lượt tô câu đúng', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 31, matched: false, canRetry: true, sentenceCorrect: false, feedback: 'Nhìn kỹ lại nhé.'),
        _r(interactionId: 31, matched: false, revealed: true, correctSentenceIndex: 1, correctOptionId: 41,
            explanation: 'Trong truyện thỏ đội nón đỏ.'),
      ]);
      await openStage(tester, const ReadingInteraction(id: 31, type: 'FindWrongDetail', prompt: 'Thỏ đi chợ. Thỏ đội nón xanh.',
        retoldSentences: [InteractionRetoldSentence(index: 0, text: 'Thỏ đi chợ.'), InteractionRetoldSentence(index: 1, text: 'Thỏ đội nón xanh.')],
        options: [InteractionOption(id: 41, text: 'nón đỏ'), InteractionOption(id: 42, text: 'nón vàng')],
      ), fake: fake);
      expect(find.text('Thỏ đi chợ. Thỏ đội nón xanh.'), findsNothing); // đầu khung là hướng dẫn, không lặp đoạn kể
      await tapText(tester, 'Thỏ đi chợ.');
      await tapText(tester, 'nón vàng');
      expect(fake.requests.last, {'sentenceIndex': 0, 'optionId': 42});
      await tapText(tester, 'Thỏ đội nón xanh.');
      await tapText(tester, 'nón vàng');
      expect(fake.requests.last, {'sentenceIndex': 1, 'optionId': 42});
      expect(find.text('Trong truyện thỏ đội nón đỏ.'), findsOneWidget);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('RelationshipMap: thả thẻ vào ô nhãn; đường đúng khoá lại, đường chưa hợp thử lại', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 32, matched: false, canRetry: true, edgeResults: const [
          ListeningEdgeResult(edgeIndex: 0, matched: true, explanation: 'Thỏ giúp Gấu qua sông.'),
          ListeningEdgeResult(edgeIndex: 1, matched: false),
        ]),
        _r(interactionId: 32, matched: true, completed: true, edgeResults: const [
          ListeningEdgeResult(edgeIndex: 0, matched: true), ListeningEdgeResult(edgeIndex: 1, matched: true),
        ]),
      ]);
      await openStage(tester, const ReadingInteraction(id: 32, type: 'RelationshipMap', maxChoices: 2,
        nodes: [InteractionActionItem(id: 1, name: 'Thỏ'), InteractionActionItem(id: 2, name: 'Gấu'), InteractionActionItem(id: 3, name: 'Sói')],
        edges: [InteractionMapEdge(index: 0, fromNodeId: 1, toNodeId: 2), InteractionMapEdge(index: 1, fromNodeId: 3, toNodeId: 2)],
        cards: [InteractionOption(id: 51, text: 'giúp đỡ'), InteractionOption(id: 52, text: 'cản trở')],
      ), fake: fake);
      final slots = find.byIcon(Icons.add_rounded);
      await tapText(tester, 'giúp đỡ');
      await tester.tap(slots.first);
      await settle(tester);
      await tapText(tester, 'giúp đỡ');
      await tester.tap(find.byIcon(Icons.add_rounded).first);
      await settle(tester);
      await tapText(tester, 'Xong');
      expect(fake.requests.last, {'placements': [
        {'edgeIndex': 0, 'cardOptionId': 51}, {'edgeIndex': 1, 'cardOptionId': 51},
      ]});
      expect(find.text('Thỏ giúp Gấu qua sông.'), findsOneWidget);
      expect(find.byIcon(Icons.add_rounded), findsOneWidget); // đường 2 trống lại
      await tapText(tester, 'cản trở');
      await tester.tap(find.byIcon(Icons.add_rounded));
      await settle(tester);
      await tapText(tester, 'Xong');
      expect(fake.requests.last, {'placements': [
        {'edgeIndex': 0, 'cardOptionId': 51}, {'edgeIndex': 1, 'cardOptionId': 52},
      ]});
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('StoryEditor: chạm bỏ / giữ câu, gửi keptOptionIds; đúng thì đọc đoạn đã biên tập', (tester) async {
      final audio = FakeAudio();
      final fake = FakeActions(results: [
        _r(interactionId: 33, matched: true, completed: true, modelKeptOptionIds: const [61, 63],
            modelSentenceAudioUrls: const ['s1.mp3', 's3.mp3'],
            explanations: const [ListeningEditorExplanation(optionId: 61, text: 'Câu này nói ai đi đâu.')]),
      ]);
      await openStage(tester, const ReadingInteraction(id: 33, type: 'StoryEditor', keepLimit: 2, editSentences: [
        InteractionOption(id: 61, text: 'Thỏ đi chợ.'), InteractionOption(id: 62, text: 'Trời rất đẹp.'),
        InteractionOption(id: 63, text: 'Thỏ mua cà rốt.'), InteractionOption(id: 64, text: 'Chim hót.'),
      ]), fake: fake, audio: audio);
      expect(find.text('Giữ 4 / 2 câu'), findsOneWidget);
      await tapText(tester, 'Trời rất đẹp.');
      await tapText(tester, 'Chim hót.');
      await tapText(tester, 'Chim hót.'); // khôi phục
      await tapText(tester, 'Chim hót.');
      expect(find.text('Giữ 2 / 2 câu'), findsOneWidget);
      await tapText(tester, 'Xong');
      expect(fake.requests.single, {'keptOptionIds': [61, 63]});
      expect(audio.played, containsAllInOrder(['s1.mp3', 's3.mp3']));
      expect(find.text('Câu này nói ai đi đâu.'), findsOneWidget);
    });

    testWidgets('WhatIf: chọn kết quả → giải thích; câu riêng → cảm ơn', (tester) async {
      var fake = FakeActions(results: [_r(interactionId: 34, completed: true, feedback: 'Vì thỏ không biết đường.')]);
      const it = ReadingInteraction(id: 34, type: 'WhatIf', question: 'Nếu thỏ không nghe lời mẹ thì sao?', allowsFreeAnswer: true,
          outcomes: [InteractionOption(id: 71, text: 'Thỏ bị lạc'), InteractionOption(id: 72, text: 'Thỏ về sớm')]);
      await openStage(tester, it, fake: fake);
      expect(find.text('Nếu thỏ không nghe lời mẹ thì sao?'), findsOneWidget);
      await tapText(tester, 'Thỏ bị lạc');
      expect(fake.requests.single, {'optionId': 71});
      expect(find.text('Vì thỏ không biết đường.'), findsOneWidget);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);

      fake = FakeActions(results: [_r(interactionId: 34, completed: true, feedback: 'Cảm ơn con!')]);
      await openStage(tester, it, fake: fake);
      await tester.enterText(find.byType(TextField), 'Thỏ gặp sói');
      await tapText(tester, 'Gửi');
      expect(fake.requests.single, {'freeText': 'Thỏ gặp sói'});
    });
  });

  group('không tràn chữ (tuổi 8–9)', () {
    for (final size in const [Size(360, 640), Size(390, 844), Size(1024, 1366), Size(844, 390)]) {
      for (final e in kidAge89Samples.entries) {
        testWidgets('${e.key} @ ${size.width.toInt()}x${size.height.toInt()}', (tester) async {
          await openStage(tester, e.value, fake: FakeActions(), size: size);
          expect(tester.takeException(), isNull);
        });
      }
    }
  });

  testWidgets('Bỏ qua giữa chừng (Đọc luân phiên) dừng tiếng và đóng', (tester) async {
    final audio = FakeAudio();
    final opened = await openStage(tester, _alternate, fake: FakeActions(), audio: audio);
    await tapText(tester, 'ĐỂ SAU');
    expect(audio.stops, greaterThan(0));
    expect(opened.popped?.resume, isTrue);
  });
}
