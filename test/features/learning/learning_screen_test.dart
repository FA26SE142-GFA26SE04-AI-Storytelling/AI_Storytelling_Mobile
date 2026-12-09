import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:ai_storytelling_mobile/core/network/api_exception.dart';
import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/children/data/child_profile_repository.dart';
import 'package:ai_storytelling_mobile/features/home/data/home_repository.dart';
import 'package:ai_storytelling_mobile/features/learning/data/learning_repository.dart';
import 'package:ai_storytelling_mobile/features/learning/presentation/learning_emotion_pie.dart';
import 'package:ai_storytelling_mobile/features/learning/presentation/learning_screen.dart';
import 'package:ai_storytelling_mobile/features/learning/presentation/learning_wishes_tab.dart';
import 'package:ai_storytelling_mobile/models/child_profile_dto.dart';
import 'package:ai_storytelling_mobile/models/child_roadmap_dto.dart';
import 'package:ai_storytelling_mobile/models/learning_insights_dto.dart';
import 'package:ai_storytelling_mobile/models/parent_reading_feedback_dto.dart';
import 'package:ai_storytelling_mobile/models/parent_story_summary_dto.dart';
import 'package:ai_storytelling_mobile/models/story_wish_dto.dart';

class _FakeChildren implements ChildProfileRepository {
  _FakeChildren(this.children);
  final List<ChildProfileDto> children;

  @override
  Future<List<ChildProfileDto>> fetchMine() async => children;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Bé 1 có đủ dữ liệu; bé 2 có dữ liệu khác; bé 4 trống hết.
class _FakeHome implements HomeRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  final calls = <String>[];
  bool failFeedback = false;
  int feedbackTotal = 7;

  /// Có giá trị thì trả đúng danh sách này (một trang) cho bé 1.
  List<ParentReadingFeedbackItemDto>? items;

  /// Lần đọc trả về khi lọc theo truyện (storyId); null thì lọc từ [items].
  List<ParentReadingFeedbackItemDto>? storyItems;

  @override
  Future<ParentReadingFeedbackPageDto> fetchReadingFeedback(
    int childId, {
    int pageIndex = 1,
    int pageSize = 20,
    int? storyId,
  }) async {
    calls.add(
      storyId == null
          ? 'feedback:$childId:$pageIndex'
          : 'feedback:$childId:story:$storyId',
    );
    if (failFeedback) {
      throw const ApiException(message: 'Không tải được truyện bé đã đọc.');
    }
    if (childId == 4) return const ParentReadingFeedbackPageDto();
    if (storyId != null) {
      final runs = (storyItems ?? items ?? const [])
          .where((i) => i.storyId == storyId)
          .toList();
      return ParentReadingFeedbackPageDto(items: runs, totalCount: runs.length);
    }
    final fixed = items;
    if (fixed != null && childId == 1) {
      return ParentReadingFeedbackPageDto(
        items: fixed,
        totalCount: fixed.length,
        pageIndex: 1,
      );
    }
    final start = (pageIndex - 1) * pageSize;
    final count = (feedbackTotal - start).clamp(0, pageSize);
    return ParentReadingFeedbackPageDto(
      items: [
        for (var i = 0; i < count; i++)
          ParentReadingFeedbackItemDto(
            sessionId: start + i + 1,
            storyId: start + i + 1,
            title: 'Đọc xong ${start + i + 1}',
            completedAt: DateTime.utc(2026, 11, 14),
            feeling: 'VeryLike',
            feelingLabel: 'Rất thích',
            quizTotalQuestions: 5,
            quizBestPercent: 80,
          ),
      ],
      totalCount: feedbackTotal,
      pageIndex: pageIndex,
      hasNextPage: start + count < feedbackTotal,
    );
  }

  @override
  Future<ChildRoadmapDto?> fetchRoadmap(int childId) async {
    calls.add('roadmap:$childId');
    if (childId == 4) return null;
    return ChildRoadmapDto(
      childProfileId: childId,
      openItems: [
        ChildRoadmapItemDto(
          id: 10,
          storyId: 100,
          title: 'Đang đọc của bé $childId',
          status: 'Open',
        ),
      ],
      waiting: const [
        ChildRoadmapItemDto(
          id: 12,
          storyId: 102,
          title: 'Chờ B',
          position: 2,
          status: 'Waiting',
        ),
        ChildRoadmapItemDto(
          id: 11,
          storyId: 101,
          title: 'Chờ A',
          position: 1,
          status: 'Waiting',
        ),
      ],
      history: const [
        ChildRoadmapItemDto(
          id: 9,
          storyId: 99,
          title: 'Đã đọc 1',
          status: 'Completed',
        ),
        ChildRoadmapItemDto(
          id: 8,
          storyId: 98,
          title: 'Bị bỏ qua',
          status: 'Skipped',
          skipReason: 'WrongAge',
        ),
      ],
      completedCount: 2,
      totalCount: 5,
    );
  }
}

