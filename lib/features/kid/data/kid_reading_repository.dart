import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../../../models/child_reading_dto.dart';
import '../../../models/child_interaction_dto.dart';
import '../../../models/child_read_aloud_dto.dart';
import 'kid_session_controller.dart';

// ─── Abstract contract ───────────────────────────────────────────────────────

abstract class KidReadingRepository {
  Future<List<ChildStory>> stories({
    String? search,
    int pageIndex = 1,
    int pageSize = 20,
  });

  Future<ChildStoryPage> storyPage({
    String? search,
    String? source,
    int pageIndex = 1,
    int pageSize = 20,
  });

  Future<ReadingStarted> start({
    String? storyId,
    String? communitySubmissionId,
  });

  Future<ReadingContent> content(String sessionId);

  Future<ReadingProgress> progress(
    String sessionId, {
    required int page,
    required String readingMode,
    required int addedSeconds,
  });

  Future<ReadingCompleted> complete(String sessionId);

  /// Đánh dấu trang (bookmark) của phiên đọc truyện.
  Future<ReadingFlags> bookmark(String sessionId, {required bool value});

  /// Đánh dấu truyện yêu thích (favorite) của bé.
  Future<ReadingFlags> favorite(String sessionId, {required bool value});

  /// Bật/tắt "chỉ nghe truyện": bật thì không dừng lại hỏi tương tác.
  Future<ReadingFlags> listenOnly(String sessionId, {required bool value});

  /// Bé nghe lại cảnh có tương tác đã xong: backend mở vòng mới (giữ lịch sử, không tính điểm).
  Future<void> replayInteraction(String sessionId, int interactionId);

  Future<ReadingSignal> signal(String sessionId);

  Future<void> event(
    String sessionId, {
    required String eventType,
    String? payload,
  });

  Future<VocabularyDefinition> definition(
    String sessionId, {
    required int vocabularyId,
  });

  Future<NotebookEntry> collectWord(
    String sessionId, {
    required int vocabularyId,
  });

  Future<ReadingFeelingResult> feeling(
    String sessionId, {
    required String feeling,
  });

  Future<ChildQuiz> quiz(String sessionId);

  Future<QuizAnswerResult> quizAnswer(
    String sessionId, {
    required int quizItemId,
    required String answer,
  });

  Future<ChildQuizResult> quizResult(String sessionId);

  Future<StorySummarySent> summaryRecording(
    String sessionId, {
    required String filePath,
  });

  Future<ChildStoryReflection> reflection(int sessionId);

  Future<ChildStoryReflection> reflectionEmotions(
    int sessionId,
    List<String> codes,
  );

  Future<ChildStoryReflection> reflectionFavoriteScene(
    int sessionId,
    int sceneId,
  );

  Future<ChildStoryReflection> reflectionNote(
    int sessionId, {
    String? text,
    String? audioPath,
  });

  /// 409 = tranh này đã hỏi rồi
  Future<StorySummaryQuestionSent> summaryQuestion(
    int sessionId, {
    required int sceneId,
    int? beatOrder,
    String? text,
    String? audioPath,
  });

  /// Trẻ trả lời một tương tác lúc nghe; [request] chỉ điền trường của đúng loại (RolePlay: rỗng).
  Future<ListeningAttemptResult> attemptInteraction(
    String sessionId,
    int interactionId,
    ListeningAttemptRequest request,
  );

  /// CharacterLetter: ghi bước đọc âm/vẽ chữ ("tried" | "skipped"); gọi SAU khi đã gửi attempt chọn chữ.
  Future<void> saveListeningSteps(
    String sessionId,
    int interactionId, {
    required String sound,
    required String trace,
  });

  /// CharacterTrial/WhatIf: lưu câu bé nói (WAV); xong thì gửi attempt freeVoice = true.
  Future<void> freeAnswer(
    String sessionId,
    int interactionId, {
    required String filePath,
  });

  /// Trẻ đọc to một đoạn; filePath là file WAV đã ghi âm.
  Future<ReadAloudResult> readAloud(
    String sessionId,
    int segmentId, {
    required String filePath,
  });

