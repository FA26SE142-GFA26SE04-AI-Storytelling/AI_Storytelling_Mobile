import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/learning/presentation/learning_listening_part.dart';
import 'package:ai_storytelling_mobile/models/parent_reading_feedback_dto.dart';

ParentListeningChoiceDto _c(String? text, bool? isMatch, {int? id = 1, bool? truth}) =>
    ParentListeningChoiceDto(selectedOptionId: id, answerText: text, isMatch: isMatch, truth: truth);

Future<void> _pump(WidgetTester tester, List<ParentListeningFeedbackDto> items) =>
    tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: SingleChildScrollView(child: LearningListeningPart(items: items)),
        ),
      ),
    );

void main() {
  test('listeningOutcome: đúng ngay / đúng ở lần 2 / đã xem đáp án', () {
    expect(listeningOutcome([_c('a', true)]), 'Đúng ngay');
    expect(listeningOutcome([_c('a', false), _c('b', true)]), 'Đúng ở lần 2');
    expect(listeningOutcome([_c('a', false), _c('b', false)]), 'Đã xem đáp án');
    expect(listeningOutcome([]), isNull);
  });

  testWidgets('loại có chấm: tên loại, câu hỏi, con chọn, số lần thử, kết quả', (tester) async {
    await _pump(tester, [
      ParentListeningFeedbackDto(
        type: 'Checkpoint',
        prompt: 'Ai đang khóc?',
        graded: true,
        choiceCount: 2,
        choices: [_c('Thỏ', false), _c('Gấu', true)],
      ),
    ]);
    expect(find.text('Điểm dừng nghĩa đen'), findsOneWidget);
    expect(find.text('Ai đang khóc?'), findsOneWidget);
    expect(find.textContaining('“Thỏ” → “Gấu”', findRichText: true), findsOneWidget);
    expect(find.text('2 lần thử'), findsOneWidget);
    expect(find.text('Đúng ở lần 2'), findsOneWidget);
  });

  testWidgets('graded=false: không hiện kết quả đúng/sai', (tester) async {
    await _pump(tester, [
      ParentListeningFeedbackDto(
        type: 'PicturePrediction',
        choiceCount: 1,
        choices: [_c('Tranh 1', null)],
      ),
    ]);
    expect(find.text('Không chấm'), findsOneWidget);
    expect(find.textContaining(RegExp('Đúng ngay|Đúng ở lần|Đã xem đáp án')), findsNothing);
  });

  testWidgets('phần riêng theo loại và không hiện JSON', (tester) async {
    await _pump(tester, [
      ParentListeningFeedbackDto(
        interactionId: 1,
        type: 'TrueFalse',
        graded: true,
        choiceCount: 2,
        choices: [_c('Thỏ đội nón xanh', true, id: 5, truth: false)],
      ),
      ParentListeningFeedbackDto(
        interactionId: 2,
        type: 'CharacterLetter',
        graded: true,
        choiceCount: 1,
        choices: [_c('B', true)],
        steps: {'sound': 'tried', 'trace': 'skipped'},
        wordStatuses: ['Good', 'Retry'],
        unclearWords: ['bé'],
      ),
      const ParentListeningFeedbackDto(
        interactionId: 3,
        type: 'AlternateReading',
        speaker: 'Thỏ',
        lines: [
          ParentListeningLineDto(optionId: 9, text: 'Chào Gấu', wordStatuses: ['Good', 'Good']),
        ],
      ),
      ParentListeningFeedbackDto(
        interactionId: 4,
        type: 'CharacterTrial',
        choiceCount: 1,
        choices: [_c('{"verdict":"notYet"}', null, id: null)],
        verdict: 'couldBeBetter',
        reasonText: 'Vì bạn ấy vội',
        freeText: 'Nên hỏi mẹ',
        hasFreeVoice: true,
      ),
      ParentListeningFeedbackDto(
        interactionId: 5,
        type: 'RelationshipMap',
        graded: true,
        choiceCount: 1,
        choices: [_c('[{"EdgeIndex":0}]', true, id: null)],
        placements: const [
          ParentListeningPlacementDto(edgeIndex: 0, cardText: 'giúp đỡ', matched: true),
        ],
      ),
      const ParentListeningFeedbackDto(
        interactionId: 6,
        type: 'StoryEditor',
        keptSentences: ['Câu một.', 'Câu hai.'],
      ),
    ]);
    expect(find.text('Thỏ đội nón xanh'), findsOneWidget);
    expect(find.text('Con chọn ✗ Sai'), findsOneWidget);
    expect(find.text('Đọc âm: Đã thử'), findsOneWidget);
    expect(find.text('Vẽ chữ: Bỏ qua'), findsOneWidget);
    expect(find.text('1/2 chữ đọc rõ'), findsOneWidget);
    expect(find.text('2/2 chữ đọc rõ'), findsOneWidget);
    expect(find.text('Có thể làm tốt hơn'), findsOneWidget);
    expect(find.textContaining('Nên hỏi mẹ', findRichText: true), findsOneWidget);
    expect(find.text('Con có nói lời giải thích riêng'), findsOneWidget);
    expect(find.text('Đường nối 1: giúp đỡ'), findsOneWidget);
    expect(find.text('Phù hợp'), findsOneWidget);
    expect(find.text('2. Câu hai.'), findsOneWidget);
    expect(find.textContaining('{', findRichText: true), findsNothing);
  });

  testWidgets('CompareTable: hiện nhãn cột và chip Phù hợp', (tester) async {
    await _pump(tester, [
      ParentListeningFeedbackDto(
        interactionId: 7,
        type: 'CompareTable',
        graded: true,
        choiceCount: 1,
        choices: [_c('[{"EdgeIndex":0}]', true, id: null)],
        placements: const [
          ParentListeningPlacementDto(
            edgeIndex: 0,
            cardOptionId: 1,
            cardText: 'Cả hai đều dũng cảm',
            matched: true,
            slotKey: 'column:2',
          ),
        ],
      ),
    ]);
    expect(find.textContaining('Cả hai', findRichText: true), findsWidgets);
    expect(find.textContaining('Cả hai đều dũng cảm', findRichText: true), findsOneWidget);
    expect(find.text('Phù hợp'), findsOneWidget);
  });

  testWidgets('ProblemPlan: hiện bước, ưu điểm, hạn chế', (tester) async {
    await _pump(tester, [
      ParentListeningFeedbackDto(
        interactionId: 8,
        type: 'ProblemPlan',
        graded: true,
        choiceCount: 1,
        choices: [_c('[{"slot":1}]', true, id: null)],
        placements: const [
          ParentListeningPlacementDto(
            slotKey: 'slot:1',
            cardText: 'Hỏi bạn bè',
            matched: true,
            positive: 'Nhanh',
            limitation: 'Chưa chắc chắn',
          ),
        ],
      ),
    ]);
    expect(find.textContaining('Bước 1: Hỏi bạn bè', findRichText: true), findsOneWidget);
    expect(find.textContaining('Ưu điểm: Nhanh', findRichText: true), findsOneWidget);
    expect(find.textContaining('Hạn chế: Chưa chắc chắn', findRichText: true), findsOneWidget);
  });

  testWidgets('ParallelTracks: hiện nhãn thân thiện, không hiện khoá thô', (tester) async {
    await _pump(tester, [
      const ParentListeningFeedbackDto(
        interactionId: 9,
        type: 'ParallelTracks',
        placements: [
          ParentListeningPlacementDto(
            slotKey: 'track:2:3',
            cardText: 'Vua ra lệnh',
          ),
          ParentListeningPlacementDto(
            slotKey: 'meet',
            cardText: 'Hai bên hoà giải',
          ),
        ],
      ),
    ]);
    expect(find.textContaining('Hàng 2, ô 3: Vua ra lệnh', findRichText: true), findsOneWidget);
    expect(find.textContaining('Điểm gặp nhau: Hai bên hoà giải', findRichText: true), findsOneWidget);
    expect(find.textContaining('track:', findRichText: true), findsNothing);
    expect(find.textContaining('slot:', findRichText: true), findsNothing);
    expect(find.textContaining('column:', findRichText: true), findsNothing);
    expect(find.textContaining('meet', findRichText: true), findsNothing);
  });
}
