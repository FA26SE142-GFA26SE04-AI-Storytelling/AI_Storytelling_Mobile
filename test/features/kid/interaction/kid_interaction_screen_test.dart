import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/network/api_exception.dart';
import 'package:ai_storytelling_mobile/models/child_interaction_dto.dart';

import 'kid_interaction_test_kit.dart';

const _r = ListeningAttemptResult.new;

void main() {
  group('khung sân khấu', () {
    testWidgets('mở: tự đọc câu hỏi + đáp án; Để sau dừng tiếng và đóng (resume)', (tester) async {
      final audio = FakeAudio();
      final opened = await openStage(tester, const ReadingInteraction(
        id: 1, type: 'Checkpoint', prompt: 'Ai đang khóc?',
        audioUrls: {'prompt': 'p.mp3'},
        options: [InteractionOption(id: 1, text: 'Thỏ', audioUrl: 'o1.mp3')],
      ), fake: FakeActions(), audio: audio);
      expect(audio.played, ['p.mp3', 'o1.mp3']);
      expect(find.text('Ai đang khóc?'), findsOneWidget);
      await tapText(tester, 'ĐỂ SAU');
      expect(audio.stops, greaterThan(0));
      expect(opened.popped?.resume, isTrue);
    });

    testWidgets('nút đóng (X) và nút Back dừng tiếng và đóng KHÔNG tự đọc tiếp (resume: false, như web)', (tester) async {
      final audio = FakeAudio();
      var opened = await openStage(tester, const ReadingInteraction(id: 1, type: 'Checkpoint'),
          fake: FakeActions(), audio: audio);
      await tester.tap(find.byTooltip('Đóng'));
      await settle(tester);
      expect(opened.popped?.resume, isFalse);
      expect(audio.stops, 1);

      opened = await openStage(tester, const ReadingInteraction(id: 1, type: 'Checkpoint'),
          fake: FakeActions(), audio: audio);
      await tester.binding.handlePopRoute();
      await settle(tester);
      expect(opened.popped?.resume, isFalse);
      expect(audio.stops, 2);
    });

    testWidgets('đóng bằng X giữa lúc đang đọc câu hỏi thì tiếng dừng', (tester) async {
      final audio = FakeAudio(completeAll: false);
      final opened = await openStage(tester, const ReadingInteraction(
        id: 1, type: 'Checkpoint', prompt: 'Ai đang khóc?', audioUrls: {'prompt': 'p.mp3'},
        options: [InteractionOption(id: 1, text: 'Thỏ', audioUrl: 'o1.mp3')],
      ), fake: FakeActions(), audio: audio);
      expect(audio.played, ['p.mp3', 'o1.mp3']);
      await tester.tap(find.byTooltip('Đóng'));
      await settle(tester);
      expect(audio.stops, 1);
      expect(opened.closed, isTrue);
      expect(opened.popped?.resume, isFalse);
    });

    testWidgets('đóng bằng X khi đã xong và hẹn giờ tự đọc tiếp đang chạy: chỉ pop một lần', (tester) async {
      final fake = FakeActions(results: [_r(interactionId: 1, matched: true, feedback: 'Giỏi!')]);
      final opened = await openStage(tester, const ReadingInteraction(
        id: 1, type: 'Checkpoint', options: [InteractionOption(id: 7, text: 'Mèo')],
      ), fake: fake);
      await tapText(tester, 'Mèo');
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
      await tester.tap(find.byTooltip('Đóng'));
      await settle(tester);
      await tester.pump(const Duration(seconds: 6)); // quá hạn hẹn giờ
      expect(tester.takeException(), isNull);
      expect(opened.popped?.resume, isFalse);
    });

    testWidgets('mở lại cùng câu: thứ tự đáp án (xáo theo id như web) giữ nguyên, tiếng đọc khớp màn hình', (tester) async {
      const it = ReadingInteraction(
        id: 1, type: 'Checkpoint', prompt: 'Ai?', audioUrls: {'prompt': 'p.mp3'},
        options: [
          InteractionOption(id: 10, text: 'A0', audioUrl: 'a0.mp3'),
          InteractionOption(id: 11, text: 'A1', audioUrl: 'a1.mp3'),
          InteractionOption(id: 12, text: 'A2', audioUrl: 'a2.mp3'),
        ],
      );
      Future<List<double>> open() async {
        final audio = FakeAudio();
        await openStage(tester, it, fake: FakeActions(), audio: audio);
        expect(audio.played, ['p.mp3', 'a2.mp3', 'a0.mp3', 'a1.mp3']); // web: seed 1 -> [2,0,1]
        return [for (final t in ['A2', 'A0', 'A1']) tester.getTopLeft(find.text(t)).dy];
      }
      final first = await open();
      expect(first[0] < first[1] && first[1] < first[2], isTrue);
      expect(await open(), first);
    });

    testWidgets('lỗi mạng: không crash, hiện toast, chọn lại được', (tester) async {
      final fake = FakeActions(results: [_r(interactionId: 1, matched: true, feedback: 'Giỏi!')])
        ..failWith = Exception('net');
      await openStage(tester, const ReadingInteraction(
        id: 1, type: 'Checkpoint', options: [InteractionOption(id: 7, text: 'Mèo')],
      ), fake: fake);
      await tapText(tester, 'Mèo');
      expect(tester.takeException(), isNull);
      expect(find.textContaining('máy chưa gửi được'), findsOneWidget);
      await tapText(tester, 'Mèo');
      expect(fake.requests, [{'optionId': 7}, {'optionId': 7}]);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });
  });

  group('tuổi 6', () {
    testWidgets('Checkpoint Literal: tranh + chọn lại 1 lần, rồi lộ đáp án; không có chữ "sai"', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 1, matched: false, canRetry: true, feedback: 'Bé nhìn lại tranh nhé.'),
        _r(interactionId: 1, matched: false, revealed: true, correctOptionId: 3, feedback: 'Bạn Thỏ khóc đó.'),
      ]);
      await openStage(tester, const ReadingInteraction(
        id: 1, type: 'Checkpoint', kind: 'Literal', maxChoices: 2, prompt: 'Ai đang khóc?',
        options: [
          InteractionOption(id: 1, text: 'Mèo', imageUrl: 'a.png'),
          InteractionOption(id: 2, text: 'Chó', imageUrl: 'b.png'),
          InteractionOption(id: 3, text: 'Thỏ', imageUrl: 'c.png'),
        ],
      ), fake: fake, pictureUrl: 'scene.png');
      await tapText(tester, 'Chó');
      expect(fake.requests.last, {'optionId': 2});
      expect(find.text('Bé nhìn lại tranh nhé.'), findsOneWidget);
      expect(find.text('ĐỌC TIẾP'), findsNothing);
      // Thẻ đã chọn bị khoá: chạm lại không gửi.
      await tapText(tester, 'Chó');
      expect(fake.requests, hasLength(1));
      await tapText(tester, 'Mèo');
      expect(fake.requests.last, {'optionId': 1});
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
      expect(find.textContaining('sai'), findsNothing);
      expect(find.byIcon(Icons.cancel_rounded), findsNothing);
    });

    testWidgets('PicturePrediction tuổi 6 không chấm: sao + Đọc tiếp', (tester) async {
      final fake = FakeActions(results: [_r(interactionId: 2, feedback: 'Mình cùng nghe tiếp nhé!')]);
      await openStage(tester, const ReadingInteraction(
        id: 2, type: 'PicturePrediction', graded: false, prompt: 'Chuyện gì xảy ra tiếp?',
        options: [InteractionOption(id: 10, text: 'Ngủ'), InteractionOption(id: 20, text: 'Chạy')],
      ), fake: fake);
      await tapText(tester, 'Chạy');
      expect(fake.requests.last, {'optionId': 20});
      expect(find.byIcon(Icons.star_rounded), findsWidgets);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('RolePlay tuổi 6: mic chấm mềm, đọc lại khi chưa rõ, rồi gửi attempt rỗng', (tester) async {
      final fake = FakeActions(
        results: [_r(interactionId: 3, feedback: 'Em nói hay quá!')],
        readResults: [readResult(retry: 1), readResult()],
      );
      final recorder = FakeRecorder();
      await openStage(tester, const ReadingInteraction(
        id: 3, type: 'RolePlay', maxVoiceRetries: 2, characterName: 'Thỏ', modelSentence: 'Chào bạn',
        modelAudioUrl: 'm.mp3', instruction: 'Em hãy nghe mẫu rồi nói theo câu này nhé!',
      ), fake: fake, recorder: recorder);
      await tapText(tester, 'Nói');
      await tapText(tester, 'Dừng');
      expect(fake.reads, ['fake.wav']);
      expect(find.text('Mình nghe chưa rõ, mình đọc lại nhé.'), findsOneWidget);
      expect(fake.calls, isEmpty);
      await tapText(tester, 'Nói lại');
      await tapText(tester, 'Dừng');
      expect(fake.reads, hasLength(2));
      expect(fake.requests, [<String, dynamic>{}]);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('RolePlay truyện cũ (không có maxVoiceRetries): "Em nói xong rồi"', (tester) async {
      final fake = FakeActions(results: [_r(interactionId: 3)]);
      await openStage(tester, const ReadingInteraction(id: 3, type: 'RolePlay', modelSentence: 'Chào'), fake: fake);
      await tapText(tester, 'Em nói xong rồi');
      expect(fake.requests, [<String, dynamic>{}]);
    });

    testWidgets('CharacterLetter: chọn chữ → mic (Bỏ qua) → vẽ (Bỏ qua) → steps gửi SAU attempt', (tester) async {
      final fake = FakeActions(results: [_r(interactionId: 4, matched: true, feedback: 'Đúng rồi!')]);
      await openStage(tester, const ReadingInteraction(
        id: 4, type: 'CharacterLetter', maxChoices: 2, maxVoiceRetries: 2, characterImageUrl: 'tho.png',
        nameUnits: ['T', null, 'ỏ'], maskedName: 'T_ỏ',
        letterOptions: [
          InteractionLetterOption(id: 41, text: 'h', soundAudioUrl: 'h.mp3'),
          InteractionLetterOption(id: 42, text: 'm'),
          InteractionLetterOption(id: 43, text: 'n'),
        ],
      ), fake: fake);
      expect(find.text('?'), findsOneWidget);
      await tapText(tester, 'h');
      expect(fake.requests.last, {'optionId': 41});
      expect(find.text('Nói'), findsOneWidget);
      await tapText(tester, 'Bỏ qua', first: true);
      expect(find.text('Vẽ lại'), findsOneWidget);
      await tapText(tester, 'Bỏ qua', first: true);
      expect(fake.calls, ['attempt', 'steps:skipped:skipped']);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('CharacterLetter: vẽ theo nét → steps trace = tried', (tester) async {
      final fake = FakeActions(results: [_r(interactionId: 4, matched: false, revealed: true, correctOptionId: 41)]);
      await openStage(tester, const ReadingInteraction(
        id: 4, type: 'CharacterLetter', nameUnits: ['T', null],
        letterOptions: [InteractionLetterOption(id: 41, text: 'h'), InteractionLetterOption(id: 42, text: 'm')],
      ), fake: fake);
      await tapText(tester, 'm');
      await tapText(tester, 'Bỏ qua', first: true); // mic
      final pad = find.byType(CustomPaint).last;
      await tester.ensureVisible(pad);
      final c = tester.getCenter(pad);
      final g = await tester.startGesture(c - const Offset(0, 80));
      for (var i = 0; i < 16; i++) {
        await g.moveBy(const Offset(0, 10));
      }
      await g.up();
      await tester.pump();
      await tapText(tester, 'Xong');
      expect(fake.calls.last, 'steps:skipped:tried');
    });

    testWidgets('WhoSaidIt: chọn lại 1 lần rồi đúng', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 5, matched: false, canRetry: true, feedback: 'Bé nghe lại nhé.'),
        _r(interactionId: 5, matched: true, feedback: 'Đúng rồi!'),
      ]);
      await openStage(tester, const ReadingInteraction(
        id: 5, type: 'WhoSaidIt', speakerLine: 'Tớ đói quá!', audioUrls: {'text': 't.mp3'},
        speakers: [InteractionSpeaker(id: 51, name: 'Thỏ'), InteractionSpeaker(id: 52, name: 'Gấu')],
      ), fake: fake);
      expect(find.text('Tớ đói quá!'), findsOneWidget);
      await tapText(tester, 'Gấu');
      expect(find.text('ĐỌC TIẾP'), findsNothing);
      await tapText(tester, 'Thỏ');
      expect(fake.requests, [{'optionId': 52}, {'optionId': 51}]);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });
  });

  group('tuổi 7', () {
    // Chạm gửi x,y 0–1 đã có test ở kid_stage_logic_test (KidTapPicture); ở đây là tranh hỏng.
    testWidgets('PictureSearch: không có tranh thì ếch báo và cho đọc tiếp, không gửi câu trả lời', (tester) async {
      final fake = FakeActions(results: []);
      await openStage(tester, const ReadingInteraction(id: 6, type: 'PictureSearch', prompt: 'Tìm cái nón đỏ', searchTarget: 'cái nón đỏ'),
          fake: fake);
      final pic = find.byType(AspectRatio).first;
      await tester.tapAt(tester.getCenter(pic));
      await settle(tester);
      expect(fake.requests, isEmpty);
      expect(find.text('Tranh chưa hiện được rồi. Mình đọc tiếp truyện nhé!'), findsOneWidget);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('TrueFalse: 2 câu lần lượt, xong khi completed', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 7, matched: true, optionId: 71, feedback: 'Giỏi!'),
        _r(interactionId: 7, matched: true, optionId: 72, completed: true),
      ]);
      await openStage(tester, const ReadingInteraction(id: 7, type: 'TrueFalse', statements: [
        InteractionCard(id: 71, text: 'Thỏ đội nón xanh'),
        InteractionCard(id: 72, text: 'Gấu ngủ trưa'),
      ]), fake: fake);
      await tester.tap(find.byIcon(Icons.check_rounded));
      await settle(tester);
      expect(fake.requests.last, {'optionId': 71, 'truth': true});
      expect(find.text('ĐỌC TIẾP'), findsNothing);
      await tapText(tester, 'Câu tiếp');
      expect(find.text('Gấu ngủ trưa'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.close_rounded).last);
      await settle(tester);
      expect(fake.requests.last, {'optionId': 72, 'truth': false});
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('FollowAction: chạm vật rồi chạm đích; kéo thả cũng gửi', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 8, matched: false, canRetry: true, feedback: 'Bé thử lại nhé.'),
        _r(interactionId: 8, matched: true),
      ]);
      await openStage(tester, const ReadingInteraction(
        id: 8, type: 'FollowAction', prompt: 'Cất nón vào giỏ',
        actionItems: [InteractionActionItem(id: 81, name: 'Nón'), InteractionActionItem(id: 82, name: 'Cà rốt')],
        actionTarget: InteractionActionItem(id: 89, name: 'Cái giỏ'),
      ), fake: fake);
      await tapText(tester, 'Cà rốt');
      await tapText(tester, 'Cái giỏ');
      expect(fake.requests.last, {'optionId': 82, 'targetOptionId': 89});
      final from = tester.getCenter(find.text('Nón'));
      final to = tester.getCenter(find.text('Cái giỏ'));
      final g = await tester.startGesture(from);
      await g.moveBy(const Offset(0, -20));
      await g.moveTo(to);
      await g.up();
      await settle(tester);
      expect(fake.requests.last, {'optionId': 81, 'targetOptionId': 89});
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });

    testWidgets('EventOrdering: chạm thẻ 2 lần để vào ô trống, Xong gửi thứ tự; chưa đúng → Nghe lại cảnh', (tester) async {
      final fake = FakeActions(results: [
        _r(interactionId: 9, matched: false, replaySceneIndexes: [1], feedback: 'Mình nghe lại nhé.'),
      ]);
      final opened = await openStage(tester, const ReadingInteraction(id: 9, type: 'EventOrdering', options: [
        InteractionOption(id: 1, text: 'Đầu'), InteractionOption(id: 2, text: 'Giữa'), InteractionOption(id: 3, text: 'Cuối'),
      ]), fake: fake);
      for (final t in ['Cuối', 'Đầu']) {
        await tapText(tester, t);
        await tapText(tester, t);
      }
      // Ô nối nhau bằng mũi tên, không đánh số; chạm-chọn-rồi-chạm-ô: chọn "Giữa" rồi chạm ô trống còn lại (dấu +).
      expect(find.byIcon(Icons.arrow_downward_rounded), findsNWidgets(2));
      expect(find.text('3'), findsNothing);
      await tapText(tester, 'Giữa');
      final empty = find.byIcon(Icons.add_rounded);
      await tester.ensureVisible(empty);
      await tester.tap(empty);
      await settle(tester);
      await tapText(tester, 'Xong');
      expect(fake.requests.last, {'orderedOptionIds': [3, 1, 2]});
      expect(find.text('ĐỌC TIẾP'), findsNothing);
      await tapText(tester, 'Nghe lại cảnh 2');
      expect(opened.popped?.replaySceneIndex, 1);
    });

    testWidgets('SentenceBuilder: ghép lại 1 lần, rồi đọc to (Bỏ qua) → Đọc tiếp', (tester) async {
      final audio = FakeAudio();
      final fake = FakeActions(results: [
        _r(interactionId: 10, matched: false, canRetry: true, feedback: 'Nghe lạ quá, mình thử lại nhé.'),
        _r(interactionId: 10, matched: true, sentenceAudioUrl: 's.mp3'),
      ], readResults: [readResult()]);
      await openStage(tester, const ReadingInteraction(id: 10, type: 'SentenceBuilder', maxVoiceRetries: 2, slotCount: 2,
          wordCards: [InteractionCard(id: 101, text: 'chạy nhanh', audioUrl: 'w1.mp3'), InteractionCard(id: 102, text: 'con thỏ')]),
          fake: fake, audio: audio);
      Future<void> place(String t) async {
        await tapText(tester, t);
        await tapText(tester, t);
      }
      await place('chạy nhanh');
      expect(audio.played, contains('w1.mp3'));
      await place('con thỏ');
      await tapText(tester, 'Ghép xong');
      expect(fake.requests.last, {'orderedOptionIds': [101, 102]});
      expect(find.text('Nghe lạ quá, mình thử lại nhé.'), findsOneWidget);
      await place('con thỏ');
      await place('chạy nhanh');
      await tapText(tester, 'Ghép xong');
      expect(fake.requests.last, {'orderedOptionIds': [102, 101]});
      expect(audio.played, contains('s.mp3'));
      expect(find.text('Nói'), findsOneWidget);
      expect(find.text('ĐỌC TIẾP'), findsNothing);
      await tapText(tester, 'Bỏ qua', first: true);
      expect(find.text('ĐỌC TIẾP'), findsOneWidget);
    });
  });

  group('không tràn chữ', () {
    final samples = <String, ReadingInteraction>{
      'Checkpoint': const ReadingInteraction(id: 1, type: 'Checkpoint', kind: 'Literal',
          prompt: 'Ai đang khóc thật to ở bên bờ sông vào buổi chiều hôm ấy?',
          options: [InteractionOption(id: 1, text: 'Bạn Thỏ con có đôi tai rất dài', imageUrl: 'x'),
            InteractionOption(id: 2, text: 'Gấu', imageUrl: 'y'), InteractionOption(id: 3, text: 'Mèo', imageUrl: 'z')]),
      'CharacterLetter': const ReadingInteraction(id: 4, type: 'CharacterLetter', nameUnits: ['Ng', 'ư', null, 'a', ' ', 'v', 'ằ', 'n', 'g'],
          letterOptions: [InteractionLetterOption(id: 1, text: 'nh'), InteractionLetterOption(id: 2, text: 'ng'), InteractionLetterOption(id: 3, text: 'th')]),
      'WhoSaidIt': const ReadingInteraction(id: 5, type: 'WhoSaidIt', speakerLine: 'Tớ đói bụng quá, ai cho tớ một củ cà rốt thật to không?',
          speakers: [InteractionSpeaker(id: 1, name: 'Thỏ Trắng'), InteractionSpeaker(id: 2, name: 'Gấu Nâu'), InteractionSpeaker(id: 3, name: 'Sóc Nhỏ')]),
      'TrueFalse': const ReadingInteraction(id: 7, type: 'TrueFalse', statements: [InteractionCard(id: 1, text: 'Thỏ đội chiếc nón màu xanh lá cây khi đi chợ')]),
      'FollowAction': const ReadingInteraction(id: 8, type: 'FollowAction', prompt: 'Bé giúp thỏ nhé: cất nón vào giỏ',
          actionItems: [InteractionActionItem(id: 1, name: 'Cái nón đỏ'), InteractionActionItem(id: 2, name: 'Củ cà rốt'), InteractionActionItem(id: 3, name: 'Bông hoa')],
          actionTarget: InteractionActionItem(id: 9, name: 'Cái giỏ mây')),
      'EventOrdering': const ReadingInteraction(id: 9, type: 'EventOrdering', options: [
        InteractionOption(id: 1, text: 'Thỏ ra khỏi nhà đi tìm bạn', imageUrl: 'a'),
        InteractionOption(id: 2, text: 'Thỏ gặp Gấu ở bìa rừng', imageUrl: 'b'),
        InteractionOption(id: 3, text: 'Hai bạn cùng về nhà ăn bánh', imageUrl: 'c')]),
      'SentenceBuilder': const ReadingInteraction(id: 10, type: 'SentenceBuilder', wordCards: [
        InteractionCard(id: 1, text: 'con thỏ'), InteractionCard(id: 2, text: 'chạy nhanh'),
        InteractionCard(id: 3, text: 'về nhà'), InteractionCard(id: 4, text: 'buổi chiều')]),
      'PictureSearch': const ReadingInteraction(id: 6, type: 'PictureSearch', prompt: 'Tìm cái nón đỏ', searchTarget: 'cái nón đỏ'),
      'RolePlay': const ReadingInteraction(id: 3, type: 'RolePlay', maxVoiceRetries: 2, characterName: 'Thỏ',
          modelSentence: 'Chào các bạn, hôm nay tớ đi chơi nhé!'),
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

  testWidgets('TrueFalse mở lại giữa chừng: câu 1 đã xong (400) thì sang câu 2, không báo lỗi', (tester) async {
    final fake = FakeActions(results: [_r(interactionId: 7, matched: true, completed: true)])
      ..failWith = ApiException(statusCode: 400, message: 'LISTENING_ANSWER_INVALID');
    await openStage(tester, const ReadingInteraction(id: 7, type: 'TrueFalse', statements: [
      InteractionCard(id: 71, text: 'Câu một'), InteractionCard(id: 72, text: 'Câu hai'),
    ]), fake: fake);
    await tester.tap(find.byIcon(Icons.check_rounded));
    await settle(tester);
    expect(find.text('Câu hai'), findsOneWidget);
    expect(find.textContaining('máy chưa gửi được'), findsNothing);
  });
}