  /// Trẻ luyện đọc to (câu sau cảnh cuối, hoặc mic của RolePlay/CharacterLetter/SentenceBuilder/AlternateReading);
  /// filePath là file WAV; [lineId] chỉ cho AlternateReading.
  Future<ReadAloudResult> readAloudPractice(
    String sessionId,
    int interactionId, {
    required String filePath,
    int? lineId,
  });
}

// ─── Implementation ──────────────────────────────────────────────────────────

class ApiKidReadingRepository implements KidReadingRepository {
  final Dio dio;
  final String? Function() getChildToken;
  final void Function() onChildSessionEnded;

  ApiKidReadingRepository({
    required this.dio,
    required this.getChildToken,
    required this.onChildSessionEnded,
  });

  String get _token {
    final token = getChildToken();
    if (token == null || token.isEmpty) {
      throw ApiException(
        statusCode: 401,
        message: 'Phiên đọc của bé chưa sẵn sàng hoặc đã hết hạn.',
      );
    }
    return token;
  }

  Options _childOptions(String childToken) => Options(
    headers: {'Authorization': 'Bearer $childToken'},
    extra: {'child': true},
  );

  /// Giải nén data từ response theo cấu trúc {"success", "message", "data"}.
  /// Ném [ApiException] nếu success != true hoặc body bị null.
  dynamic _unwrap(Response<dynamic> response) {
    final body = response.data as Map<String, dynamic>?;
    if (body == null || body['success'] != true) {
      final msg = (body?['message'] as String?)?.trim();
      throw ApiException(
        statusCode: response.statusCode,
        message: (msg != null && msg.isNotEmpty)
            ? msg
            : 'Có lỗi xảy ra. Vui lòng thử lại.',
      );
    }
    return body['data'];
  }

  /// Bọc mọi child call: 401 = phiên bé hết hạn/bị thu hồi; 403 chỉ là lỗi nghiệp vụ (truyện chưa mở, đang nghỉ...) nên không kết thúc phiên.
  Future<T> _childCall<T>(Future<T> Function() request) => runApi(() async {
    try {
      return await request();
    } on DioException catch (e) {
      final statusCode = e.response?.statusCode;
      if (statusCode == 401) {
        onChildSessionEnded();
      }
      rethrow;
    }
  });

