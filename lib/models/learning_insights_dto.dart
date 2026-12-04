import 'package:freezed_annotation/freezed_annotation.dart';

part 'learning_insights_dto.freezed.dart';
part 'learning_insights_dto.g.dart';

@freezed
abstract class ParentReadingOverviewDto with _$ParentReadingOverviewDto {
  const factory ParentReadingOverviewDto({
    @Default(0) int completedSessions,
    @Default(0) int distinctStoriesCompleted,
    @Default(0) int unfinishedStories,
    @Default(0) int totalTimeSpentSeconds,
    @Default(0) int quizStoriesTaken,
    double? averageQuizBestPercent,

    /// Khoá: VeryLike / Like / Neutral / Dislike / None.
    @Default(<String, int>{}) Map<String, int> feelingCounts,
    @Default(<String, int>{}) Map<String, int> emotionCounts,
    @Default(0) int expEarned,
    @Default(0) int wordsCollected,
    @Default(0) int retellCount,
    double? readAloudGoodPercent,
  }) = _ParentReadingOverviewDto;

  factory ParentReadingOverviewDto.fromJson(Map<String, dynamic> json) =>
      _$ParentReadingOverviewDtoFromJson(json);
}

@freezed
abstract class ChildSkillVoiceDto with _$ChildSkillVoiceDto {
  const factory ChildSkillVoiceDto({
    @Default(0) int recordings,
    @Default(0) int goodWords,
    @Default(0) int retryWords,
    @Default(0) int skippedWords,
    @Default(0) int totalWords,
  }) = _ChildSkillVoiceDto;

  factory ChildSkillVoiceDto.fromJson(Map<String, dynamic> json) =>
      _$ChildSkillVoiceDtoFromJson(json);
}

@freezed
abstract class ChildSkillResultDto with _$ChildSkillResultDto {
  const factory ChildSkillResultDto({
    @Default('') String code,
    @Default('') String name,
    @Default('') String scoringMode,
    @Default('') String label,
    @Default('') String labelText,
    double? score,
    @Default(0) int validTurns,
    @Default(0) int storyCount,
    @Default(0) int participatedCount,
    ChildSkillVoiceDto? voice,
    String? note,
  }) = _ChildSkillResultDto;

  factory ChildSkillResultDto.fromJson(Map<String, dynamic> json) =>
      _$ChildSkillResultDtoFromJson(json);
}

@freezed
abstract class ChildSkillProfileDto with _$ChildSkillProfileDto {
  const factory ChildSkillProfileDto({
    @Default(<ChildSkillResultDto>[]) List<ChildSkillResultDto> skills,
    String? message,
  }) = _ChildSkillProfileDto;

  factory ChildSkillProfileDto.fromJson(Map<String, dynamic> json) =>
      _$ChildSkillProfileDtoFromJson(json);
}

@freezed
abstract class ChildRoadmapEnrollmentDto with _$ChildRoadmapEnrollmentDto {
  const factory ChildRoadmapEnrollmentDto({
    @Default(0) int id,
    @Default('') String roadmapName,
    String? outcomeGoal,
    @Default('') String status,
    @Default(0) int totalCount,
    @Default(0) int completedCount,
  }) = _ChildRoadmapEnrollmentDto;

  factory ChildRoadmapEnrollmentDto.fromJson(Map<String, dynamic> json) =>
      _$ChildRoadmapEnrollmentDtoFromJson(json);
}

@freezed
abstract class RoadmapRecommendationDto with _$RoadmapRecommendationDto {
  const factory RoadmapRecommendationDto({
    @Default(0) int roadmapId,
    @Default('') String name,
    @Default(0) int storyCount,
    @Default(0) int totalDays,
    @Default(false) bool completedBefore,
    String? reason,
  }) = _RoadmapRecommendationDto;

  factory RoadmapRecommendationDto.fromJson(Map<String, dynamic> json) =>
      _$RoadmapRecommendationDtoFromJson(json);
}

@freezed
abstract class ChildRoadmapRecommendationsDto
    with _$ChildRoadmapRecommendationsDto {
  const factory ChildRoadmapRecommendationsDto({
    @Default('') String mode,
    String? message,
    @Default(<ChildSkillResultDto>[]) List<ChildSkillResultDto> weakSkills,
    @Default(<RoadmapRecommendationDto>[])
    List<RoadmapRecommendationDto> roadmaps,
  }) = _ChildRoadmapRecommendationsDto;

  factory ChildRoadmapRecommendationsDto.fromJson(Map<String, dynamic> json) =>
      _$ChildRoadmapRecommendationsDtoFromJson(json);
}
