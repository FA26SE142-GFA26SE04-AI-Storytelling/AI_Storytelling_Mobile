import 'package:freezed_annotation/freezed_annotation.dart';

part 'community_learning_preview_dto.freezed.dart';
part 'community_learning_preview_dto.g.dart';

/// Dữ liệu xem trước bài học cộng đồng (nghe và câu đố).
@freezed
abstract class CommunityLearningPreviewDto with _$CommunityLearningPreviewDto {
  const factory CommunityLearningPreviewDto({
    required int storyId,
    int? versionId,
    ListeningPreviewDto? listening,
    QuizPreviewDto? quiz,
  }) = _CommunityLearningPreviewDto;

  factory CommunityLearningPreviewDto.fromJson(Map<String, dynamic> json) =>
      _$CommunityLearningPreviewDtoFromJson(json);
}

/// Dữ liệu bài tập nghe xem trước.
@freezed
abstract class ListeningPreviewDto with _$ListeningPreviewDto {
  const factory ListeningPreviewDto({
    @Default(<ListeningPreviewItemDto>[]) List<ListeningPreviewItemDto> items,
    @Default(<ListeningAgeSetDto>[]) List<ListeningAgeSetDto> ageSets,
  }) = _ListeningPreviewDto;

  factory ListeningPreviewDto.fromJson(Map<String, dynamic> json) =>
      _$ListeningPreviewDtoFromJson(json);
}

/// Nhóm bài tập nghe theo độ tuổi mục tiêu.
@freezed
abstract class ListeningAgeSetDto with _$ListeningAgeSetDto {
  const factory ListeningAgeSetDto({
    required int targetAge,
    @Default(<ListeningPreviewItemDto>[]) List<ListeningPreviewItemDto> items,
  }) = _ListeningAgeSetDto;

  factory ListeningAgeSetDto.fromJson(Map<String, dynamic> json) =>
      _$ListeningAgeSetDtoFromJson(json);
}

/// Một câu bài tập nghe xem trước.
@freezed
abstract class ListeningPreviewItemDto with _$ListeningPreviewItemDto {
  const factory ListeningPreviewItemDto({
    required int id,
    @Default('') String type,
    int? targetAge,
    int? sceneIndex,
    String? prompt,
    String? sourceQuote,
    String? characterName,
    String? hiddenWord,
    String? hint,
    String? explanation,
    String? targetLabel,
    @Default(<ListeningPreviewOptionDto>[])
    List<ListeningPreviewOptionDto> options,
  }) = _ListeningPreviewItemDto;

  factory ListeningPreviewItemDto.fromJson(Map<String, dynamic> json) =>
      _$ListeningPreviewItemDtoFromJson(json);
}

/// Lựa chọn cho câu bài tập nghe.
@freezed
abstract class ListeningPreviewOptionDto with _$ListeningPreviewOptionDto {
  const factory ListeningPreviewOptionDto({
    required int id,
    required int sortOrder,
    required String text,
    // Không khai báo `role`: Backend trả số (0–6) ở review, tên ở chỗ khác; khai String làm hỏng cả danh sách tương tác.
    @Default(false) bool isMatch,
  }) = _ListeningPreviewOptionDto;

  factory ListeningPreviewOptionDto.fromJson(Map<String, dynamic> json) =>
      _$ListeningPreviewOptionDtoFromJson(json);
}

/// Dữ liệu câu đố xem trước.
@freezed
abstract class QuizPreviewDto with _$QuizPreviewDto {
  const factory QuizPreviewDto({
    @Default(<QuizPreviewItemDto>[]) List<QuizPreviewItemDto> items,
  }) = _QuizPreviewDto;

  factory QuizPreviewDto.fromJson(Map<String, dynamic> json) =>
      _$QuizPreviewDtoFromJson(json);
}

/// Một câu hỏi câu đố xem trước.
@freezed
abstract class QuizPreviewItemDto with _$QuizPreviewItemDto {
  const factory QuizPreviewItemDto({
    int? id,
    @Default('') String type,
    @Default('') String question,
    String? correctAnswer,
    List<String>? choices,
  }) = _QuizPreviewItemDto;

  factory QuizPreviewItemDto.fromJson(Map<String, dynamic> json) =>
      _$QuizPreviewItemDtoFromJson(json);
}