class _FakeLearning implements LearningRepository {
  _FakeLearning({this.overviewJson = const <String, dynamic>{}});

  final Map<String, dynamic> overviewJson;
  final calls = <String>[];
  final deleted = <int>[];
  final summaries = <ParentStorySummaryItemDto>[
    const ParentStorySummaryItemDto(
      summaryId: 31,
      title: 'Kể lại Sóc Bông',
      recordingUrl: 'https://cdn.example/rec.webm',
      flags: [
        ParentStorySummaryFlagDto(
          sceneId: 1,
          sceneIndex: 0,
          sceneText: 'Sóc leo cây cao',
        ),
      ],
    ),
    const ParentStorySummaryItemDto(summaryId: 32, title: 'Kể lại Rùa'),
    const ParentStorySummaryItemDto(summaryId: 33, title: 'Kể lại Thỏ'),
  ];

  @override
  Future<ParentStorySummaryPageDto> fetchSummaries(
    int childId, {
    int pageIndex = 1,
    int pageSize = 20,
  }) async {
    calls.add('summaries:$childId');
    final items = childId == 1
        ? summaries
        : const <ParentStorySummaryItemDto>[];
    return ParentStorySummaryPageDto(items: items, totalCount: items.length);
  }

  @override
  Future<void> deleteSummary(int childId, int summaryId) async {
    deleted.add(summaryId);
    summaries.removeWhere((s) => s.summaryId == summaryId);
  }

  @override
  Future<ParentStoryReflectionDto> fetchReflection(
    int childId,
    int sessionId,
  ) async {
    calls.add('reflection:$childId:$sessionId');
    return ParentStoryReflectionDto(
      sessionId: sessionId,
      emotions: const [StoryEmotionDto(code: 'Happy', label: 'Vui')],
      favoriteScene: const ParentFavoriteSceneDto(
        sceneId: 5,
        sceneIndex: 1,
        sceneText: 'Sóc nhảy qua suối',
      ),
      noteText: 'Con thích sóc',
    );
  }

  @override
  Future<List<ParentWish>> fetchWishes(int childId) async {
    calls.add('wishes:$childId');
    if (childId != 1) return const [];
    return [
      ParentWish(
        wishId: 1,
        status: 'Pending',
        cards: const [
          ChildWishCard(
            id: 1,
            group: 'Character',
            label: 'Thỏ con',
            imageUrl: '',
          ),
        ],
        submittedAt: DateTime.utc(2026, 11, 14),
        expiresAt: DateTime.utc(2030, 1, 1),
      ),
      const ParentWish(
        wishId: 2,
        status: 'Fulfilled',
        cards: [
          ChildWishCard(id: 2, group: 'Place', label: 'Khu rừng', imageUrl: ''),
        ],
      ),
    ];
  }

  @override
  Future<String?> fetchStoryCover(int storyId) async => null;

  @override
  Future<ParentReadingOverviewDto> fetchReadingOverview(int childId) async =>
      ParentReadingOverviewDto.fromJson(overviewJson);

  @override
  Future<ChildSkillProfileDto> fetchSkills(int childId) async =>
      ChildSkillProfileDto.fromJson(<String, dynamic>{});

  @override
  Future<List<ChildRoadmapEnrollmentDto>> fetchEnrollments(int childId) async =>
      const [];

  @override
  Future<ChildRoadmapRecommendationsDto> fetchRecommendations(
    int childId,
  ) async => ChildRoadmapRecommendationsDto.fromJson(<String, dynamic>{});
}

