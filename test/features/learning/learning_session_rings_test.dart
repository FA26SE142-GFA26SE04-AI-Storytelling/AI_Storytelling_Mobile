import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/learning/presentation/learning_listening_part.dart';
import 'package:ai_storytelling_mobile/features/learning/presentation/learning_session_rings.dart';
import 'package:ai_storytelling_mobile/models/parent_reading_feedback_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

ParentListeningFeedbackDto _done(int id, {String type = 'Checkpoint', bool? match = true}) =>
    ParentListeningFeedbackDto(
      interactionId: id,
      type: type,
      graded: true,
      choiceCount: 1,
      choices: [ParentListeningChoiceDto(selectedOptionId: 1, isMatch: match)],
    );

ParentSkippedListeningDto _skip(int id, {String type = 'Checkpoint', bool graded = true, String? prompt}) =>
    ParentSkippedListeningDto(interactionId: id, type: type, graded: graded, prompt: prompt);

Future<void> _pump(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light(),
      home: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('vòng nghe: 2 tự tìm ra + 2 bé bỏ qua = 50%; loại theo thẻ / không chấm không tính', (tester) async {
    final item = ParentReadingFeedbackItemDto(
      sessionId: 1,
      storyId: 1,
      title: 'T',
      listeningInteractions: [_done(1), _done(2), _done(3, type: 'TrueFalse')],
      skippedListeningInteractions: [
        _skip(4),
        _skip(5, type: 'RolePlay'),
        _skip(6, type: 'CauseEffect'),
        _skip(7, graded: false),
      ],
    );
    await _pump(tester, LearningSessionRings(item: item));
    expect(find.text('Tương tác khi nghe'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
    expect(find.text('Tự tìm ra'), findsOneWidget);
    expect(find.text('2/4 câu'), findsNWidgets(2));
    expect(find.text('Bé bỏ qua'), findsOneWidget);
    // Hàng bằng 0 bị ẩn; vòng Đọc / Đọc to không có dữ liệu thì không hiện.
    expect(find.text('Tìm ra sau'), findsNothing);
    expect(find.text('Xem gợi ý'), findsNothing);
    expect(find.text('Đọc'), findsNothing);
    expect(find.text('Đọc to'), findsNothing);
  });

  testWidgets('tìm ra sau / xem gợi ý dùng chung luật với chip trong danh sách', (tester) async {
    final item = ParentReadingFeedbackItemDto(
      sessionId: 1,
      storyId: 1,
      title: 'T',
      totalPages: 6,
      pagesCompleted: 3,
      readAloud: const ParentReadAloudSummaryDto(goodPercent: 83.4),
      listeningInteractions: [
        _done(1),
        ParentListeningFeedbackDto(
          interactionId: 2,
          type: 'Checkpoint',
          graded: true,
          choices: const [
            ParentListeningChoiceDto(isMatch: false),
            ParentListeningChoiceDto(isMatch: true),
          ],
        ),
        _done(3, match: false),
      ],
    );
    expect(listeningOutcomeOf(item.listeningInteractions[1])?.text, '🌱 Tìm ra ở lần 2');
    expect(listeningOutcomeOf(item.listeningInteractions[2])?.text, '💡 Cùng xem gợi ý');
    await _pump(tester, LearningSessionRings(item: item));
    expect(find.text('83%'), findsOneWidget);
    expect(find.text('3/6 trang'), findsOneWidget);
    expect(find.text('chữ đọc tốt'), findsOneWidget);
    expect(find.text('67%'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
    expect(find.text('Tự tìm ra'), findsOneWidget);
    expect(find.text('Tìm ra sau'), findsOneWidget);
    expect(find.text('Xem gợi ý'), findsOneWidget);
    expect(find.text('Bé bỏ qua'), findsNothing);
    expect(find.text('1/3 câu'), findsNWidgets(3));
  });

  testWidgets('ba vòng không tràn ở 320px và khi tắt animation', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final item = ParentReadingFeedbackItemDto(
      sessionId: 1,
      storyId: 1,
      title: 'T',
      totalPages: 6,
      pagesCompleted: 3,
      readAloud: const ParentReadAloudSummaryDto(goodPercent: 80),
      listeningInteractions: [_done(1)],
      skippedListeningInteractions: [_skip(2)],
    );
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(size: Size(320, 640), disableAnimations: true),
        child: MaterialApp(
          theme: AppTheme.light(),
          home: Scaffold(body: SingleChildScrollView(child: LearningSessionRings(item: item))),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('50%'), findsNWidgets(2));
    expect(find.text('80%'), findsOneWidget);
  });

  testWidgets('vòng câu đố chỉ hiện khi có quiz; ringStatsText khớp vòng', (tester) async {
    final item = ParentReadingFeedbackItemDto(
      sessionId: 1,
      storyId: 1,
      title: 'T',
      totalPages: 8,
      pagesCompleted: 3,
      listeningInteractions: [_done(1)],
      skippedListeningInteractions: [_skip(2)],
    );
    expect(ringStatsText(item), 'Đọc 38% · Tương tác 50%');
    expect(ringStatsText(const ParentReadingFeedbackItemDto(sessionId: 1, storyId: 1, title: 'T')), '');
    await _pump(tester, LearningSessionRings(item: item));
    await tester.pumpAndSettle();
    expect(find.text('Câu đố'), findsNothing);
    await _pump(tester, LearningSessionRings(item: item, quiz: (percent: 90, runs: 2)));
    await tester.pumpAndSettle();
    expect(find.text('Câu đố'), findsOneWidget);
    expect(find.text('90%'), findsOneWidget);
    expect(find.text('Tốt nhất · 2 lần làm'), findsOneWidget);
  });

  test('bestReading: điểm trung bình cao nhất, bằng điểm lấy lần mới, toàn 0% hoặc không có dữ liệu thì null', () {
    ParentReadingFeedbackItemDto run(int id, {int pages = 0, int total = 0, double? good}) =>
        ParentReadingFeedbackItemDto(
          sessionId: id,
          storyId: 1,
          title: 'T',
          pagesCompleted: pages,
          totalPages: total,
          readAloud: good == null ? null : ParentReadAloudSummaryDto(goodPercent: good),
        );
    // Chỉ tính vòng có dữ liệu: 100% (1 vòng) hơn (50% + 80%) / 2.
    expect(bestReading([run(3, pages: 4, total: 8, good: 80), run(2, pages: 8, total: 8), run(1)])!.sessionId, 2);
    // Bằng điểm: lấy lần mới (chỉ số thấp hơn).
    expect(bestReading([run(3, pages: 8, total: 8), run(2, pages: 8, total: 8)])!.sessionId, 3);
    // Lần có trang + nghe lẫn lộn: trung bình, không phải tổng.
    expect(bestReading([run(2, pages: 2, total: 8, good: 100), run(1, pages: 4, total: 8)])!.sessionId, 2);
    // Không có số liệu hoặc toàn 0% thì không có lần nào là "tốt nhất".
    expect(bestReading([run(2), run(1)]), isNull);
    expect(bestReading([run(2, pages: 0, total: 8), run(1, good: 0)]), isNull);
  });

  testWidgets('không có dữ liệu thì không vẽ vòng nào', (tester) async {
    const item = ParentReadingFeedbackItemDto(sessionId: 1, storyId: 1, title: 'T');
    await _pump(tester, const LearningSessionRings(item: item));
    expect(find.textContaining('%'), findsNothing);
  });

  testWidgets('danh sách nghe: thẻ bỏ qua (kể cả không chấm) có chữ "Bé bỏ qua"', (tester) async {
    await _pump(
      tester,
      LearningListeningPart(
        items: [_done(1)],
        skipped: [_skip(2, type: 'RolePlay', prompt: 'Nói như Thỏ'), _skip(3, type: 'TrueFalse', graded: false)],
      ),
    );
    expect(find.text('Nói theo nhân vật'), findsOneWidget);
    expect(find.text('Nói như Thỏ'), findsOneWidget);
    expect(find.text('Phân biệt đúng sai'), findsOneWidget);
    expect(find.text('Bé bỏ qua'), findsNWidgets(2));
    await _pump(tester, const LearningListeningPart(items: [], skipped: []));
    expect(find.text('Bé bỏ qua'), findsNothing);
  });

  testWidgets('ringStats đếm theo tone và Semantics chứa nhãn tương tác', (tester) async {
    final item = ParentReadingFeedbackItemDto(
      sessionId: 1,
      storyId: 1,
      title: 'T',
      listeningInteractions: [
        _done(1),
        ParentListeningFeedbackDto(
          interactionId: 2,
          type: 'Checkpoint',
          graded: true,
          choices: const [
            ParentListeningChoiceDto(isMatch: false),
            ParentListeningChoiceDto(isMatch: true),
          ],
        ),
        _done(3, match: false),
      ],
      skippedListeningInteractions: [_skip(4)],
    );
    final stats = ringStats(item);
    expect(stats.first, 1);
    expect(stats.later, 1);
    expect(stats.seen, 1);
    expect(stats.todo, 1);

    await _pump(tester, LearningSessionRings(item: item));
    expect(find.bySemanticsLabel(RegExp('1 tự tìm ra')), findsOneWidget);
  });

  group('storyCompletion', () {
    ParentReadingFeedbackItemDto session({
      int id = 1,
      int pages = 0,
      int totalPages = 0,
      List<ParentListeningFeedbackDto> listening = const [],
      List<ParentSkippedListeningDto> skipped = const [],
      int quizTotal = 0,
      double? quizBest,
    }) =>
        ParentReadingFeedbackItemDto(
          sessionId: id,
          storyId: 1,
          title: 'T',
          pagesCompleted: pages,
          totalPages: totalPages,
          listeningInteractions: listening,
          skippedListeningInteractions: skipped,
          quizTotalQuestions: quizTotal,
          quizBestPercent: quizBest,
        );

    test('đủ cả đọc, tương tác đúng ngay và câu đố 100% thì trả về 100', () {
      final item = session(
        pages: 4,
        totalPages: 4,
        listening: [_done(1), _done(2)],
        quizTotal: 5,
        quizBest: 100,
      );
      // (100 + 100 + 100) / 3 = 100
      expect(storyCompletion([item]), 100);
    });

    test('đọc 50%, tương tác đã làm nhưng sai hết và câu đố chưa làm thì trả về 50', () {
      final item = session(
        pages: 2,
        totalPages: 4,
        listening: [
          _done(1, match: false),
          _done(2, match: false),
          _done(3, match: false),
          _done(4, match: false),
        ],
        quizTotal: 5,
        quizBest: null,
      );
      // Đọc = 50, Tương tác = 4/4 = 100 (đã làm, todo = 0), Câu đố = 0 -> (50 + 100 + 0) / 3 = 50
      expect(storyCompletion([item]), 50);
    });

    test('chỉ có câu đố điểm thấp nhưng đã làm thì phần câu đố là 100', () {
      final item = session(quizTotal: 5, quizBest: 20);
      // quizBestPercent != null -> phần câu đố = 100 -> 100 / 1 = 100
      expect(storyCompletion([item]), 100);
    });

    test('lấy giá trị lớn nhất mỗi phần giữa các lần đọc', () {
      final run1 = session(id: 1, pages: 4, totalPages: 10);
      final run2 = session(id: 2, pages: 7, totalPages: 10);
      // max(40, 70) = 70 -> 70 / 1 = 70
      expect(storyCompletion([run1, run2]), 70);
    });

    test('không có số liệu nào thì trả về null', () {
      final item = session();
      expect(storyCompletion([item]), isNull);
    });
  });
}
