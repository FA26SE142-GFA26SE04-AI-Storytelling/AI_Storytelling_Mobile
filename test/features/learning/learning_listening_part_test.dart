import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/learning/presentation/learning_listening_part.dart';
import 'package:ai_storytelling_mobile/models/parent_reading_feedback_dto.dart';

ParentListeningChoiceDto _c(String? text, bool? isMatch, {int? id = 1, bool? truth}) =>
    ParentListeningChoiceDto(selectedOptionId: id, answerText: text, isMatch: isMatch, truth: truth);

Future<void> _pump(
  WidgetTester tester,
  List<ParentListeningFeedbackDto> items, {
  List<ParentSkippedListeningDto> skipped = const [],
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      home: Scaffold(
        body: SingleChildScrollView(
          child: LearningListeningPart(items: items, skipped: skipped),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  test('listeningOutcome: tự tìm ra / tìm ra ở lần 2 / cùng xem gợi ý', () {
    final first = listeningOutcome([_c('a', true)])!;
    expect(first.tone, ListeningTone.first);
    expect(first.text, '⭐ Tự tìm ra');

    final later = listeningOutcome([_c('a', false), _c('b', true)])!;
    expect(later.tone, ListeningTone.later);
    expect(later.text, '🌱 Tìm ra ở lần 2');

    final seen = listeningOutcome([_c('a', false), _c('b', false)])!;
    expect(seen.tone, ListeningTone.seen);
    expect(seen.text, '💡 Cùng xem gợi ý');

    expect(listeningOutcome([_c('a', false)])!.tone, ListeningTone.seen);
    expect(listeningOutcome([]), isNull);
  });

  testWidgets('loại có chấm: tên loại, câu hỏi, bé chọn, kết quả', (tester) async {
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
    expect(find.text('Bé thử “Thỏ”, rồi chọn'), findsOneWidget);
    expect(find.text('“Gấu”'), findsOneWidget);
    expect(find.text('🌱 Tìm ra ở lần 2'), findsOneWidget);
  });

  testWidgets('graded=false: không hiện kết quả đúng/sai', (tester) async {
    await _pump(tester, [
      ParentListeningFeedbackDto(
        type: 'PicturePrediction',
        choiceCount: 1,
        choices: [_c('Tranh 1', null)],
      ),
    ]);
    expect(find.text('✨ Ý tưởng riêng'), findsOneWidget);
    expect(find.textContaining(RegExp('Tự tìm ra|Tìm ra ở lần|Cùng xem gợi ý')), findsNothing);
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
    expect(find.text('Bé chọn ✗ Sai'), findsOneWidget);
    expect(find.text('Đọc âm ✓'), findsOneWidget);
    expect(find.text('Vẽ chữ · bỏ qua'), findsOneWidget);
    expect(find.text('1/2 chữ đọc rõ'), findsOneWidget);
    expect(find.text('2/2 chữ đọc rõ'), findsOneWidget);
    expect(find.text('Có thể làm tốt hơn'), findsOneWidget);
    expect(find.textContaining('Nên hỏi mẹ', findRichText: true), findsOneWidget);
    expect(find.text('Bé có nói thêm ý riêng'), findsOneWidget);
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

  testWidgets('lý do trùng câu bé chọn hoặc freeText chỉ hiện 1 lần', (tester) async {
    await _pump(tester, [
      ParentListeningFeedbackDto(
        interactionId: 10,
        type: 'InferenceQuestion',
        graded: true,
        choices: [_c('Vì trời mưa', true)],
        reasonText: 'Vì trời mưa',
      ),
      ParentListeningFeedbackDto(
        interactionId: 11,
        type: 'InferenceQuestion',
        graded: true,
        choices: [_c('Chạy về nhà', true)],
        reasonText: 'Vì sợ',
      ),
      const ParentListeningFeedbackDto(
        interactionId: 12,
        type: 'WhatIf',
        freeText: 'Bé sẽ giúp bạn',
        reasonText: 'Bé sẽ giúp bạn',
      ),
    ]);
    expect(find.text('“Vì trời mưa”'), findsOneWidget);
    expect(find.text('“Vì sợ”'), findsOneWidget);
    expect(find.text('vì'), findsOneWidget);
    expect(find.text('“Bé sẽ giúp bạn”'), findsOneWidget);
  });

  testWidgets('thẻ graded hiện đủ 3 dấu kết quả theo tone', (tester) async {
    await _pump(tester, [
      ParentListeningFeedbackDto(
        interactionId: 1,
        type: 'Checkpoint',
        graded: true,
        choices: [_c('A', true)],
      ),
      ParentListeningFeedbackDto(
        interactionId: 2,
        type: 'Checkpoint',
        graded: true,
        choices: [_c('A', false), _c('B', true)],
      ),
      ParentListeningFeedbackDto(
        interactionId: 3,
        type: 'Checkpoint',
        graded: true,
        choices: [_c('A', false)],
      ),
    ]);
    expect(find.text('⭐ Tự tìm ra'), findsOneWidget);
    expect(find.text('🌱 Tìm ra ở lần 2'), findsOneWidget);
    expect(find.text('💡 Cùng xem gợi ý'), findsOneWidget);
  });

  testWidgets('thẻ bỏ qua hiện "Bé bỏ qua" và nằm sau thẻ đã làm', (tester) async {
    await _pump(
      tester,
      [
        ParentListeningFeedbackDto(
          interactionId: 1,
          type: 'Checkpoint',
          graded: true,
          choices: [_c('A', true)],
        ),
      ],
      skipped: [
        ParentSkippedListeningDto(interactionId: 2, type: 'RolePlay', graded: true),
      ],
    );
    expect(find.text('Bé bỏ qua'), findsOneWidget);
    final doneDy = tester.getTopLeft(find.text('Điểm dừng nghĩa đen')).dy;
    final skippedDy = tester.getTopLeft(find.text('Bé bỏ qua')).dy;
    expect(skippedDy, greaterThan(doneDy));
  });

  test('listeningTypeIcon có đủ 27 khoá bằng listeningTypeLabel.keys', () {
    expect(listeningTypeIcon.length, 27);
    expect(listeningTypeIcon.keys.toSet(), listeningTypeLabel.keys.toSet());
  });
}
