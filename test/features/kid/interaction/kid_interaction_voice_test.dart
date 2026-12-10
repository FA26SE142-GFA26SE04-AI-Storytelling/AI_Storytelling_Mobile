import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/network/api_exception.dart';
import 'package:ai_storytelling_mobile/models/child_interaction_dto.dart';

import 'kid_interaction_test_kit.dart';

const _r = ListeningAttemptResult.new;

const _rolePlay = ReadingInteraction(
  id: 3, type: 'RolePlay', maxVoiceRetries: 2, characterName: 'Thỏ', modelSentence: 'Chào bạn',
  modelAudioUrl: 'm.mp3', audioUrls: {'match': 'match.mp3'},
);

/// Player giả báo "đang phát" theo cờ, để thử nhịp tự đọc tiếp.
class _PlayingAudio extends FakeAudio {
  bool playing = false;
  @override
  bool get isPlaying => playing;
}

void main() {
  group('bố mẹ tắt đọc to', () {
    testWidgets('RolePlay: không có mic, chỉ còn "Em nói xong rồi"', (tester) async {
      final fake = FakeActions(results: [_r(interactionId: 3)], voice: false);
      await openStage(tester, _rolePlay, fake: fake);
      expect(find.text('Nói'), findsNothing);
      expect(find.byIcon(Icons.mic_rounded), findsNothing);
      await tapText(tester, 'Em nói xong rồi');
      expect(fake.requests, [<String, dynamic>{}]);
    });

    testWidgets('CharacterTrial: không có nút Nói của ô tự nói', (tester) async {
      final fake = FakeActions(voice: false);
      await openStage(tester, const ReadingInteraction(
        id: 30, type: 'CharacterTrial', allowsFreeAnswer: true, situation: 'Thỏ đi qua cầu một mình.',
        verdicts: [InteractionVerdict(code: 'ok', label: 'Hợp lý')],
        reasons: [InteractionOption(id: 1, text: 'Vì thỏ tự lập')],
      ), fake: fake);
      await tapText(tester, 'Hợp lý');
      expect(find.text('Gửi'), findsOneWidget);
      expect(find.text('Nói'), findsNothing);
    });

    testWidgets('AlternateReading: bỏ qua lượt của bé, không kẹt, hết đoạn thì Đọc tiếp', (tester) async {
      final audio = FakeAudio();
      final fake = FakeActions(results: [_r(interactionId: 20, speaker: 'Thỏ', completed: true)], voice: false);
      await openStage(tester, const ReadingInteraction(
        id: 20, type: 'AlternateReading', maxVoiceRetries: 2, characters: ['Thỏ', 'Gấu'],
        audioUrls: {'match': 'match.mp3'},
        lines: [
          InteractionLine(id: 1, speaker: 'Thỏ', text: 'Chào Gấu', audioUrl: 'l1.mp3'),
          InteractionLine(id: 2, speaker: 'Gấu', text: 'Chào Thỏ', audioUrl: 'l2.mp3'),
        ],
      ), fake: fake, audio: audio);
      await tapText(tester, 'Thỏ');
      expect(audio.played, ['l2.mp3', 'match.mp3']);
      expect(find.text('Đọc tiếp'), findsOneWidget);
    });
  });

  group('mic chấm giọng lỗi', () {
    testWidgets('409 hết lượt chấm: động viên + tiếng match, kết thúc bước (tried) rồi gửi attempt', (tester) async {
      final audio = FakeAudio();
      final fake = FakeActions(results: [_r(interactionId: 3)], readResults: [readResult()])
        ..readFail = ApiException(statusCode: 409, message: 'LISTENING_VOICE_RETRY_LIMIT');
      await openStage(tester, _rolePlay, fake: fake, audio: audio);
      await tapText(tester, 'Nói');
      await tapText(tester, 'Dừng');
      expect(fake.requests, [<String, dynamic>{}]);
      expect(find.text('Em cố gắng lắm!'), findsOneWidget);
      expect(audio.played, contains('match.mp3'));
      expect(find.text('Đọc tiếp'), findsOneWidget);
    });

    testWidgets('403 bố mẹ tắt đọc to: toast, kết thúc bước, không khen', (tester) async {
      final fake = FakeActions(results: [_r(interactionId: 3)], readResults: [readResult()])
        ..readFail = ApiException(statusCode: 403, message: 'CHILD_FEATURE_DISABLED');
      await openStage(tester, _rolePlay, fake: fake);
      await tapText(tester, 'Nói');
      await tapText(tester, 'Dừng');
      expect(find.text('Bố mẹ đang tắt đọc to.'), findsOneWidget);
      expect(find.text('Em cố gắng lắm!'), findsNothing);
      expect(fake.requests, [<String, dynamic>{}]);
    });

    testWidgets('lỗi khác: giữ toast cũ, bé nói lại được', (tester) async {
      final fake = FakeActions(results: [_r(interactionId: 3)], readResults: [readResult()])
        ..readFail = ApiException(statusCode: 500, message: 'boom');
      await openStage(tester, _rolePlay, fake: fake);
      await tapText(tester, 'Nói');
      await tapText(tester, 'Dừng');
      expect(find.text('Mình chưa nghe được, em nói lại nhé.'), findsOneWidget);
      expect(fake.requests, isEmpty);
      expect(find.text('Nói'), findsOneWidget);
    });

    testWidgets('đọc rõ: khen bằng lời Backend hoặc "Em đọc hay quá!" kèm tiếng match', (tester) async {
      final audio = FakeAudio();
      final fake = FakeActions(results: [_r(interactionId: 3)], readResults: [readResult()]);
      await openStage(tester, _rolePlay, fake: fake, audio: audio);
      await tapText(tester, 'Nói');
      await tapText(tester, 'Dừng');
      expect(find.text('Em đọc hay quá!'), findsOneWidget);
      expect(audio.played, contains('match.mp3'));
    });
  });

  group('tự đọc tiếp sau khi xong', () {
    Future<Opened> done(WidgetTester tester, _PlayingAudio audio) async {
      final fake = FakeActions(results: [_r(interactionId: 3)], voice: false);
      return openStage(tester, _rolePlay, fake: fake, audio: audio);
    }

    testWidgets('không có tiếng: chờ 4 giây rồi tự resume', (tester) async {
      final opened = await done(tester, _PlayingAudio());
      await tapText(tester, 'Em nói xong rồi');
      await tester.pump(const Duration(milliseconds: 2500));
      expect(opened.closed, isFalse);
      await tester.pump(const Duration(milliseconds: 2000));
      await settle(tester);
      expect(opened.popped?.resume, isTrue);
    });

    testWidgets('có tiếng phát: chờ phát hết + 1,5 giây; bấm nghe lại thì tính lại', (tester) async {
      final audio = _PlayingAudio();
      final opened = await done(tester, audio);
      audio.playing = true;
      await tapText(tester, 'Em nói xong rồi');
      await tester.pump(const Duration(seconds: 6));
      expect(opened.closed, isFalse);
      audio.playing = false;
      await tester.pump(const Duration(milliseconds: 1000));
      expect(opened.closed, isFalse);
      audio.playing = true; // bé bấm nghe lại giữa chừng
      await tester.pump(const Duration(seconds: 1));
      audio.playing = false;
      await tester.pump(const Duration(milliseconds: 1000));
      expect(opened.closed, isFalse);
      await tester.pump(const Duration(milliseconds: 1000));
      await settle(tester);
      expect(opened.popped?.resume, isTrue);
    });

    testWidgets('nút "Đọc tiếp" vẫn dùng được và đóng màn thì không còn timer', (tester) async {
      final opened = await done(tester, _PlayingAudio());
      await tapText(tester, 'Em nói xong rồi');
      await tapText(tester, 'Đọc tiếp');
      expect(opened.popped?.resume, isTrue);
      await tester.pump(const Duration(seconds: 6));
      expect(tester.takeException(), isNull);
    });

    testWidgets('chưa xong thì không tự đóng', (tester) async {
      final opened = await done(tester, _PlayingAudio());
      await tester.pump(const Duration(seconds: 10));
      expect(opened.closed, isFalse);
    });
  });
}
