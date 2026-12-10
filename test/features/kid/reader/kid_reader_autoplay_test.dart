import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/kid/data/kid_reading_repository.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_interaction_screen.dart';
import 'package:ai_storytelling_mobile/features/kid/reader/kid_reader_audio.dart';
import 'package:ai_storytelling_mobile/features/kid/reader/kid_reader_controller.dart';
import 'package:ai_storytelling_mobile/features/kid/reader/kid_reader_screen.dart';
import 'package:ai_storytelling_mobile/models/child_interaction_dto.dart';
import 'package:ai_storytelling_mobile/models/child_reading_dto.dart';

/// Player giả: ghi các URL được phát; [finish] giả lập đọc hết trang.
class _Audio implements KidReaderAudio {
  final _playing = StreamController<bool>.broadcast();
  final plays = <List<String?>>[];
  bool _on = false;
  VoidCallback? _onCompleted;

  bool played(String url) => plays.any((p) => p.contains(url));

  void finish() {
    _on = false;
    _playing.add(false);
    final c = _onCompleted;
    _onCompleted = null;
    c?.call();
  }

  @override
  Stream<bool> get playingStream => _playing.stream;
  @override
  Stream<Duration> get positionStream => const Stream.empty();
  @override
  Duration? get duration => null;
  @override
  bool get isPlaying => _on;

  @override
  Future<void> playUrls(
    List<String?> urls, {
    VoidCallback? onCompleted,
    ValueChanged<int>? onIndexChanged,
  }) async {
    plays.add(urls);
    _on = true;
    _playing.add(true);
    _onCompleted = onCompleted;
    onIndexChanged?.call(0);
  }

  @override
  Future<void> stop() async {
    _onCompleted = null;
    if (_on) {
      _on = false;
      _playing.add(false);
    }
  }

  @override
  void dispose() => _playing.close();
}

class _Repo extends Fake implements KidReadingRepository {
  _Repo({this.withInteraction = false});
  final bool withInteraction;
  int replays = 0;

  @override
  Future<void> replayInteraction(String sessionId, int interactionId) async =>
      replays++;

  @override
  Future<ReadingStarted> start({String? storyId, String? communitySubmissionId}) async =>
      const ReadingStarted(
        sessionId: 100,
        storyId: 1,
        lastPage: 1,
        lastReadingMode: 'ReadFirst', // đọc cùng truyện: không tự phát khi mở trang
      );

  @override
  Future<ReadingContent> content(String sessionId) async => ReadingContent(
    sessionId: 100,
    storyId: 1,
    title: 'Truyện kiểm thử đọc tiếp',
    scenes: [
      for (var i = 0; i < 2; i++)
        ReadingScene(
          sceneId: i + 1,
          sceneIndex: i,
          text: 'Cảnh $i: Bé đi học',
          interaction: i == 0 && withInteraction
              ? const ReadingInteraction(
                  id: 5,
                  type: 'FillBlank',
                  maskedSentence: 'Mẹ ___ cơm',
                  hint: 'nấu',
                  prompt: 'Điền từ thích hợp vào chỗ trống',
                )
              : null,
          segments: [
            ReadingSegment(
              segmentId: 10 + i,
              segmentOrder: 0,
              text: 'Cảnh $i: Bé đi học',
              audioUrl: 'a$i.mp3',
            ),
          ],
        ),
    ],
  );

  @override
  Future<ListeningAttemptResult> attemptInteraction(
    String sessionId,
    int interactionId,
    ListeningAttemptRequest request,
  ) async => const ListeningAttemptResult(
    interactionId: 5,
    type: 'FillBlank',
    matched: true,
    feedback: 'Đúng rồi!',
  );

  @override
  Future<ReadingProgress> progress(
    String sessionId, {
    required int page,
    required String readingMode,
    required int addedSeconds,
  }) async => ReadingProgress(
    sessionId: 100,
    page: page,
    readingMode: readingMode,
    timeSpentSeconds: addedSeconds,
  );

  @override
  Future<void> event(String sessionId, {required String eventType, String? payload}) async {}

  @override
  Future<ReadingSignal> signal(String sessionId) async =>
      const ReadingSignal(shouldExit: false, sessionStatus: 'Active');

  @override
  Future<ReadingFlags> bookmark(String sessionId, {required bool value}) async =>
      ReadingFlags(isBookmarked: value);

  @override
  Future<ReadingFlags> favorite(String sessionId, {required bool value}) async =>
      ReadingFlags(isFavorited: value);
}