/// Truyện 7 có 3 lần đọc (lần 3 đầy đủ dữ liệu, lần 2 dừng giữa chừng), truyện 8 có 1.
List<ParentReadingFeedbackItemDto> _richItems() => [
  ParentReadingFeedbackItemDto(
    sessionId: 103,
    storyId: 7,
    title: 'Sóc Bông',
    completedAt: DateTime.utc(2026, 11, 14),
    feeling: 'Like',
    feelingLabel: 'Thích',
    status: 'Completed',
    timeSpentSeconds: 300,
    pagesCompleted: 8,
    totalPages: 8,
    readOrdinal: 3,
    expEarned: 20,
    readingMode: 'ListenFirst',
    quizTotalQuestions: 5,
    quizRunCount: 2,
    quizBestPercent: 90,
    quizLatestPercent: 60,
    readAloud: const ParentReadAloudSummaryDto(
      attempts: 3,
      segmentsPracticed: 2,
      goodWords: 20,
      retryWords: 4,
      totalWords: 24,
      goodPercent: 83,
    ),
    readAloudPractice: const ParentReadAloudPracticeDto(
      attempts: 2,
      latestGoodPercent: 70,
      bestGoodPercent: 88,
    ),
    reflection: const ParentReflectionBriefDto(hasNoteText: true),
    wordsCollected: const [
      ParentCollectedWordDto(vocabularyId: 1, term: 'suối'),
    ],
    conversationAnswers: const [
      ConversationAnswerDto(
        question: 'Vì sao sóc vui?',
        answerText: 'Vì có hạt dẻ',
        sceneIndex: 0,
      ),
    ],
    retell: const ParentRetellBriefDto(
      summaryId: 31,
      hasRecording: true,
      flagCount: 1,
    ),
  ),
  const ParentReadingFeedbackItemDto(
    sessionId: 102,
    storyId: 7,
    title: 'Sóc Bông',
    startedAt: '2026-11-10T01:00:00Z',
    status: 'Abandoned',
    pagesCompleted: 3,
    totalPages: 8,
    readOrdinal: 2,
  ),
  ParentReadingFeedbackItemDto(
    sessionId: 101,
    storyId: 7,
    title: 'Sóc Bông',
    completedAt: DateTime.utc(2026, 11, 1),
    status: 'Completed',
    readOrdinal: 1,
  ),
  ParentReadingFeedbackItemDto(
    sessionId: 201,
    storyId: 8,
    title: 'Rùa Con',
    completedAt: DateTime.utc(2026, 11, 2),
    quizTotalQuestions: 3,
    quizBestPercent: 40,
  ),
];

const _an = ChildProfileDto(
  id: 1,
  nickname: 'Bé An',
  avatarId: '1',
  ageBand: 'Age_6_8',
  status: 'Active',
);
const _binh = ChildProfileDto(
  id: 2,
  nickname: 'Bé Bình',
  avatarId: '2',
  ageBand: 'Age_9_10',
  status: 'Active',
);
const _draft = ChildProfileDto(
  id: 3,
  nickname: 'Bé Nháp',
  avatarId: '3',
  ageBand: 'Age_6_8',
  status: 'Draft',
);
const _trong = ChildProfileDto(
  id: 4,
  nickname: 'Bé Trống',
  avatarId: '4',
  ageBand: 'Age_6_8',
  status: 'Active',
);

