import 'package:freezed_annotation/freezed_annotation.dart';

part 'parent_reading_feedback_dto.freezed.dart';
part 'parent_reading_feedback_dto.g.dart';

@freezed
abstract class ParentReadingFeedbackItemDto with _$ParentReadingFeedbackItemDto {
  const factory ParentReadingFeedbackItemDto({
    required int sessionId,
    required int storyId,
    required String title,
    DateTime? completedAt,
    String? feeling,
    String? feelingLabel,
    @Default(0) int quizTotalQuestions,
    double? quizBestPercent,
    /// Câu bé trả lời ở các điểm dừng cảm xúc/cảm nhận trong lần đọc này.
    @Default(<ConversationAnswerDto>[])
    List<ConversationAnswerDto> conversationAnswers,
    // --- Trường mới theo type web ---
    String? status,
    String? startedAt,
    @Default(0) int timeSpentSeconds,
    @Default(0) int pagesCompleted,
    @Default(0) int totalPages,
    @Default(0) int readCount,
    int? readOrdinal,
    @Default(false) bool laterCompleted,
    @Default(0) int quizRunCount,
    double? quizLatestPercent,
    ParentReadAloudSummaryDto? readAloud,
    ParentReadAloudPracticeDto? readAloudPractice,
    @Default(0) int readAloudRecordingCount,
    @Default(<StoryEmotionDto>[]) List<StoryEmotionDto> emotions,
    ParentReflectionBriefDto? reflection,
    @Default(0) int expEarned,
    @Default(<ParentCollectedWordDto>[]) List<ParentCollectedWordDto> wordsCollected,
    String? readingMode,
    ParentRetellBriefDto? retell,
    /// Con đã làm gì ở từng tương tác khi nghe (tuổi 6–9); Backend cũ không có.
    @Default(<ParentListeningFeedbackDto>[])
    List<ParentListeningFeedbackDto> listeningInteractions,
    /// Tương tác khi nghe của truyện mà con chưa làm trong lần đọc này.
    @Default(<ParentSkippedListeningDto>[])
    List<ParentSkippedListeningDto> skippedListeningInteractions,
  }) = _ParentReadingFeedbackItemDto;

  factory ParentReadingFeedbackItemDto.fromJson(Map<String, dynamic> json) =>
      _$ParentReadingFeedbackItemDtoFromJson(json);
}

@freezed
abstract class ConversationAnswerDto with _$ConversationAnswerDto {
  const factory ConversationAnswerDto({
    @Default('') String question,
    /// "Emotion" hoặc "Opinion".
    @Default('') String kind,
    @Default('') String answerText,
    /// Cảnh có câu hỏi (đếm từ 0); null nếu không còn tìm thấy.
    int? sceneIndex,
    DateTime? answeredAt,
  }) = _ConversationAnswerDto;

  factory ConversationAnswerDto.fromJson(Map<String, dynamic> json) =>
      _$ConversationAnswerDtoFromJson(json);
}

/// Một tương tác khi nghe của lần đọc (phụ huynh xem; bé không thấy kết quả).
@freezed
abstract class ParentListeningFeedbackDto with _$ParentListeningFeedbackDto {
  const factory ParentListeningFeedbackDto({
    @Default(0) int interactionId,
    int? targetAge,
    @Default('') String type,
    String? prompt,
    @Default(0) int choiceCount,
    /// false: loại không chấm đúng sai (phiên tòa, "nếu… thì…", đoán tranh tuổi 6).
    @Default(false) bool graded,
    @Default(<ParentListeningChoiceDto>[]) List<ParentListeningChoiceDto> choices,
    @Default(<ParentListeningTapDto>[]) List<ParentListeningTapDto> taps,
    /// CharacterTrial: reasonable | notYet | couldBeBetter.
    String? verdict,
    String? reasonText,
    String? freeText,
    @Default(false) bool hasFreeVoice,
    @Default(<ParentListeningPlacementDto>[])
    List<ParentListeningPlacementDto> placements,
    @Default(<String>[]) List<String> keptSentences,
    /// CharacterLetter: { sound, trace } = tried | skipped.
    @Default(<String, String?>{}) Map<String, String?> steps,
    @Default(<String>[]) List<String> wordStatuses,
    @Default(<String>[]) List<String> unclearWords,
    String? speaker,
    @Default(<ParentListeningLineDto>[]) List<ParentListeningLineDto> lines,
  }) = _ParentListeningFeedbackDto;

