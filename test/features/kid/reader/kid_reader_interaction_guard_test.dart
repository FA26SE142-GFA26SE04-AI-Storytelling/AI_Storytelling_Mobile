import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/kid/data/kid_reading_repository.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_interaction_screen.dart';
import 'package:ai_storytelling_mobile/features/kid/reader/kid_reader_controller.dart';
import 'package:ai_storytelling_mobile/features/kid/reader/kid_read_aloud_practice_page.dart';
import 'package:ai_storytelling_mobile/features/kid/reader/kid_reader_bottom_bar.dart';
import 'package:ai_storytelling_mobile/features/kid/reader/kid_reader_screen.dart';
import 'package:ai_storytelling_mobile/models/child_interaction_dto.dart';
import 'package:ai_storytelling_mobile/models/child_reading_dto.dart';

class _FakeRepo extends Fake implements KidReadingRepository {
  _FakeRepo({
    required this.storyId,
    required this.scene0Text,
    required this.scene1Text,
    this.withInteraction = true,
    this.practice,
  });

  /// false: cảnh 0 không có tương tác nên lật trang tự do.
  final bool withInteraction;
  final ReadAloudPractice? practice;

  final int storyId;
  final String scene0Text;
  final String scene1Text;

  @override
  Future<ReadingStarted> start({
    String? storyId,
    String? communitySubmissionId,
  }) async {
    return ReadingStarted(
      sessionId: 100,
      storyId: this.storyId,
      lastPage: 1, // 1-based index tương ứng currentPage = 0
      lastReadingMode: 'ReadFirst', // Chế độ thủ công (manual)
    );
  }

  @override
  Future<ReadingContent> content(String sessionId) async {
    return ReadingContent(
      sessionId: 100,
      storyId: storyId,
      title: 'Truyện kiểm thử tương tác',
      readAloudPractice: practice,
      scenes: [
        ReadingScene(
          sceneId: 1,
          sceneIndex: 0,
          text: scene0Text,
          interaction: !withInteraction
              ? null
              : const ReadingInteraction(
                  id: 5,
                  type: 'FillBlank',
                  maskedSentence: 'Mẹ ___ cơm',
                  hint: 'nấu',
                  prompt: 'Điền từ thích hợp vào chỗ trống',
                ),
          segments: const [], // Không có audio để không kích hoạt just_audio
        ),
        ReadingScene(
          sceneId: 2,
          sceneIndex: 1,
          text: scene1Text,
          interaction: null,
          segments: const [],
        ),
      ],
    );
  }

  @override
  Future<ListeningAttemptResult> attemptInteraction(
    String sessionId,
    int interactionId,
    ListeningAttemptRequest request,
  ) async {
    return const ListeningAttemptResult(
      interactionId: 5,
      type: 'FillBlank',
      matched: true,
      feedback: 'Đúng rồi!',
    );
  }

  @override
  Future<ReadingProgress> progress(
    String sessionId, {
    required int page,
    required String readingMode,
    required int addedSeconds,
  }) async {
    return ReadingProgress(
      sessionId: 100,
      page: page,
      readingMode: readingMode,
      timeSpentSeconds: addedSeconds,
    );
  }

  @override
  Future<void> event(
    String sessionId, {
    required String eventType,
    String? payload,
  }) async {}

  @override
  Future<ReadingSignal> signal(String sessionId) async {
    return const ReadingSignal(shouldExit: false, sessionStatus: 'Active');
  }

  @override
  Future<ReadingFlags> bookmark(String sessionId, {required bool value}) async {
    return ReadingFlags(isBookmarked: value);
  }

  @override
  Future<ReadingFlags> favorite(String sessionId, {required bool value}) async {
    return ReadingFlags(isFavorited: value);
  }

  @override
  Future<ReadingCompleted> complete(String sessionId) async {
    return const ReadingCompleted(sessionId: 100, storyId: 1);
  }

  // Như API thật: lỗi về sau, không ném ngay trong initState của màn sau khi đọc.
  @override
  Future<ChildStoryReflection> reflection(int sessionId) async =>
      throw UnimplementedError();

