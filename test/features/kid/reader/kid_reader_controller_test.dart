import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/network/api_exception.dart';
import 'package:ai_storytelling_mobile/features/kid/data/kid_reading_repository.dart';
import 'package:ai_storytelling_mobile/features/kid/reader/kid_reader_controller.dart';
import 'package:ai_storytelling_mobile/models/child_interaction_dto.dart';
import 'package:ai_storytelling_mobile/models/child_read_aloud_dto.dart';
import 'package:ai_storytelling_mobile/models/child_reading_dto.dart';

class ProgressCall {
  final String sessionId;
  final int page;
  final String readingMode;
  final int addedSeconds;

  ProgressCall({
    required this.sessionId,
    required this.page,
    required this.readingMode,
    required this.addedSeconds,
  });
}

class EventCall {
  final String sessionId;
  final String eventType;
  final String? payload;

  EventCall({required this.sessionId, required this.eventType, this.payload});
}

class BookmarkCall {
  final String sessionId;
  final bool value;

  BookmarkCall({required this.sessionId, required this.value});
}

class FakeKidReadingRepository implements KidReadingRepository {
  final List<String?> startCalls = [];
  final List<String> contentCalls = [];
  final List<ProgressCall> progressCalls = [];
  final List<String> completeCalls = [];
  final List<BookmarkCall> bookmarkCalls = [];
  final List<EventCall> eventCalls = [];
  final List<String> callOrder = [];

  ReadingStarted? startResult;
  ApiException? startError;

  ReadingContent? contentResult;
  ApiException? contentError;

  ReadingProgress? progressResult;
  ReadingCompleted? completeResult;
  ReadingFlags? bookmarkResult;

  @override
  Future<ReadingStarted> start({
    String? storyId,
    String? communitySubmissionId,
  }) async {
    callOrder.add('start');
    startCalls.add(storyId);
    if (startError != null) throw startError!;
    return startResult ??
        ReadingStarted(
          sessionId: 100,
          storyId: int.tryParse(storyId ?? '1') ?? 1,
          lastPage: 1,
        );
  }

  @override
  Future<ReadingContent> content(String sessionId) async {
    callOrder.add('content');
    contentCalls.add(sessionId);
    if (contentError != null) throw contentError!;
    return contentResult ??
        ReadingContent(
          sessionId: int.tryParse(sessionId) ?? 100,
          storyId: 1,
          title: 'Truyen test',
          scenes: const [],
        );
  }

  @override
  Future<ReadingProgress> progress(
    String sessionId, {
    required int page,
    required String readingMode,
    required int addedSeconds,
  }) async {
    callOrder.add('progress');
    final call = ProgressCall(
      sessionId: sessionId,
      page: page,
      readingMode: readingMode,
      addedSeconds: addedSeconds,
    );
    progressCalls.add(call);
    return progressResult ??
        ReadingProgress(
          sessionId: int.tryParse(sessionId) ?? 100,
          page: page,
          readingMode: readingMode,
          timeSpentSeconds: addedSeconds,
        );
  }

  @override
  Future<ReadingCompleted> complete(String sessionId) async {
    callOrder.add('complete');
    completeCalls.add(sessionId);
    return completeResult ??
        ReadingCompleted(sessionId: int.tryParse(sessionId) ?? 100, storyId: 1);
  }

  @override
  Future<ReadingFlags> bookmark(String sessionId, {required bool value}) async {
    callOrder.add('bookmark');
    bookmarkCalls.add(BookmarkCall(sessionId: sessionId, value: value));
    return bookmarkResult ?? ReadingFlags(isBookmarked: value);
  }

  @override
  Future<ReadingFlags> favorite(String sessionId, {required bool value}) async {
    callOrder.add('favorite');
    return ReadingFlags(isFavorited: value);
  }

  final List<bool> listenOnlyCalls = [];
  final List<int> replayCalls = [];
  ReadingContent? contentAfterReplay;

  @override
  Future<ReadingFlags> listenOnly(String sessionId, {required bool value}) async {
    callOrder.add('listenOnly');
    listenOnlyCalls.add(value);
    return ReadingFlags(listenOnly: value);
  }

  @override
  Future<void> replayInteraction(String sessionId, int interactionId) async {
    callOrder.add('replay');
    replayCalls.add(interactionId);
    if (contentAfterReplay != null) contentResult = contentAfterReplay;
  }