  factory ParentListeningFeedbackDto.fromJson(Map<String, dynamic> json) =>
      _$ParentListeningFeedbackDtoFromJson(json);
}

/// Một tương tác khi nghe con chưa làm.
@freezed
abstract class ParentSkippedListeningDto with _$ParentSkippedListeningDto {
  const factory ParentSkippedListeningDto({
    @Default(0) int interactionId,
    @Default('') String type,
    String? prompt,
    @Default(false) bool graded,
    @Default(0) int sceneIndex,
  }) = _ParentSkippedListeningDto;

  factory ParentSkippedListeningDto.fromJson(Map<String, dynamic> json) =>
      _$ParentSkippedListeningDtoFromJson(json);
}

/// Một lần chọn; truth: TrueFalse; actionTargetOptionId: FollowAction/CauseEffect.
@freezed
abstract class ParentListeningChoiceDto with _$ParentListeningChoiceDto {
  const factory ParentListeningChoiceDto({
    int? selectedOptionId,
    String? answerText,
    bool? isMatch,
    DateTime? answeredAt,
    bool? truth,
    int? actionTargetOptionId,
    List<int>? orderedOptionIds,
  }) = _ParentListeningChoiceDto;

  factory ParentListeningChoiceDto.fromJson(Map<String, dynamic> json) =>
      _$ParentListeningChoiceDtoFromJson(json);
}

@freezed
abstract class ParentListeningTapDto with _$ParentListeningTapDto {
  const factory ParentListeningTapDto({
    @Default(0.0) double x,
    @Default(0.0) double y,
    bool? isMatch,
    DateTime? answeredAt,
  }) = _ParentListeningTapDto;

  factory ParentListeningTapDto.fromJson(Map<String, dynamic> json) =>
      _$ParentListeningTapDtoFromJson(json);
}

@freezed
abstract class ParentListeningPlacementDto with _$ParentListeningPlacementDto {
  const factory ParentListeningPlacementDto({
    @Default(0) int edgeIndex,
    @Default(0) int cardOptionId,
    String? cardText,
    bool? matched,
    String? slotKey,
    String? positive,
    String? limitation,
  }) = _ParentListeningPlacementDto;

  factory ParentListeningPlacementDto.fromJson(Map<String, dynamic> json) =>
      _$ParentListeningPlacementDtoFromJson(json);
}

/// Đọc luân phiên: kết quả từng lượt con đọc (chỉ trạng thái từng chữ).
@freezed
abstract class ParentListeningLineDto with _$ParentListeningLineDto {
  const factory ParentListeningLineDto({
    @Default(0) int optionId,
    @Default('') String text,
    @Default(<String>[]) List<String> wordStatuses,
    @Default(<String>[]) List<String> unclearWords,
    DateTime? recordedAt,
  }) = _ParentListeningLineDto;

  factory ParentListeningLineDto.fromJson(Map<String, dynamic> json) =>
      _$ParentListeningLineDtoFromJson(json);
}

@freezed
abstract class ParentReadAloudSummaryDto with _$ParentReadAloudSummaryDto {
  const factory ParentReadAloudSummaryDto({
    @Default(0) int attempts,
    @Default(0) int segmentsPracticed,
    @Default(0) int goodWords,
    @Default(0) int retryWords,
    @Default(0) int totalWords,
    @Default(0.0) double goodPercent,
  }) = _ParentReadAloudSummaryDto;

  factory ParentReadAloudSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$ParentReadAloudSummaryDtoFromJson(json);
}

@freezed
abstract class ParentReadAloudPracticeDto with _$ParentReadAloudPracticeDto {
  const factory ParentReadAloudPracticeDto({
    @Default(0) int attempts,
    @Default(0) int totalWords,
    @Default(0) int latestGoodWords,
    @Default(0.0) double latestGoodPercent,
    @Default(0.0) double bestGoodPercent,
  }) = _ParentReadAloudPracticeDto;