Future<void> _pump(WidgetTester tester, [int ms = 2500]) async {
  for (var i = 0; i < ms ~/ 500; i++) {
    await tester.pump(const Duration(milliseconds: 500));
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('com.ryanheise.just_audio.methods'),
          (call) async => null,
        );
  });

  late ProviderContainer container;
  late _Audio audio;
  late _Repo repo;

  Future<void> open(WidgetTester tester, {bool withInteraction = false}) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    audio = _Audio();
    repo = _Repo(withInteraction: withInteraction);
    container = ProviderContainer(
      overrides: [
        kidReadingRepositoryProvider.overrideWithValue(repo),
      ],
    );
    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: MaterialApp(
          theme: AppTheme.light(),
          home: KidReaderScreen(storyId: '1', audio: audio),
        ),
      ),
    );
    await _pump(tester);
  }

  Future<void> leave(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 6));
    await tester.pump(const Duration(minutes: 1));
    container.dispose();
  }

  int page() => container.read(kidReaderControllerProvider('1')).currentPage;

  group('Tự đọc khi qua trang (theo giọng kể như web)', () {
    testWidgets('đang đọc thì bấm ▶: trang sau đọc tiếp', (tester) async {
      await open(tester);
      await tester.tap(find.byIcon(Icons.volume_up_rounded));
      await _pump(tester, 1000);
      expect(audio.played('a0.mp3'), isTrue);

      await tester.tap(find.byIcon(Icons.arrow_forward_ios_rounded));
      await _pump(tester);
      expect(page(), 1);
      expect(audio.played('a1.mp3'), isTrue);
      await leave(tester);
    });

    testWidgets('bé đã bấm dừng thì bấm ▶ không đọc', (tester) async {
      await open(tester);
      await tester.tap(find.byIcon(Icons.volume_up_rounded));
      await _pump(tester, 1000);
      await tester.tap(find.byIcon(Icons.stop_rounded)); // dừng loa
      await _pump(tester, 1000);

      await tester.tap(find.byIcon(Icons.arrow_forward_ios_rounded));
      await _pump(tester);
      expect(page(), 1);
      expect(audio.played('a1.mp3'), isFalse);
      await leave(tester);
    });

    testWidgets('đọc hết trang ở chế độ đọc cùng: tự sang trang và đọc tiếp, trang cuối thì dừng', (
      tester,
    ) async {
      await open(tester);
      await tester.tap(find.byIcon(Icons.volume_up_rounded));
      await _pump(tester, 1000);

      audio.finish();
      await _pump(tester, 1500);
      expect(page(), 1);
      expect(audio.played('a1.mp3'), isTrue);

      audio.finish(); // hết trang cuối
      await _pump(tester, 1500);
      expect(page(), 1);
      expect(audio.plays.length, 2);
      await leave(tester);
    });

    testWidgets('tương tác: Đọc tiếp thì sang trang và đọc; Back của máy thì đứng yên', (
      tester,
    ) async {
      await open(tester, withInteraction: true);
      await tester.tap(find.byIcon(Icons.arrow_forward_ios_rounded));
      await _pump(tester);
      expect(find.byType(KidInteractionScreen), findsOneWidget);
      await tester.binding.handlePopRoute();
      await _pump(tester);
      expect(page(), 0);
      expect(audio.played('a1.mp3'), isFalse);

      await tester.tap(find.byIcon(Icons.arrow_forward_ios_rounded));
      await _pump(tester);
      await tester.enterText(find.byType(TextField), 'cơm');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Xong'));
      await _pump(tester);
      await tester.tap(find.text('Đọc tiếp'));
      await _pump(tester, 3000);
      expect(page(), 1);
      expect(audio.played('a1.mp3'), isTrue);
      await leave(tester);
    });

    testWidgets('cảnh đã làm: lật ◀ ▶ không hỏi lại, chỉ bấm loa nghe lại mới mở vòng mới', (
      tester,
    ) async {
      await open(tester, withInteraction: true);
      await tester.tap(find.byIcon(Icons.arrow_forward_ios_rounded));
      await _pump(tester);
      await tester.enterText(find.byType(TextField), 'cơm');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Xong'));
      await _pump(tester);
      await tester.tap(find.text('Đọc tiếp'));
      await _pump(tester, 3000);
      expect(page(), 1);

      // ◀ về cảnh đã làm (giọng đang đọc nên đọc tiếp): không replay, không hỏi.
      await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
      await _pump(tester);
      expect(page(), 0);
      expect(repo.replays, 0);
      expect(find.byType(KidInteractionScreen), findsNothing);

      // ▶ sang lại: không bị chặn bởi tương tác.
      await tester.tap(find.byIcon(Icons.arrow_forward_ios_rounded));
      await _pump(tester);
      expect(page(), 1);
      expect(repo.replays, 0);
      expect(find.byType(KidInteractionScreen), findsNothing);

      // Về cảnh 0, dừng, rồi bấm loa: mở vòng mới và cuối cảnh hỏi lại.
      await tester.tap(find.byIcon(Icons.arrow_back_ios_new_rounded));
      await _pump(tester);
      await tester.tap(find.byIcon(Icons.stop_rounded));
      await _pump(tester, 1000);
      await tester.tap(find.byIcon(Icons.volume_up_rounded));
      await _pump(tester);
      expect(repo.replays, 1);
      audio.finish();
      await _pump(tester);
      expect(find.byType(KidInteractionScreen), findsOneWidget);
      await leave(tester);
    });

    testWidgets('nghe hết cảnh có tương tác rồi Đọc tiếp: sang trang và đọc tiếp', (
      tester,
    ) async {
      await open(tester, withInteraction: true);
      await tester.tap(find.byIcon(Icons.volume_up_rounded));
      await _pump(tester, 1000);
      audio.finish();
      await _pump(tester);
      expect(find.byType(KidInteractionScreen), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'cơm');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Xong'));
      await _pump(tester);
      await tester.tap(find.text('Đọc tiếp'));
      await _pump(tester, 3000);
      expect(page(), 1);
      expect(audio.played('a1.mp3'), isTrue);
      await leave(tester);
    });
  });
}