Future<(_FakeHome, _FakeLearning)> _pump(
  WidgetTester tester, {
  List<ChildProfileDto> children = const [_an, _binh, _draft],
  Size size = const Size(412, 915),
  _FakeHome? home,
  _FakeLearning? learning,
  List<int>? handed,
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  final h = home ?? _FakeHome();
  final l = learning ?? _FakeLearning();
  final container = ProviderContainer(
    retry: (_, _) => null,
    overrides: [
      childProfileRepositoryProvider.overrideWithValue(_FakeChildren(children)),
      homeRepositoryProvider.overrideWithValue(h),
      learningRepositoryProvider.overrideWithValue(l),
    ],
  );
  addTearDown(container.dispose);

  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: MaterialApp.router(
        theme: AppTheme.light(),
        routerConfig: GoRouter(
          initialLocation: '/learning',
          routes: [
            GoRoute(
              path: '/learning',
              builder: (_, _) => LearningScreen(
                handover: (_, _, child) async => handed?.add(child.id),
              ),
            ),
            GoRoute(
              path: '/kids',
              builder: (_, _) => Scaffold(
                appBar: AppBar(leading: const BackButton()),
                body: const Text('MANAGE'),
              ),
              routes: [
                GoRoute(
                  path: 'new',
                  builder: (_, _) => const Scaffold(body: Text('NEW_CHILD')),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return (h, l);
}

/// Mở bảng các lần đọc của truyện rồi bảng chi tiết của lần có chữ [ordinal].
/// Cuộn tới dòng lần đọc (danh sách lười) rồi bấm.
Future<void> _tapRun(WidgetTester tester, String ordinal) async {
  await tester.scrollUntilVisible(
    _run(ordinal),
    200,
    scrollable: find.byType(Scrollable).last,
  );
  await tester.ensureVisible(_run(ordinal));
  await tester.pumpAndSettle();
  await tester.tap(_run(ordinal));
  await tester.pumpAndSettle();
}

/// Dòng một lần đọc trong chi tiết truyện (không lẫn với tiêu đề "Lần gần nhất · Lần N").
Finder _run(String ordinal) =>
    find.textContaining(RegExp('^${RegExp.escape(ordinal)}'));

/// Cuộn tới nút mở bảng các lần đọc (ví dụ "3 lần đọc") rồi bấm.
Future<void> _tapStoryRuns(WidgetTester tester, String runs) async {
  final button = find.text(runs);
  await tester.scrollUntilVisible(
    button,
    200,
    scrollable: find.byType(Scrollable).last,
  );
  await tester.ensureVisible(button);
  await tester.pumpAndSettle();
  await tester.tap(button);
  await tester.pumpAndSettle();
}

Future<void> _openSession(
  WidgetTester tester,
  String runs,
  String ordinal,
) async {
  await _tapStoryRuns(tester, runs);
  await _tapRun(tester, ordinal);
}

Future<void> _openTab(WidgetTester tester, String label) async {
  // Thanh tab cuộn ngang: kéo tab vào màn hình trước khi bấm.
  final tab = find.descendant(
    of: find.byType(TabBar),
    matching: find.text(label),
  );
  await tester.ensureVisible(tab);
  await tester.pumpAndSettle();
  await tester.tap(tab);
  await tester.pumpAndSettle();
}

void main() {
  navigationTests();
  testWidgets('3 tab hiện; Tổng quan đúng số liệu; bé Nháp không hiện', (
    tester,
  ) async {
    await _pump(tester);

    for (final t in ['Tổng quan', 'Lộ trình', 'Kết quả đọc']) {
      expect(
        find.descendant(of: find.byType(TabBar), matching: find.text(t)),
        findsOneWidget,
      );
    }
    expect(find.text('Bé Nháp'), findsNothing);

    expect(find.text('2/5'), findsWidgets); // ô Lộ trình + thanh tiến độ
    expect(find.text('7'), findsOneWidget); // Đã đọc xong
    expect(find.text('3'), findsOneWidget); // Bé kể lại
    expect(find.text('Điều ước chờ'), findsNothing);
    expect(find.text('Điều ước'), findsNothing);
    expect(find.text('Đang đọc của bé 1'), findsOneWidget);
    // Truyện tiếp theo theo position.
    final a = tester.getTopLeft(find.text('Chờ A')).dy;
    final b = tester.getTopLeft(find.text('Chờ B')).dy;
    expect(a, lessThan(b));
    expect(find.text('Đọc xong 1'), findsOneWidget);
    expect(find.text('⭐ Câu đố 80%'), findsWidgets);
  });

  testWidgets('Lộ trình chỉ xem: các nhóm và bỏ qua thu gọn', (tester) async {
    await _pump(tester);
    await _openTab(tester, 'Lộ trình');

    expect(find.text('Tiếp theo'), findsOneWidget);
    expect(find.text('Đã đọc 1'), findsOneWidget);
    expect(find.text('Đã gỡ hoặc bỏ qua'), findsOneWidget);
    expect(find.text('Bị bỏ qua'), findsNothing);
    await tester.tap(find.text('Xem danh sách'));
    await tester.pumpAndSettle();
    expect(find.text('Bị bỏ qua'), findsOneWidget);
    expect(find.text('Không hợp tuổi'), findsOneWidget);
    expect(find.byIcon(Icons.delete_outline_rounded), findsNothing);
  });

  testWidgets(
    'Ô "Bé kể lại" mở Kết quả đọc; chi tiết lần đọc có phần kể lại, xoá có popup',
    (tester) async {
      final home = _FakeHome()..items = _richItems();
      final (_, learning) = await _pump(tester, home: home);

      await tester.tap(find.text('Bé kể lại').first);
      await tester.pumpAndSettle();
      expect(find.text('Rùa Con'), findsOneWidget);
      await _openSession(tester, '3 lần đọc', 'Lần 3 ·');

      expect(find.text('Sóc Bông · Lần 3'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Kể lại Sóc Bông'),
        200,
        scrollable: find.byType(Scrollable).last,
      );
      expect(find.text('Sóc leo cây cao'), findsOneWidget);
      expect(find.byTooltip('Nghe bé kể lại'), findsOneWidget);

      await tester.ensureVisible(find.byTooltip('Xoá phần kể lại').first);
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Xoá phần kể lại').first);
      await tester.pumpAndSettle();
      expect(find.text('Xoá phần kể lại?'), findsOneWidget);

      // Huỷ thì không xoá.
      await tester.tap(find.text('Huỷ'));
      await tester.pumpAndSettle();
      expect(learning.deleted, isEmpty);

      await tester.tap(find.byTooltip('Xoá phần kể lại').first);
      await tester.pumpAndSettle();
      await tester.tap(
        find.descendant(of: find.byType(Dialog), matching: find.text('Xoá')),
      );
      await tester.pumpAndSettle();

      expect(learning.deleted, [31]);
      expect(find.text('Đã xoá phần kể lại.'), findsOneWidget);
      expect(find.text('Kể lại Sóc Bông'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Gộp theo truyện: 3 lần đọc cùng storyId thành một ô', (
    tester,
  ) async {
    final home = _FakeHome()..items = _richItems();
    await _pump(tester, home: home);
    await _openTab(tester, 'Kết quả đọc');

    expect(find.text('3 lần đọc'), findsOneWidget);
    expect(find.text('1 lần đọc'), findsOneWidget);
    expect(find.text('Sóc Bông'), findsOneWidget);
    expect(find.text('Rùa Con'), findsOneWidget);
    // Chip của lần gần nhất, không phải của lần cũ.
    expect(find.text('⭐ Câu đố 90%'), findsOneWidget);
  });

  testWidgets(
    'Lần đọc cũ ở trang sau: nút theo readCount, bảng tải đủ theo storyId',
    (tester) async {
      final rich = _richItems();
      final home = _FakeHome()
        ..items = [rich.first.copyWith(readCount: 3), rich.last]
        ..storyItems = rich;
      await _pump(tester, home: home);
      await _openTab(tester, 'Kết quả đọc');

      expect(find.text('3 lần đọc'), findsOneWidget);
      await _tapStoryRuns(tester, '3 lần đọc');
      expect(home.calls, contains('feedback:1:story:7'));
      for (final n in [3, 2, 1]) {
        expect(_run('Lần $n ·'), findsOneWidget);
      }
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Bảng lần đọc: thứ tự, lần dừng giữa chừng, mở / đóng lại nhiều lần',
    (tester) async {
      final home = _FakeHome()..items = _richItems();
      await _pump(tester, home: home);
      await _openTab(tester, 'Kết quả đọc');

      for (var round = 0; round < 2; round++) {
        await _tapStoryRuns(tester, '3 lần đọc');
        expect(_run('Lần 3 ·'), findsOneWidget);
        expect(_run('Lần 2 ·'), findsOneWidget);
        expect(_run('Lần 1 ·'), findsOneWidget);
        expect(find.text('Dừng ở 3/8 trang'), findsOneWidget);

        // Lần dừng giữa chừng: có chip, không có phần cảm nhận.
        await _tapRun(tester, 'Lần 2 ·');
        expect(find.text('Sóc Bông · Lần 2'), findsOneWidget);
        expect(find.text('Đã dừng giữa chừng'), findsOneWidget);
        expect(find.text('Cảm nhận'), findsNothing);
        await tester.tap(find.byTooltip('Đóng').last);
        await tester.pumpAndSettle();
        await tester.tap(find.byTooltip('Đóng').last);
        await tester.pumpAndSettle();
        expect(find.byTooltip('Đóng'), findsNothing);
      }
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Chi tiết truyện: vòng lần gần nhất, vòng câu đố tốt nhất, dòng số liệu từng lần',
    (tester) async {
      ParentListeningFeedbackDto done(int id) => ParentListeningFeedbackDto(
        interactionId: id,
        type: 'Checkpoint',
        graded: true,
        choices: const [ParentListeningChoiceDto(isMatch: true)],
      );
      final home = _FakeHome()
        ..items = [
          ParentReadingFeedbackItemDto(
            sessionId: 2,
            storyId: 7,
            title: 'Sóc Bông',
            completedAt: DateTime.utc(2026, 11, 14),
            status: 'Completed',
            pagesCompleted: 8,
            totalPages: 8,
            readOrdinal: 2,
            readCount: 2,
            quizTotalQuestions: 5,
            quizRunCount: 3,
            quizBestPercent: 90,
            listeningInteractions: [done(1), done(2)],
            skippedListeningInteractions: const [
              ParentSkippedListeningDto(
                interactionId: 3,
                type: 'Checkpoint',
                graded: true,
              ),
              ParentSkippedListeningDto(
                interactionId: 4,
                type: 'RolePlay',
                graded: true,
              ),
            ],
          ),
          ParentReadingFeedbackItemDto(
            sessionId: 1,
            storyId: 7,
            title: 'Sóc Bông',
            startedAt: '2026-11-10T01:00:00Z',
            status: 'Abandoned',
            pagesCompleted: 3,
            totalPages: 8,
            readOrdinal: 1,
            readCount: 2,
            quizTotalQuestions: 5,
            quizRunCount: 3,
            quizBestPercent: 90,
          ),
        ];
      await _pump(tester, home: home, size: const Size(412, 1600));
      await _openTab(tester, 'Kết quả đọc');
      await tester.tap(find.text('2 lần đọc'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Lần tốt nhất · Lần 2'), findsOneWidget);
      expect(find.text('Tốt nhất'), findsOneWidget); // chip ở dòng lần tốt nhất
      // Vòng của lần tốt nhất (cũng là lần mới nhất ở đây): Đọc 100%, Tương tác 50% (2 đúng ngay + 2 chưa làm), Câu đố tốt nhất 90%.
      expect(find.text('100%'), findsOneWidget);
      expect(find.text('50%'), findsOneWidget);
      expect(find.text('2/4 câu'), findsNWidgets(2));
      expect(find.text('Câu đố'), findsOneWidget);
      expect(find.text('90%'), findsOneWidget);
      expect(find.text('Tốt nhất · 3 lần làm'), findsOneWidget);
      // Hai dòng lần đọc có số liệu; lần dừng giữa chừng có chip.
      expect(find.text('Đọc 100% · Tương tác 50%'), findsOneWidget);
      expect(find.text('Đọc 38%'), findsOneWidget);
      expect(find.text('Dừng ở 3/8 trang'), findsOneWidget);

      await _tapRun(tester, 'Lần 1 ·');
      expect(find.text('Sóc Bông · Lần 1'), findsOneWidget);
    },
  );

  testWidgets(
    'Chi tiết truyện: vòng theo lần đọc tốt nhất, không phải lần mới nhất',
    (tester) async {
      ParentReadingFeedbackItemDto run(int id, int pages, int ordinal) =>
          ParentReadingFeedbackItemDto(
            sessionId: id,
            storyId: 7,
            title: 'Sóc Bông',
            completedAt: DateTime.utc(2026, 11, id),
            status: 'Completed',
            pagesCompleted: pages,
            totalPages: 8,
            readOrdinal: ordinal,
            readCount: 2,
          );
      final home = _FakeHome()..items = [run(14, 3, 2), run(10, 8, 1)];
      await _pump(tester, home: home, size: const Size(412, 1600));
      await _openTab(tester, 'Kết quả đọc');
      await tester.tap(find.text('2 lần đọc'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Lần tốt nhất · Lần 1'), findsOneWidget);
      expect(
        find.text('100%'),
        findsNWidgets(2),
      ); // Đọc 100% và Hoàn thành 100%
      expect(find.text('8/8 trang'), findsOneWidget);
      // Chip "Tốt nhất" chỉ ở dòng Lần 1; chip "Lần gần nhất" vẫn ở đầu bảng.
      expect(
        find.descendant(
          of: find.ancestor(
            of: _run('Lần 1 ·'),
            matching: find.byType(InkWell),
          ),
          matching: find.text('Tốt nhất'),
        ),
        findsOneWidget,
      );
      expect(find.text('Tốt nhất'), findsOneWidget);
      // Chip đầu bảng + dòng trên ô truyện nằm dưới bảng.
      expect(find.textContaining('Lần gần nhất'), findsNWidgets(2));
    },
  );

  testWidgets(
    'Chi tiết truyện: mọi lần 0% thì không có "tốt nhất", dùng lần gần nhất',
    (tester) async {
      ParentReadingFeedbackItemDto run(int id, int ordinal) =>
          ParentReadingFeedbackItemDto(
            sessionId: id,
            storyId: 7,
            title: 'Sóc Bông',
            completedAt: DateTime.utc(2026, 11, id),
            status: 'Completed',
            totalPages: 8,
            readOrdinal: ordinal,
            readCount: 2,
          );
      final home = _FakeHome()..items = [run(14, 2), run(10, 1)];
      await _pump(tester, home: home, size: const Size(412, 1600));
      await _openTab(tester, 'Kết quả đọc');
      await tester.tap(find.text('2 lần đọc'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Lần gần nhất · Lần 2'), findsOneWidget);
      expect(find.textContaining('Lần tốt nhất'), findsNothing);
      expect(find.text('Tốt nhất'), findsNothing);
    },
  );

  testWidgets('Chi tiết lần đọc đầy đủ các mục theo dữ liệu', (tester) async {
    final home = _FakeHome()..items = _richItems();
    final (_, learning) = await _pump(
      tester,
      home: home,
      size: const Size(412, 2400),
    );
    await _openTab(tester, 'Kết quả đọc');
    await _openSession(tester, '3 lần đọc', 'Lần 3 ·');

    for (final t in [
      'Tóm tắt',
      'Cảm nhận',
      'Câu đố của truyện',
      'Bé trả lời',
      'Kể lại',
    ]) {
      expect(find.text(t), findsOneWidget, reason: t);
    }
    // Nhãn "Từ mới" có cả ở thẻ tổng quan đọc phía sau và mục trong chi tiết lần đọc.
    expect(find.text('Từ mới'), findsNWidgets(2));
    // Tiêu đề mục + tiêu đề vòng phần trăm, và vòng của bảng truyện nằm dưới.
    expect(find.text('Đọc to'), findsNWidgets(3));
    expect(find.text('83%'), findsNWidgets(2));
    expect(find.text('8/8 trang'), findsNWidgets(2));
    expect(find.text('5 phút'), findsOneWidget);
    expect(find.text('+20 EXP'), findsOneWidget);
    expect(find.text('Nghe là chính'), findsOneWidget);
    expect(find.text('“Con thích sóc”'), findsOneWidget);
    expect(find.text('Sóc nhảy qua suối'), findsOneWidget);
    expect(find.text('2 đoạn · 3 lần thử'), findsOneWidget);
    expect(find.text('4 chữ cần đọc lại'), findsOneWidget);
    expect(find.text('Tốt nhất 88%'), findsOneWidget);
    expect(find.text('2 lần làm'), findsOneWidget);
    expect(find.text('Gần nhất 60%'), findsOneWidget);
    expect(find.text('suối'), findsOneWidget);
    expect(find.text('“Vì có hạt dẻ”'), findsOneWidget);
    expect(learning.calls, contains('reflection:1:103'));
  });

  testWidgets('Kết quả đọc mở câu bé trả lời; tải thêm khi cuộn', (
    tester,
  ) async {
    final home = _FakeHome()..feedbackTotal = 25;
    await _pump(tester, home: home);
    await _openTab(tester, 'Kết quả đọc');

    expect(find.text('Đọc xong 1'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Đọc xong 25'),
      300,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.pumpAndSettle();
    expect(home.calls, contains('feedback:1:2'));
    expect(find.text('Đọc xong 25'), findsOneWidget);
  });

  // Tab Điều ước tạm ẩn khỏi màn Học tập: dựng thẳng widget để giữ test cho lúc bật lại.
  testWidgets('LearningWishesTab hiện danh sách, chỉ điều ước chờ có nút mở web', (
    tester,
  ) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          learningRepositoryProvider.overrideWithValue(_FakeLearning()),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const Scaffold(body: LearningWishesTab(child: _an)),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Nhân vật: Thỏ con'), findsOneWidget);
    expect(find.text('Nơi chốn: Khu rừng'), findsOneWidget);
    expect(find.text('Đang chờ'), findsOneWidget);
    expect(find.text('Đã có truyện'), findsOneWidget);
    expect(find.byTooltip('Xử lý trên web'), findsOneWidget);
  });

  testWidgets('Bé không có dữ liệu: các tab hiện trạng thái rỗng', (
    tester,
  ) async {
    await _pump(tester, children: const [_trong]);

    expect(find.text('Lộ trình đang trống'), findsOneWidget);
    expect(find.text('Bé Trống chưa đọc xong truyện nào'), findsOneWidget);
    await _openTab(tester, 'Lộ trình');
    expect(find.text('Chưa có truyện nào chờ Bé Trống đọc.'), findsOneWidget);
    await _openTab(tester, 'Kết quả đọc');
    expect(find.text('Bé Trống chưa đọc xong truyện nào'), findsOneWidget);
  });

  testWidgets('Không có bé đang hoạt động', (tester) async {
    await _pump(tester, children: const [_draft]);
    expect(find.text('Chưa có bé nào đang hoạt động'), findsOneWidget);
    expect(find.byType(TabBar), findsNothing);
  });

  testWidgets('Lỗi tải → trạng thái lỗi, Thử lại thì tải lại được', (
    tester,
  ) async {
    final home = _FakeHome()..failFeedback = true;
    await _pump(tester, home: home);
    await _openTab(tester, 'Kết quả đọc');

    expect(find.text('Chưa tải được truyện bé đã đọc'), findsOneWidget);
    expect(find.text('Không tải được truyện bé đã đọc.'), findsOneWidget);

    home.failFeedback = false;
    await tester.tap(find.text('Thử lại'));
    await tester.pumpAndSettle();
    expect(find.text('Đọc xong 1'), findsOneWidget);
  });

  testWidgets('Đổi bé thì dữ liệu đổi; chuyển tab đi/về không gọi lại API', (
    tester,
  ) async {
    final (home, learning) = await _pump(tester);
    final before = [...home.calls, ...learning.calls];
    expect(
      before.where((c) => c.endsWith(':1') || c.contains(':1:')),
      isNotEmpty,
    );

    for (final t in ['Lộ trình', 'Kết quả đọc', 'Tổng quan']) {
      await _openTab(tester, t);
    }
    expect([...home.calls, ...learning.calls], before);

    await tester.tap(find.text('Bé Bình'));
    await tester.pumpAndSettle();
    expect(find.text('Đang đọc của bé 2'), findsOneWidget);
    expect(find.text('Đang đọc của bé 1'), findsNothing);
    expect(home.calls, containsAll(['roadmap:2', 'feedback:2:1']));
    expect(learning.calls, contains('summaries:2'));
  });

  testWidgets(
    'Kết quả đọc hiện 2 biểu đồ cảm xúc khi có feelingCounts và emotionCounts',
    (tester) async {
      final learning = _FakeLearning(
        overviewJson: const <String, dynamic>{
          'feelingCounts': {'VeryLike': 2, 'Like': 1},
          'emotionCounts': {'Happy': 3},
        },
      );
      await _pump(tester, learning: learning);
      await _openTab(tester, 'Kết quả đọc');
      await tester.pumpAndSettle();

      expect(find.text('Mức thích truyện'), findsOneWidget);
      expect(find.text('Cảm xúc sau khi đọc'), findsOneWidget);
      expect(find.descendant(of: find.byType(LearningEmotionPie), matching: find.text('😍 Rất thích')), findsOneWidget);
      expect(find.descendant(of: find.byType(LearningEmotionPie), matching: find.text('😄 Vui')), findsOneWidget);
      expect(find.text('Rất thích · 2'), findsNothing);
    },
  );

  testWidgets('Kết quả đọc hiện thông báo rỗng khi chưa có cảm xúc nào', (
    tester,
  ) async {
    await _pump(tester);
    await _openTab(tester, 'Kết quả đọc');
    await tester.pumpAndSettle();

    expect(find.text('Bé chưa chọn cảm xúc nào.'), findsOneWidget);
    expect(find.text('Mức thích truyện'), findsNothing);
  });

  for (final size in const [
    Size(320, 640),
    Size(360, 740),
    Size(390, 844),
    Size(1024, 768),
  ]) {
    testWidgets('Không tràn ở ${size.width.toInt()}x${size.height.toInt()}', (
      tester,
    ) async {
      final home = _FakeHome()..items = _richItems();
      await _pump(tester, size: size, home: home);
      expect(tester.takeException(), isNull);
      for (final t in ['Lộ trình', 'Kết quả đọc', 'Tổng quan']) {
        await _openTab(tester, t);
        expect(tester.takeException(), isNull, reason: 'tab $t');
      }
      await _openTab(tester, 'Kết quả đọc');
      expect(tester.takeException(), isNull, reason: 'lưới');
      await _tapStoryRuns(tester, '3 lần đọc');
      expect(tester.takeException(), isNull, reason: 'bảng lần đọc');
      await _tapRun(tester, 'Lần 3 ·');
      expect(find.text('Sóc Bông · Lần 3'), findsOneWidget);
      expect(tester.takeException(), isNull, reason: 'chi tiết lần đọc');
    });
  }
}

void navigationTests() {
  testWidgets('Vào học: giao máy cho đúng bé đang chọn', (tester) async {
    final handed = <int>[];
    await _pump(tester, handed: handed);

    await tester.tap(find.bySemanticsLabel('Cho Bé An vào học'));
    await tester.pumpAndSettle();
    expect(handed, [1]);

    await tester.tap(find.text('Bé Bình'));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel('Cho Bé Bình vào học'));
    await tester.pumpAndSettle();
    expect(handed, [1, 2]);
  });

  testWidgets('⚙ mở Quản lý bé, Back quay về Học tập', (tester) async {
    await _pump(tester);
    await tester.tap(find.bySemanticsLabel('Quản lý bé'));
    await tester.pumpAndSettle();
    expect(find.text('MANAGE'), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.byType(TabBar), findsOneWidget);
  });

  testWidgets('Không có bé đang hoạt động: nút Quản lý bé / Thêm bé', (
    tester,
  ) async {
    await _pump(tester, children: const [_draft]);
    await tester.tap(find.text('Thêm bé'));
    await tester.pumpAndSettle();
    expect(find.text('NEW_CHILD'), findsOneWidget);
  });
}