  @override
  Future<ReadingSignal> signal(String sessionId) async {
    callOrder.add('signal');
    return const ReadingSignal(shouldExit: false, sessionStatus: 'Active');
  }

  @override
  Future<void> event(
    String sessionId, {
    required String eventType,
    String? payload,
  }) async {
    callOrder.add('event');
    eventCalls.add(
      EventCall(sessionId: sessionId, eventType: eventType, payload: payload),
    );
  }

  @override
  Future<VocabularyDefinition> definition(
    String sessionId, {
    required int vocabularyId,
  }) => throw UnimplementedError();

  @override
  Future<NotebookEntry> collectWord(
    String sessionId, {
    required int vocabularyId,
  }) => throw UnimplementedError();

  @override
  Future<ListeningAttemptResult> attemptInteraction(
    String sessionId,
    int interactionId,
    ListeningAttemptRequest request,
  ) async => ListeningAttemptResult(interactionId: interactionId, type: 'Checkpoint');

  @override
  Future<ReadAloudResult> readAloud(
    String sessionId,
    int segmentId, {
    required String filePath,
  }) => throw UnimplementedError();

  @override
  Future<void> saveListeningSteps(
    String sessionId,
    int interactionId, {
    required String sound,
    required String trace,
  }) => throw UnimplementedError();

  @override
  Future<void> freeAnswer(
    String sessionId,
    int interactionId, {
    required String filePath,
  }) => throw UnimplementedError();

  @override
  Future<ReadAloudResult> readAloudPractice(
    String sessionId,
    int interactionId, {
    required String filePath,
    int? lineId,
  }) => throw UnimplementedError();

  @override
  Future<List<ChildStory>> stories({
    String? search,
    int pageIndex = 1,
    int pageSize = 20,
  }) => throw UnimplementedError();

  @override
  Future<ChildStoryPage> storyPage({
    String? search,
    String? source,
    int pageIndex = 1,
    int pageSize = 20,
  }) => throw UnimplementedError();