  factory ParentReadAloudPracticeDto.fromJson(Map<String, dynamic> json) =>
      _$ParentReadAloudPracticeDtoFromJson(json);
}

@freezed
abstract class StoryEmotionDto with _$StoryEmotionDto {
  const factory StoryEmotionDto({
    @Default('') String code,
    @Default('') String label,
  }) = _StoryEmotionDto;

  factory StoryEmotionDto.fromJson(Map<String, dynamic> json) =>
      _$StoryEmotionDtoFromJson(json);
}

@freezed
abstract class ParentReflectionBriefDto with _$ParentReflectionBriefDto {
  const factory ParentReflectionBriefDto({
    @Default(0) int favoriteSceneId,
    int? favoriteSceneIndex,
    @Default(false) bool hasNoteText,
    @Default(false) bool hasNoteRecording,
  }) = _ParentReflectionBriefDto;

  factory ParentReflectionBriefDto.fromJson(Map<String, dynamic> json) =>
      _$ParentReflectionBriefDtoFromJson(json);
}

@freezed
abstract class ParentCollectedWordDto with _$ParentCollectedWordDto {
  const factory ParentCollectedWordDto({
    @Default(0) int vocabularyId,
    @Default('') String term,
  }) = _ParentCollectedWordDto;

  factory ParentCollectedWordDto.fromJson(Map<String, dynamic> json) =>
      _$ParentCollectedWordDtoFromJson(json);
}

@freezed
abstract class ParentRetellBriefDto with _$ParentRetellBriefDto {
  const factory ParentRetellBriefDto({
    @Default(0) int summaryId,
    @Default('') String createdAt,
    @Default(false) bool hasRecording,
    @Default(0) int flagCount,
    @Default(0) int unansweredCount,
  }) = _ParentRetellBriefDto;

  factory ParentRetellBriefDto.fromJson(Map<String, dynamic> json) =>
      _$ParentRetellBriefDtoFromJson(json);
}

// --- DTO cho GET /ParentReadingFeedback/{childId}/sessions/{sessionId}/reflection ---

@freezed
abstract class ParentFavoriteSceneDto with _$ParentFavoriteSceneDto {
  const factory ParentFavoriteSceneDto({
    @Default(0) int sceneId,
    @Default(0) int sceneIndex,
    @Default('') String sceneText,
    String? illustrationUrl,
  }) = _ParentFavoriteSceneDto;

  factory ParentFavoriteSceneDto.fromJson(Map<String, dynamic> json) =>
      _$ParentFavoriteSceneDtoFromJson(json);
}

@freezed
abstract class ParentStoryReflectionDto with _$ParentStoryReflectionDto {
  const factory ParentStoryReflectionDto({
    @Default(0) int sessionId,
    @Default(<StoryEmotionDto>[]) List<StoryEmotionDto> emotions,
    ParentFavoriteSceneDto? favoriteScene,
    String? noteText,
    String? noteAudioUrl,
    String? noteSentAt,
  }) = _ParentStoryReflectionDto;

  factory ParentStoryReflectionDto.fromJson(Map<String, dynamic> json) =>
      _$ParentStoryReflectionDtoFromJson(json);
}

@freezed
abstract class ParentReadingFeedbackPageDto with _$ParentReadingFeedbackPageDto {
  const factory ParentReadingFeedbackPageDto({
    @Default(<ParentReadingFeedbackItemDto>[])
    List<ParentReadingFeedbackItemDto> items,
    @Default(0) int totalCount,
    @Default(0) int pageIndex,
    @Default(0) int pageSize,
    @Default(0) int totalPages,
    @Default(false) bool hasNextPage,
    @Default(false) bool hasPreviousPage,
  }) = _ParentReadingFeedbackPageDto;

  factory ParentReadingFeedbackPageDto.fromJson(Map<String, dynamic> json) =>
      _$ParentReadingFeedbackPageDtoFromJson(json);
}