  @override
  Future<ChildQuiz> quiz(String sessionId) async => throw UnimplementedError();
}

Future<void> _pumpFrames(WidgetTester tester, {int count = 5}) async {
  for (var i = 0; i < count; i++) {
    await tester.pump(const Duration(milliseconds: 500));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('com.ryanheise.just_audio.methods'),
      (MethodCall methodCall) async => null,
    );
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
      const MethodChannel('com.ryanheise.just_audio.methods'),
      null,
    );
  });

  group('KidReader Interaction Guard', () {
    testWidgets('chặn lật bằng nút ▶ khi chưa trả lời', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.reset);

      final fakeRepo = _FakeRepo(
        storyId: 1,
        scene0Text: 'Cảnh 0: Bé đi học',
        scene1Text: 'Cảnh 1: Bé về nhà',
      );

      final container = ProviderContainer(
        overrides: [
          kidReadingRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: AppTheme.light(),
            home: const KidReaderScreen(storyId: '1'),
          ),
        ),
      );

      await _pumpFrames(tester);

      // Trang 0 đang hiển thị
      expect(container.read(kidReaderControllerProvider('1')).currentPage, 0);

      // Bấm nút chuyển sang trang sau (icon Icons.arrow_forward_ios_rounded trong bottom bar)
      await tester.tap(find.byIcon(Icons.arrow_forward_ios_rounded));
      await _pumpFrames(tester);

      // Expect: Có KidInteractionScreen trên màn hình
      expect(find.byType(KidInteractionScreen), findsOneWidget);

      // Expect: Trang hiện tại vẫn là cảnh 0 (không phải cảnh 1)
      expect(container.read(kidReaderControllerProvider('1')).currentPage, 0);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 6));
      await tester.pump(const Duration(minutes: 1));
      container.dispose();
    });

    testWidgets('chặn vuốt', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.reset);

      final fakeRepo = _FakeRepo(
        storyId: 1,
        scene0Text: 'Cảnh 0: Bé đi học',
        scene1Text: 'Cảnh 1: Bé về nhà',
      );

      final container = ProviderContainer(
        overrides: [
          kidReadingRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: AppTheme.light(),
            home: const KidReaderScreen(storyId: '1'),
          ),
        ),
      );

      await _pumpFrames(tester);

      // Trang 0 đang hiển thị
      expect(container.read(kidReaderControllerProvider('1')).currentPage, 0);

      // Vuốt sang trái trên PageView
      await tester.fling(find.byType(PageView), const Offset(-400, 0), 1000);
      await _pumpFrames(tester);

      // Expect: Vẫn mở KidInteractionScreen và vẫn ở cảnh 0
      expect(find.byType(KidInteractionScreen), findsOneWidget);
      expect(container.read(kidReaderControllerProvider('1')).currentPage, 0);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 6));
      await tester.pump(const Duration(minutes: 1));
      container.dispose();
    });

    testWidgets('trả lời rồi bấm Đọc tiếp thì lật', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.reset);

      final fakeRepo = _FakeRepo(
        storyId: 1,
        scene0Text: 'Cảnh 0: Bé đi học',
        scene1Text: 'Cảnh 1: Bé về nhà',
      );

      final container = ProviderContainer(
        overrides: [
          kidReadingRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: AppTheme.light(),
            home: const KidReaderScreen(storyId: '1'),
          ),
        ),
      );

      await _pumpFrames(tester);

      // Mở tương tác
      await tester.tap(find.byIcon(Icons.arrow_forward_ios_rounded));
      await _pumpFrames(tester);
      expect(find.byType(KidInteractionScreen), findsOneWidget);

      // Nhập đáp án 'cơm' vào TextField của FillBlank
      await tester.enterText(find.byType(TextField), 'cơm');
      await tester.pump(const Duration(milliseconds: 100));

      // Bấm nút 'Xong'
      await tester.tap(find.text('Xong'));
      await _pumpFrames(tester);

      // Bấm 'Đọc tiếp' trong feedback bar
      expect(find.text('Đọc tiếp'), findsOneWidget);
      await tester.tap(find.text('Đọc tiếp'));
      await tester.pump(const Duration(milliseconds: 500));
      await _pumpFrames(tester);
      await tester.pump(const Duration(milliseconds: 500));

      // Expect: Màn tương tác đóng, trang hiện tại chuyển sang cảnh 1
      expect(find.byType(KidInteractionScreen), findsNothing);
      expect(container.read(kidReaderControllerProvider('1')).currentPage, 1);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 6));
      await tester.pump(const Duration(minutes: 1));
      container.dispose();
    });

    testWidgets('Đóng (✕) sau khi bấm ▶ thì ở lại cảnh 0, không đọc tiếp', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(390, 844);
      addTearDown(tester.view.reset);

      final fakeRepo = _FakeRepo(
        storyId: 1,
        scene0Text: 'Cảnh 0: Bé đi học',
        scene1Text: 'Cảnh 1: Bé về nhà',
      );

      final container = ProviderContainer(
        overrides: [
          kidReadingRepositoryProvider.overrideWithValue(fakeRepo),
        ],
      );

      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: AppTheme.light(),
            home: const KidReaderScreen(storyId: '1'),
          ),
        ),
      );

      await _pumpFrames(tester);

      // Trang 0 đang hiển thị
      expect(container.read(kidReaderControllerProvider('1')).currentPage, 0);

      // Bấm ▶
      await tester.tap(find.byIcon(Icons.arrow_forward_ios_rounded));
      await _pumpFrames(tester);

      // Expect: Có KidInteractionScreen trên màn hình
      expect(find.byType(KidInteractionScreen), findsOneWidget);

      // Back của máy: đóng mà không tự đọc tiếp (nút X giờ là "Để sau": bỏ qua và đọc tiếp)
      await tester.binding.handlePopRoute();
      await tester.pump(const Duration(milliseconds: 500));
      await _pumpFrames(tester);
      await tester.pump(const Duration(milliseconds: 500));

      // Expect: Màn tương tác đóng, vẫn ở cảnh 0
      expect(find.byType(KidInteractionScreen), findsNothing);
      expect(container.read(kidReaderControllerProvider('1')).currentPage, 0);

      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 6));
      await tester.pump(const Duration(minutes: 1));
      container.dispose();
    });
  });


  group('KidReader chế độ Cả trang', () {
    final orientationCalls = <List<String>>[];

    setUp(() {
      orientationCalls.clear();
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, (call) async {
            if (call.method == 'SystemChrome.setPreferredOrientations') {
              orientationCalls.add(List<String>.from(call.arguments as List));
            }
            return null;
          });
    });

    tearDown(() {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null);
    });

    const landscape = [
      'DeviceOrientation.landscapeLeft',
      'DeviceOrientation.landscapeRight',
    ];

    late ProviderContainer container;

    Future<void> pumpReader(
      WidgetTester tester,
      Size size, {
      bool withInteraction = false,
      ReadAloudPractice? practice,
    }) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = size;
      addTearDown(tester.view.reset);
      container = ProviderContainer(
        overrides: [
          kidReadingRepositoryProvider.overrideWithValue(
            _FakeRepo(
              storyId: 1,
              scene0Text: 'Cảnh 0: Bé đi học',
              scene1Text: 'Cảnh 1: Bé về nhà',
              withInteraction: withInteraction,
              practice: practice,
            ),
          ),
        ],
      );
      await tester.pumpWidget(
        UncontrolledProviderScope(
          container: container,
          child: MaterialApp(
            theme: AppTheme.light(),
            home: const KidReaderScreen(storyId: '1'),
          ),
        ),
      );
      await _pumpFrames(tester);
    }

    /// Huỷ màn đọc rồi cho mọi timer chạy hết (timer còn sót sẽ làm test fail).
    Future<void> leave(WidgetTester tester) async {
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 6));
      await tester.pump(const Duration(minutes: 1));
      container.dispose();
    }

    double topBarOpacity(WidgetTester tester) => tester
        .widget<AnimatedOpacity>(find.byKey(const ValueKey('captionTopBar')))
        .opacity;

    testWidgets('màn dọc 390x844 có nút Cả trang; bật xoay ngang, tắt về dọc, rời màn trả đủ hướng', (
      tester,
    ) async {
      await pumpReader(tester, const Size(390, 844));
      expect(find.byIcon(Icons.fit_screen_rounded), findsOneWidget);
      expect(orientationCalls, isEmpty);

      await tester.tap(find.byIcon(Icons.fit_screen_rounded));
      await tester.pump(const Duration(milliseconds: 400));
      expect(orientationCalls.last, landscape);
      expect(find.byKey(const ValueKey('captionTopBar')), findsOneWidget);

      await tester.tap(find.byIcon(Icons.fit_screen_rounded));
      await tester.pump(const Duration(milliseconds: 400));
      expect(orientationCalls.last, ['DeviceOrientation.portraitUp']);
      expect(find.byKey(const ValueKey('captionTopBar')), findsNothing);

      await leave(tester);
      expect(orientationCalls.last, hasLength(4)); // DeviceOrientation.values
    });

    testWidgets('đang Cả trang (ngang) mà đọc xong truyện thì xoay về dọc', (
      tester,
    ) async {
      await pumpReader(tester, const Size(390, 844));
      await tester.tap(find.byIcon(Icons.fit_screen_rounded));
      await tester.pump(const Duration(milliseconds: 400));
      expect(orientationCalls.last, landscape);

      await container
          .read(kidReaderControllerProvider('1').notifier)
          .complete();
      await tester.pump(const Duration(milliseconds: 400));
      expect(orientationCalls.last, ['DeviceOrientation.portraitUp']);

      await leave(tester);
    });

    testWidgets('thanh lật trang giữ nguyên kích thước khi vào Cả trang', (
      tester,
    ) async {
      await pumpReader(tester, const Size(844, 390));
      final normal = tester.getSize(find.byType(KidReaderBottomBar));
      await tester.tap(find.byIcon(Icons.fit_screen_rounded));
      await tester.pump(const Duration(milliseconds: 400));
      expect(tester.getSize(find.byType(KidReaderBottomBar)), normal);
      await leave(tester);
    });

    testWidgets('Cả trang nằm trong vùng an toàn: tai thỏ trái hoặc phải 40px', (
      tester,
    ) async {
      for (final side in ['left', 'right']) {
        await pumpReader(tester, const Size(844, 390));
        tester.view.viewPadding = FakeViewPadding(
          left: side == 'left' ? 40 : 0,
          right: side == 'right' ? 40 : 0,
        );
        await tester.tap(find.byIcon(Icons.fit_screen_rounded));
        await tester.pump(const Duration(milliseconds: 400));
        final closeBox = tester.getRect(find.byIcon(Icons.close_rounded));
        final favBox = tester.getRect(find.byIcon(Icons.favorite_border_rounded));
        final caption = tester.getRect(find.text('Cảnh 0: Bé đi học'));
        final bar = tester.getRect(find.byType(KidReaderBottomBar));
        final picture = tester.getRect(find.byType(PageView));
        if (side == 'left') {
          expect(closeBox.left, greaterThanOrEqualTo(40));
          expect(caption.left, greaterThanOrEqualTo(40));
          expect(bar.left, greaterThanOrEqualTo(40));
          expect(picture.left, greaterThanOrEqualTo(40));
        } else {
          expect(favBox.right, lessThanOrEqualTo(844 - 40));
          expect(caption.right, lessThanOrEqualTo(844 - 40));
          expect(bar.right, lessThanOrEqualTo(844 - 40));
          expect(picture.right, lessThanOrEqualTo(844 - 40));
        }
        await leave(tester);
        tester.view.resetViewPadding();
      }
    });

    testWidgets('thanh dưới gọn (<= 72) ở Cả trang, dọc thường giữ nguyên', (
      tester,
    ) async {
      await pumpReader(tester, const Size(844, 390));
      await tester.tap(find.byIcon(Icons.fit_screen_rounded));
      await tester.pump(const Duration(milliseconds: 400));
      final compact = tester.getSize(find.byType(KidReaderBottomBar)).height;
      expect(compact, lessThanOrEqualTo(72));
      await leave(tester);

      await pumpReader(tester, const Size(390, 844));
      expect(
        tester.getSize(find.byType(KidReaderBottomBar)).height,
        closeTo(89.5, 0.6), // 12 + 64 + 12 + viền 1.5
      );
      await leave(tester);
    });

    testWidgets('chạm tranh đảo ẩn/hiện thanh; không chạm thì tự ẩn sau 5 giây; chạm nút giữ thanh', (
      tester,
    ) async {
      await pumpReader(tester, const Size(844, 390));
      await tester.tap(find.byIcon(Icons.fit_screen_rounded));
      await tester.pump(const Duration(milliseconds: 400));
      expect(topBarOpacity(tester), 1);

      await tester.tapAt(const Offset(400, 190)); // chạm tranh: ẩn ngay
      await tester.pump(const Duration(milliseconds: 400));
      expect(topBarOpacity(tester), 0);
      await tester.tapAt(const Offset(400, 190)); // chạm lại: hiện
      await tester.pump(const Duration(milliseconds: 400));
      expect(topBarOpacity(tester), 1);

      // Chạm nút phụ đề ở giây thứ 4 thì hẹn lại 5 giây.
      await tester.pump(const Duration(seconds: 4));
      await tester.tap(find.byIcon(Icons.subtitles_rounded));
      await tester.pump(const Duration(seconds: 4));
      expect(topBarOpacity(tester), 1);
      await tester.pump(const Duration(seconds: 2));
      expect(topBarOpacity(tester), 0);
      await leave(tester);
    });

    testWidgets('xoay dọc rồi ngang vẫn giữ Cả trang; rời màn khi timer đang chạy', (
      tester,
    ) async {
      await pumpReader(tester, const Size(844, 390));
      await tester.tap(find.byIcon(Icons.fit_screen_rounded));
      await tester.pump(const Duration(milliseconds: 400));

      tester.view.physicalSize = const Size(390, 844);
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byKey(const ValueKey('captionTopBar')), findsOneWidget);
      tester.view.physicalSize = const Size(844, 390);
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byKey(const ValueKey('captionTopBar')), findsOneWidget);
      expect(find.byIcon(Icons.subtitles_rounded), findsOneWidget);

      await leave(tester); // timer 5 giây đang chạy
      expect(orientationCalls.last, hasLength(4));
    });

    testWidgets('bật rồi sang trang luyện đọc: về bố cục thường, quay lại thì vào lại Cả trang', (
      tester,
    ) async {
      await pumpReader(
        tester,
        const Size(844, 390),
        practice: const ReadAloudPractice(
          interactionId: 9,
          text: 'Mèo ngồi trên thảm.',
        ),
      );
      await tester.tap(find.byIcon(Icons.fit_screen_rounded));
      await tester.pump(const Duration(milliseconds: 400));
      expect(find.byKey(const ValueKey('captionTopBar')), findsOneWidget);

      await tester.tap(find.byIcon(Icons.arrow_forward_ios_rounded)); // trang 2
      await _pumpFrames(tester);
      await tester.tap(find.byIcon(Icons.arrow_forward_ios_rounded)); // luyện đọc
      await _pumpFrames(tester);
      expect(find.byType(KidReadAloudPracticePage), findsOneWidget);
      expect(find.byKey(const ValueKey('captionTopBar')), findsNothing);
      expect(find.byIcon(Icons.fit_screen_rounded), findsNothing);

      await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
      await _pumpFrames(tester);
      expect(find.byType(KidReadAloudPracticePage), findsNothing);
      expect(find.byKey(const ValueKey('captionTopBar')), findsOneWidget);
      expect(topBarOpacity(tester), 1);

      await leave(tester);
      expect(orientationCalls.last, hasLength(4));
    });
  });
}