  @override
  Future<List<ChildStory>> stories({
    String? search,
    int pageIndex = 1,
    int pageSize = 20,
  }) => _childCall(() async {
    final queryParams = <String, dynamic>{
      'pageIndex': pageIndex,
      'pageSize': pageSize,
    };
    if (search != null && search.trim().isNotEmpty) {
      queryParams['search'] = search.trim();
    }

    final response = await dio.get<dynamic>(
      '/child/reading/stories',
      queryParameters: queryParams,
      options: _childOptions(_token),
    );
    final data = _unwrap(response);
    if (data is Map<String, dynamic>) {
      final page = ChildStoryPage.fromJson(data);
      return page.items;
    }
    if (data is List) {
      return data
          .map((e) => ChildStory.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return const <ChildStory>[];
  });

  @override
  Future<ChildStoryPage> storyPage({
    String? search,
    String? source,
    int pageIndex = 1,
    int pageSize = 20,
  }) => _childCall(() async {
    final queryParams = <String, dynamic>{
      'pageIndex': pageIndex,
      'pageSize': pageSize,
    };
    if (search != null && search.trim().isNotEmpty) {
      queryParams['search'] = search.trim();
    }
    if (source != null && source.isNotEmpty) {
      queryParams['source'] = source;
    }

    final response = await dio.get<dynamic>(
      '/child/reading/stories',
      queryParameters: queryParams,
      options: _childOptions(_token),
    );
    final data = _unwrap(response);
    if (data is Map<String, dynamic>) {
      return ChildStoryPage.fromJson(data);
    }
    return const ChildStoryPage();
  });

  @override
  Future<ReadingStarted> start({
    String? storyId,
    String? communitySubmissionId,
  }) => _childCall(() async {
    final body = <String, dynamic>{};
    if (storyId != null && storyId.trim().isNotEmpty) {
      body['storyId'] = int.tryParse(storyId.trim()) ?? storyId.trim();
    }
    if (communitySubmissionId != null &&
        communitySubmissionId.trim().isNotEmpty) {
      body['communitySubmissionId'] =
          int.tryParse(communitySubmissionId.trim()) ??
          communitySubmissionId.trim();
    }

    final response = await dio.post<dynamic>(
      '/child/reading/sessions',
      data: body,
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return ReadingStarted.fromJson(data);
  });

  @override
  Future<ReadingContent> content(String sessionId) => _childCall(() async {
    final response = await dio.get<dynamic>(
      '/child/reading/sessions/$sessionId/content',
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return ReadingContent.fromJson(data);
  });

  @override
  Future<ReadingProgress> progress(
    String sessionId, {
    required int page,
    required String readingMode,
    required int addedSeconds,
  }) => _childCall(() async {
    final response = await dio.put<dynamic>(
      '/child/reading/sessions/$sessionId/progress',
      data: {
        'page': page,
        'readingMode': readingMode,
        'addedSeconds': addedSeconds,
      },
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return ReadingProgress.fromJson(data);
  });

  @override
  Future<ReadingCompleted> complete(String sessionId) => _childCall(() async {
    final response = await dio.post<dynamic>(
      '/child/reading/sessions/$sessionId/complete',
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return ReadingCompleted.fromJson(data);
  });

  @override
  Future<ReadingFlags> bookmark(String sessionId, {required bool value}) =>
      _childCall(() async {
        final response = await dio.put<dynamic>(
          '/child/reading/sessions/$sessionId/bookmark',
          data: {'value': value},
          options: _childOptions(_token),
        );
        final data = _unwrap(response) as Map<String, dynamic>;
        return ReadingFlags.fromJson(data);
      });

  @override
  Future<ReadingFlags> favorite(String sessionId, {required bool value}) =>
      _childCall(() async {
        final response = await dio.put<dynamic>(
          '/child/reading/sessions/$sessionId/favorite',
          data: {'value': value},
          options: _childOptions(_token),
        );
        final data = _unwrap(response) as Map<String, dynamic>;
        return ReadingFlags.fromJson(data);
      });

  @override
  Future<ReadingFlags> listenOnly(String sessionId, {required bool value}) =>
      _childCall(() async {
        final response = await dio.put<dynamic>(
          '/child/reading/sessions/$sessionId/listen-only',
          data: {'value': value},
          options: _childOptions(_token),
        );
        final data = _unwrap(response) as Map<String, dynamic>;
        return ReadingFlags.fromJson(data);
      });

  @override
  Future<void> replayInteraction(String sessionId, int interactionId) =>
      _childCall(() async {
        final response = await dio.post<dynamic>(
          '/child/reading/sessions/$sessionId/listening/$interactionId/replay',
          options: _childOptions(_token),
        );
        _unwrap(response);
      });

  @override
  Future<ReadingSignal> signal(String sessionId) => _childCall(() async {
    final response = await dio.get<dynamic>(
      '/child/reading/sessions/$sessionId/signal',
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return ReadingSignal.fromJson(data);
  });

  @override
  Future<void> event(
    String sessionId, {
    required String eventType,
    String? payload,
  }) => _childCall(() async {
    final response = await dio.post<dynamic>(
      '/child/reading/sessions/$sessionId/events',
      data: {'eventType': eventType, 'payload': ?payload},
      options: _childOptions(_token),
    );
    _unwrap(response);
  });

  @override
  Future<VocabularyDefinition> definition(
    String sessionId, {
    required int vocabularyId,
  }) => _childCall(() async {
    final response = await dio.get<dynamic>(
      '/child/reading/sessions/$sessionId/vocabulary/$vocabularyId',
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return VocabularyDefinition.fromJson(data);
  });

  @override
  Future<NotebookEntry> collectWord(
    String sessionId, {
    required int vocabularyId,
  }) => _childCall(() async {
    final response = await dio.post<dynamic>(
      '/child/notebook/sessions/$sessionId/words',
      data: {'vocabularyId': vocabularyId},
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return NotebookEntry.fromJson(data);
  });

  @override
  Future<ReadingFeelingResult> feeling(
    String sessionId, {
    required String feeling,
  }) => _childCall(() async {
    final response = await dio.put<dynamic>(
      '/child/reading/sessions/$sessionId/feeling',
      data: {'feeling': feeling},
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return ReadingFeelingResult.fromJson(data);
  });

  @override
  Future<ChildQuiz> quiz(String sessionId) => _childCall(() async {
    final response = await dio.get<dynamic>(
      '/child/quiz/sessions/$sessionId',
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return ChildQuiz.fromJson(data);
  });

  @override
  Future<QuizAnswerResult> quizAnswer(
    String sessionId, {
    required int quizItemId,
    required String answer,
  }) => _childCall(() async {
    final response = await dio.post<dynamic>(
      '/child/quiz/sessions/$sessionId/answers',
      data: {'quizItemId': quizItemId, 'answer': answer},
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return QuizAnswerResult.fromJson(data);
  });

  @override
  Future<ChildQuizResult> quizResult(String sessionId) => _childCall(() async {
    final response = await dio.get<dynamic>(
      '/child/quiz/sessions/$sessionId/result',
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return ChildQuizResult.fromJson(data);
  });

  @override
  Future<StorySummarySent> summaryRecording(
    String sessionId, {
    required String filePath,
  }) => _childCall(() async {
    final formData = FormData.fromMap({
      // Phải ghi rõ audio/wav: Dio tự đoán audio/x-wav, kho lưu Backend không nhận → lỗi 500.
      'audio': await MultipartFile.fromFile(
        filePath,
        filename: 'summary.wav',
        contentType: DioMediaType('audio', 'wav'),
      ),
    });
    final response = await dio.post<dynamic>(
      '/child/reading/sessions/$sessionId/summary/recording',
      data: formData,
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return StorySummarySent.fromJson(data);
  });

  @override
  Future<ChildStoryReflection> reflection(int sessionId) =>
      _childCall(() async {
        final response = await dio.get<dynamic>(
          '/child/reading/sessions/$sessionId/reflection',
          options: _childOptions(_token),
        );
        final data = _unwrap(response) as Map<String, dynamic>;
        return ChildStoryReflection.fromJson(data);
      });

  @override
  Future<ChildStoryReflection> reflectionEmotions(
    int sessionId,
    List<String> codes,
  ) => _childCall(() async {
    final response = await dio.put<dynamic>(
      '/child/reading/sessions/$sessionId/reflection/emotions',
      data: {'emotions': codes},
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return ChildStoryReflection.fromJson(data);
  });

  @override
  Future<ChildStoryReflection> reflectionFavoriteScene(
    int sessionId,
    int sceneId,
  ) => _childCall(() async {
    final response = await dio.put<dynamic>(
      '/child/reading/sessions/$sessionId/reflection/favorite-scene',
      data: {'sceneId': sceneId},
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return ChildStoryReflection.fromJson(data);
  });

  @override
  Future<ChildStoryReflection> reflectionNote(
    int sessionId, {
    String? text,
    String? audioPath,
  }) => runApi(() async {
    final map = <String, dynamic>{};
    final trimmedText = text?.trim();
    if (trimmedText != null && trimmedText.isNotEmpty) {
      map['Text'] = trimmedText;
    }
    if (audioPath != null) {
      map['Audio'] = await MultipartFile.fromFile(
        audioPath,
        filename: 'note.wav',
        contentType: DioMediaType('audio', 'wav'),
      );
    }
    try {
      final response = await dio.post<dynamic>(
        '/child/reading/sessions/$sessionId/reflection/note',
        data: FormData.fromMap(map),
        options: _childOptions(_token),
      );
      final data = _unwrap(response) as Map<String, dynamic>;
      return ChildStoryReflection.fromJson(data);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        onChildSessionEnded();
      }
      rethrow;
    }
  });

  @override
  // 409 = tranh này đã hỏi rồi
  Future<StorySummaryQuestionSent> summaryQuestion(
    int sessionId, {
    required int sceneId,
    int? beatOrder,
    String? text,
    String? audioPath,
  }) => _childCall(() async {
    final map = <String, dynamic>{'SceneId': sceneId};
    if (beatOrder != null) {
      map['BeatOrder'] = beatOrder;
    }
    final trimmedText = text?.trim();
    if (trimmedText != null && trimmedText.isNotEmpty) {
      map['Text'] = trimmedText;
    }
    if (audioPath != null) {
      map['Audio'] = await MultipartFile.fromFile(
        audioPath,
        filename: 'question.wav',
        contentType: DioMediaType('audio', 'wav'),
      );
    }
    final response = await dio.post<dynamic>(
      '/child/reading/sessions/$sessionId/summary/questions',
      data: FormData.fromMap(map),
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return StorySummaryQuestionSent.fromJson(data);
  });

  @override
  Future<ListeningAttemptResult> attemptInteraction(
    String sessionId,
    int interactionId,
    ListeningAttemptRequest request,
  ) => _childCall(() async {
    final response = await dio.post<dynamic>(
      '/child/reading/sessions/$sessionId/interactions/$interactionId/attempts',
      data: request.toJson(),
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return ListeningAttemptResult.fromJson(data);
  });

  @override
  Future<void> saveListeningSteps(
    String sessionId,
    int interactionId, {
    required String sound,
    required String trace,
  }) => _childCall(() async {
    final response = await dio.patch<dynamic>(
      '/child/reading/sessions/$sessionId/listening/$interactionId/steps',
      data: {'sound': sound, 'trace': trace},
      options: _childOptions(_token),
    );
    _unwrap(response);
  });

  @override
  Future<void> freeAnswer(
    String sessionId,
    int interactionId, {
    required String filePath,
  }) => _childCall(() async {
    final formData = FormData.fromMap({
      'Audio': await MultipartFile.fromFile(
        filePath,
        filename: 'free-answer.wav',
        contentType: DioMediaType('audio', 'wav'),
      ),
    });
    final response = await dio.post<dynamic>(
      '/child/reading/sessions/$sessionId/free-answer/$interactionId',
      data: formData,
      options: _childOptions(_token),
    );
    _unwrap(response);
  });

  @override
  Future<ReadAloudResult> readAloud(
    String sessionId,
    int segmentId, {
    required String filePath,
  }) => _childCall(() async {
    final formData = FormData.fromMap({
      'Audio': await MultipartFile.fromFile(
        filePath,
        filename: 'read-aloud.wav',
        contentType: DioMediaType('audio', 'wav'),
      ),
    });
    final response = await dio.post<dynamic>(
      '/child/reading/sessions/$sessionId/segments/$segmentId/read-aloud',
      data: formData,
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return ReadAloudResult.fromJson(data);
  });

  @override
  Future<ReadAloudResult> readAloudPractice(
    String sessionId,
    int interactionId, {
    required String filePath,
    int? lineId,
  }) => _childCall(() async {
    final formData = FormData.fromMap({
      'Audio': await MultipartFile.fromFile(
        filePath,
        filename: 'practice.wav',
        contentType: DioMediaType('audio', 'wav'),
      ),
      'LineId': ?lineId,
    });
    final response = await dio.post<dynamic>(
      '/child/reading/sessions/$sessionId/read-aloud-practice/$interactionId',
      data: formData,
      options: _childOptions(_token),
    );
    final data = _unwrap(response) as Map<String, dynamic>;
    return ReadAloudResult.fromJson(data);
  });
}

// ─── Provider ────────────────────────────────────────────────────────────────

final kidReadingRepositoryProvider = Provider<KidReadingRepository>(
  (ref) => ApiKidReadingRepository(
    dio: ref.watch(dioProvider),
    getChildToken: () {
      final sessionState = ref.read(kidSessionProvider);
      if (sessionState is KidActive) {
        return sessionState.session.accessToken;
      }
      return null;
    },
    onChildSessionEnded: () =>
        ref.read(kidSessionProvider.notifier).markEnded(),
  ),
);