  @override
  Future<ReadingFeelingResult> feeling(
    String sessionId, {
    required String feeling,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<ChildQuiz> quiz(String sessionId) {
    throw UnimplementedError();
  }

  @override
  Future<QuizAnswerResult> quizAnswer(
    String sessionId, {
    required int quizItemId,
    required String answer,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<ChildQuizResult> quizResult(String sessionId) {
    throw UnimplementedError();
  }

  @override
  Future<StorySummarySent> summaryRecording(
    String sessionId, {
    required String filePath,
  }) {
    throw UnimplementedError();
  }

  @override
  Future<ChildStoryReflection> reflection(int sessionId) =>
      throw UnimplementedError();

  @override
  Future<ChildStoryReflection> reflectionEmotions(
    int sessionId,
    List<String> codes,
  ) => throw UnimplementedError();

  @override
  Future<ChildStoryReflection> reflectionFavoriteScene(
    int sessionId,
    int sceneId,
  ) => throw UnimplementedError();

  @override
  Future<ChildStoryReflection> reflectionNote(
    int sessionId, {
    String? text,
    String? audioPath,
  }) => throw UnimplementedError();

  @override
  Future<StorySummaryQuestionSent> summaryQuestion(
    int sessionId, {
    required int sceneId,
    int? beatOrder,
    String? text,
    String? audioPath,
  }) => throw UnimplementedError();
}

List<ReadingScene> makeScenes(int count) {
  return List.generate(
    count,
    (index) => ReadingScene(
      sceneId: index + 1,
      sceneIndex: index,
      text: 'Noi dung canh ${index + 1}',
    ),
  );
}

ReadingContent makeContent({
  required int sessionId,
  required int storyId,
  int sceneCount = 5,
}) {
  return ReadingContent(
    sessionId: sessionId,
    storyId: storyId,
    title: 'Cau chuyen thu nghiem',
    scenes: makeScenes(sceneCount),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('KidReaderController', () {
    test('load(): start tra lastPage 3 (1-based), 5 scenes -> currentPage == 2, status ready, readingMode theo lastReadingMode ListenFirst', () async {
      final fakeRepo = FakeKidReadingRepository();
      fakeRepo.startResult = const ReadingStarted(
        sessionId: 101,
        storyId: 1,
        lastPage: 3,
        lastReadingMode: 'ListenFirst',
        isBookmarked: false,
        isFavorited: false,
      );
      fakeRepo.contentResult = makeContent(
        sessionId: 101,
        storyId: 1,
        sceneCount: 5,
      );

      final container = ProviderContainer(
        overrides: [kidReadingRepositoryProvider.overrideWithValue(fakeRepo)],
      );
      addTearDown(container.dispose);

      final notifier = container.read(
        kidReaderControllerProvider('1').notifier,
      );
      await notifier.load();

      final state = container.read(kidReaderControllerProvider('1'));
      expect(state.status, KidReaderStatus.ready);
      expect(state.currentPage, 2);
      expect(state.readingMode, KidReadingMode.listenFirst);
      expect(state.totalPages, 5);
      expect(state.sessionId, 101);
    });

    test(
      'lastPage ngoai pham vi (0, hoac > so scenes) -> currentPage 0',
      () async {
        // Truong hop 1: lastPage == 0
        final fakeRepo1 = FakeKidReadingRepository();
        fakeRepo1.startResult = const ReadingStarted(
          sessionId: 101,
          storyId: 1,
          lastPage: 0,
        );
        fakeRepo1.contentResult = makeContent(
          sessionId: 101,
          storyId: 1,
          sceneCount: 5,
        );

        final container1 = ProviderContainer(
          overrides: [
            kidReadingRepositoryProvider.overrideWithValue(fakeRepo1),
          ],
        );
        addTearDown(container1.dispose);

        final notifier1 = container1.read(
          kidReaderControllerProvider('1').notifier,
        );
        await notifier1.load();

        expect(
          container1.read(kidReaderControllerProvider('1')).currentPage,
          0,
        );

        // Truong hop 2: lastPage == 10 (> 5 scenes)
        final fakeRepo2 = FakeKidReadingRepository();
        fakeRepo2.startResult = const ReadingStarted(
          sessionId: 102,
          storyId: 1,
          lastPage: 10,
        );
        fakeRepo2.contentResult = makeContent(
          sessionId: 102,
          storyId: 1,
          sceneCount: 5,
        );

        final container2 = ProviderContainer(
          overrides: [
            kidReadingRepositoryProvider.overrideWithValue(fakeRepo2),
          ],
        );
        addTearDown(container2.dispose);

        final notifier2 = container2.read(
          kidReaderControllerProvider('1').notifier,
        );
        await notifier2.load();

        expect(
          container2.read(kidReaderControllerProvider('1')).currentPage,
          0,
        );
      },
    );

    test('storyId tra ve khac storyId yeu cau -> status error', () async {
      final fakeRepo = FakeKidReadingRepository();
      fakeRepo.startResult = const ReadingStarted(
        sessionId: 101,
        storyId: 999,
        lastPage: 1,
      );

      final container = ProviderContainer(
        overrides: [kidReadingRepositoryProvider.overrideWithValue(fakeRepo)],
      );
      addTearDown(container.dispose);

      final notifier = container.read(
        kidReaderControllerProvider('1').notifier,
      );
      await notifier.load();

      final state = container.read(kidReaderControllerProvider('1'));
      expect(state.status, KidReaderStatus.error);
    });

    test('start nem ApiException (status 404) -> status error va exitReason khac null', () async {
      final fakeRepo = FakeKidReadingRepository();
      fakeRepo.startError = ApiException(
        statusCode: 404,
        message: 'Khong tim thay truyen',
      );

      final container = ProviderContainer(
        overrides: [kidReadingRepositoryProvider.overrideWithValue(fakeRepo)],
      );
      addTearDown(container.dispose);

      final notifier = container.read(
        kidReaderControllerProvider('1').notifier,
      );
      await notifier.load();

      final state = container.read(kidReaderControllerProvider('1'));
      expect(state.status, KidReaderStatus.error);
      expect(state.exitReason, isNotNull);
      expect(state.exitReason, 'Khong tim thay truyen');
    });

    test(
      'nextPage/prevPage khong vuot bien (khong am, khong qua so trang cuoi)',
      () async {
        final fakeRepo = FakeKidReadingRepository();
        fakeRepo.startResult = const ReadingStarted(
          sessionId: 101,
          storyId: 1,
          lastPage: 1,
        );
        fakeRepo.contentResult = makeContent(
          sessionId: 101,
          storyId: 1,
          sceneCount: 5,
        );

        final container = ProviderContainer(
          overrides: [kidReadingRepositoryProvider.overrideWithValue(fakeRepo)],
        );
        addTearDown(container.dispose);

        final notifier = container.read(
          kidReaderControllerProvider('1').notifier,
        );
        await notifier.load();

        // Dang o trang 0, goi prevPage khong duoc am
        notifier.prevPage();
        expect(container.read(kidReaderControllerProvider('1')).currentPage, 0);

        // Chuyen toi trang cuoi (index 4)
        notifier.goToPage(4);
        expect(container.read(kidReaderControllerProvider('1')).currentPage, 4);

        // Goi nextPage khong duoc vuot qua trang 4
        notifier.nextPage();
        expect(container.read(kidReaderControllerProvider('1')).currentPage, 4);
      },
    );

    test("markPageCompleted / markTtsStarted / markTtsCompleted gui eventType dung 'PageCompleted' / 'TtsStarted' / 'TtsCompleted'", () async {
      final fakeRepo = FakeKidReadingRepository();
      fakeRepo.startResult = const ReadingStarted(
        sessionId: 101,
        storyId: 1,
        lastPage: 1,
      );
      fakeRepo.contentResult = makeContent(
        sessionId: 101,
        storyId: 1,
        sceneCount: 3,
      );

      final container = ProviderContainer(
        overrides: [kidReadingRepositoryProvider.overrideWithValue(fakeRepo)],
      );
      addTearDown(container.dispose);

      final notifier = container.read(
        kidReaderControllerProvider('1').notifier,
      );
      await notifier.load();

      await notifier.markPageCompleted();
      await notifier.markTtsStarted();
      await notifier.markTtsCompleted();

      expect(fakeRepo.eventCalls.length, 3);
      expect(fakeRepo.eventCalls[0].eventType, 'PageCompleted');
      expect(fakeRepo.eventCalls[1].eventType, 'TtsStarted');
      expect(fakeRepo.eventCalls[2].eventType, 'TtsCompleted');
    });

    test('complete(): goi progress truoc roi complete; isFinished true; goi complete lan 2 tra null va KHONG goi repo them', () async {
      final fakeRepo = FakeKidReadingRepository();
      fakeRepo.startResult = const ReadingStarted(
        sessionId: 101,
        storyId: 1,
        lastPage: 1,
      );
      fakeRepo.contentResult = makeContent(
        sessionId: 101,
        storyId: 1,
        sceneCount: 3,
      );
      fakeRepo.completeResult = const ReadingCompleted(
        sessionId: 101,
        storyId: 1,
        expGained: 10,
      );

      final container = ProviderContainer(
        overrides: [kidReadingRepositoryProvider.overrideWithValue(fakeRepo)],
      );
      addTearDown(container.dispose);

      final notifier = container.read(
        kidReaderControllerProvider('1').notifier,
      );
      await notifier.load();

      fakeRepo.callOrder.clear();
      fakeRepo.progressCalls.clear();
      fakeRepo.completeCalls.clear();

      final result1 = await notifier.complete();
      expect(result1, isNotNull);
      expect(result1?.sessionId, 101);

      final stateAfterComplete = container.read(
        kidReaderControllerProvider('1'),
      );
      expect(stateAfterComplete.isFinished, isTrue);

      final progressIndex = fakeRepo.callOrder.indexOf('progress');
      final completeIndex = fakeRepo.callOrder.indexOf('complete');
      expect(progressIndex, isNot(-1));
      expect(completeIndex, isNot(-1));
      expect(progressIndex < completeIndex, isTrue);

      // Goi complete lan 2
      final result2 = await notifier.complete();
      expect(result2, isNull);
      expect(fakeRepo.completeCalls.length, 1);
      expect(fakeRepo.progressCalls.length, 1);
    });

    test(
      'toggleBookmark cap nhat isBookmarked theo flags tra ve tu repo',
      () async {
        final fakeRepo = FakeKidReadingRepository();
        fakeRepo.startResult = const ReadingStarted(
          sessionId: 101,
          storyId: 1,
          lastPage: 1,
          isBookmarked: false,
        );
        fakeRepo.contentResult = makeContent(
          sessionId: 101,
          storyId: 1,
          sceneCount: 3,
        );

        final container = ProviderContainer(
          overrides: [kidReadingRepositoryProvider.overrideWithValue(fakeRepo)],
        );
        addTearDown(container.dispose);

        final notifier = container.read(
          kidReaderControllerProvider('1').notifier,
        );
        await notifier.load();

        expect(
          container.read(kidReaderControllerProvider('1')).isBookmarked,
          isFalse,
        );

        fakeRepo.bookmarkResult = const ReadingFlags(isBookmarked: true);
        await notifier.toggleBookmark();

        expect(
          container.read(kidReaderControllerProvider('1')).isBookmarked,
          isTrue,
        );
        expect(fakeRepo.bookmarkCalls.last.value, isTrue);

        fakeRepo.bookmarkResult = const ReadingFlags(isBookmarked: false);
        await notifier.toggleBookmark();

        expect(
          container.read(kidReaderControllerProvider('1')).isBookmarked,
          isFalse,
        );
        expect(fakeRepo.bookmarkCalls.last.value, isFalse);
      },
    );

    test('mỗi tranh 1 trang: resume về trang đầu cảnh, progress gửi số cảnh, lật lùi qua ranh giới cảnh', () async {
      final fakeRepo = FakeKidReadingRepository();
      // Cảnh 1 có 3 tranh, cảnh 2 không có tranh riêng → 4 trang.
      fakeRepo.contentResult = const ReadingContent(
        sessionId: 101,
        storyId: 1,
        title: 'T',
        scenes: [
          ReadingScene(
            sceneId: 1,
            sceneIndex: 0,
            text: 'Mot. Hai. Ba.',
            illustrations: [
              SceneIllustration(
                beatOrder: 1,
                startOffset: 0,
                endOffset: 4,
                url: 'a',
              ),
              SceneIllustration(
                beatOrder: 2,
                startOffset: 5,
                endOffset: 9,
                url: 'b',
              ),
              SceneIllustration(
                beatOrder: 3,
                startOffset: 10,
                endOffset: 13,
                url: 'c',
              ),
            ],
          ),
          ReadingScene(sceneId: 2, sceneIndex: 1, text: 'Bon.'),
        ],
      );

      // Thoát giữa chừng ở cảnh 2 rồi vào lại: Backend trả lastPage = 2 (cảnh).
      fakeRepo.startResult = const ReadingStarted(
        sessionId: 101,
        storyId: 1,
        lastPage: 2,
      );
      final container = ProviderContainer(
        overrides: [kidReadingRepositoryProvider.overrideWithValue(fakeRepo)],
      );
      addTearDown(container.dispose);
      final notifier = container.read(
        kidReaderControllerProvider('1').notifier,
      );
      await notifier.load();

      var state = container.read(kidReaderControllerProvider('1'));
      expect(state.totalPages, 4);
      expect(state.currentPage, 3);
      expect(state.currentSceneIndex, 1);

      // Lật lùi sang tranh cuối của cảnh 1.
      notifier.prevPage();
      state = container.read(kidReaderControllerProvider('1'));
      expect(state.currentPage, 2);
      expect(state.pages[2].scene.text, 'Ba.');

      await notifier.saveProgressNow();
      expect(fakeRepo.progressCalls.last.page, 1); // cảnh 1 (1-based)
      // Server trả đúng cảnh hiện tại → giữ nguyên trang tranh.
      expect(container.read(kidReaderControllerProvider('1')).currentPage, 2);

      // Resume về cảnh 1 → mở trang đầu của cảnh 1.
      fakeRepo.startResult = const ReadingStarted(
        sessionId: 101,
        storyId: 1,
        lastPage: 1,
      );
      await notifier.load();
      expect(container.read(kidReaderControllerProvider('1')).currentPage, 0);
    });

    group('chỉ nghe và làm lại tương tác', () {
      const it = ReadingInteraction(id: 5, type: 'Checkpoint');
      ReadingContent content({bool attempted = false, bool listenOnly = false}) =>
          ReadingContent(
            sessionId: 101,
            storyId: 1,
            title: 'T',
            listenOnly: listenOnly,
            scenes: [
              ReadingScene(
                sceneId: 1, sceneIndex: 0, text: 'Một.',
                interaction: it, attemptedInSession: attempted,
              ),
              const ReadingScene(sceneId: 2, sceneIndex: 1, text: 'Hai.'),
            ],
          );

      Future<(KidReaderController, ProviderContainer, FakeKidReadingRepository)> open(
        ReadingContent c,
      ) async {
        final repo = FakeKidReadingRepository()
          ..startResult = const ReadingStarted(sessionId: 101, storyId: 1, lastPage: 1)
          ..contentResult = c;
        final container = ProviderContainer(
          overrides: [kidReadingRepositoryProvider.overrideWithValue(repo)],
        );
        addTearDown(container.dispose);
        final n = container.read(kidReaderControllerProvider('1').notifier);
        await n.load();
        return (n, container, repo);
      }

      test('toggleListenOnly gọi PUT rồi cập nhật state; bật thì không hỏi tương tác', () async {
        final (n, container, repo) = await open(content());
        KidReaderState s() => container.read(kidReaderControllerProvider('1'));
        final scene = s().pages[0].scene;
        expect(n.isInteractionPending(scene), isTrue);

        await n.toggleListenOnly();
        expect(repo.listenOnlyCalls, [true]);
        expect(s().listenOnly, isTrue);
        expect(n.isInteractionPending(scene), isFalse);

        await n.toggleListenOnly();
        expect(repo.listenOnlyCalls, [true, false]);
        expect(s().listenOnly, isFalse);
        expect(n.isInteractionPending(scene), isTrue);
      });

      test('listenOnly lấy từ content khi mở truyện', () async {
        final (_, container, _) = await open(content(listenOnly: true));
        expect(container.read(kidReaderControllerProvider('1')).listenOnly, isTrue);
      });

      test('replayInteraction: cảnh đã làm thì gọi replay, tải lại content và hỏi lại', () async {
        final (n, container, repo) = await open(content(attempted: true));
        KidReaderState s() => container.read(kidReaderControllerProvider('1'));
        expect(n.canReplayInteraction(0), isTrue);
        expect(n.isInteractionPending(s().pages[0].scene), isFalse);

        repo.contentAfterReplay = content(); // vòng mới: attemptedInSession = false
        await n.replayInteraction(0);

        expect(repo.replayCalls, [5]);
        expect(repo.contentCalls.length, 2);
        expect(s().content!.scenes[0].attemptedInSession, isFalse);
        expect(n.isInteractionPending(s().pages[0].scene), isTrue);
      });

      test('replayInteraction: bỏ id khỏi answeredInteractionIds, không gọi cho cảnh chưa làm hay khi chỉ nghe', () async {
        final (n, container, repo) = await open(content());
        KidReaderState s() => container.read(kidReaderControllerProvider('1'));
        expect(n.canReplayInteraction(0), isFalse); // chưa làm
        await n.replayInteraction(0);
        expect(repo.replayCalls, isEmpty);

        await n.attemptInteraction(interactionId: 5);
        expect(s().answeredInteractionIds, {5});
        expect(n.canReplayInteraction(0), isTrue);
        repo.contentAfterReplay = content();
        await n.replayInteraction(0);
        expect(repo.replayCalls, [5]);
        expect(s().answeredInteractionIds, isEmpty);

        await n.attemptInteraction(interactionId: 5);
        await n.toggleListenOnly();
        expect(n.canReplayInteraction(0), isFalse); // chỉ nghe: không hỏi nên không làm lại
        expect(n.canReplayInteraction(1), isFalse); // cảnh không có tương tác
      });

      test('reaskInteraction: Sắp xếp sai rồi nghe lại cảnh thì cuối cảnh hỏi lại (không gọi replay)', () async {
        final (n, container, repo) = await open(content());
        KidReaderState s() => container.read(kidReaderControllerProvider('1'));
        await n.attemptInteraction(interactionId: 5);
        expect(n.isInteractionPending(s().pages[0].scene), isFalse);
        n.reaskInteraction(5);
        expect(n.isInteractionPending(s().pages[0].scene), isTrue);
        expect(repo.replayCalls, isEmpty);
      });
    });
  });
}
