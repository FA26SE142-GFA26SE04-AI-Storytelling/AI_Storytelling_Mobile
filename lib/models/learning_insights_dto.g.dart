// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'learning_insights_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ParentReadingOverviewDto _$ParentReadingOverviewDtoFromJson(
  Map<String, dynamic> json,
) => _ParentReadingOverviewDto(
  completedSessions: (json['completedSessions'] as num?)?.toInt() ?? 0,
  distinctStoriesCompleted:
      (json['distinctStoriesCompleted'] as num?)?.toInt() ?? 0,
  unfinishedStories: (json['unfinishedStories'] as num?)?.toInt() ?? 0,
  totalTimeSpentSeconds: (json['totalTimeSpentSeconds'] as num?)?.toInt() ?? 0,
  quizStoriesTaken: (json['quizStoriesTaken'] as num?)?.toInt() ?? 0,
  averageQuizBestPercent: (json['averageQuizBestPercent'] as num?)?.toDouble(),
  feelingCounts:
      (json['feelingCounts'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const <String, int>{},
  emotionCounts:
      (json['emotionCounts'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const <String, int>{},
  expEarned: (json['expEarned'] as num?)?.toInt() ?? 0,
  wordsCollected: (json['wordsCollected'] as num?)?.toInt() ?? 0,
  retellCount: (json['retellCount'] as num?)?.toInt() ?? 0,
  readAloudGoodPercent: (json['readAloudGoodPercent'] as num?)?.toDouble(),
);

Map<String, dynamic> _$ParentReadingOverviewDtoToJson(
  _ParentReadingOverviewDto instance,
) => <String, dynamic>{
  'completedSessions': instance.completedSessions,
  'distinctStoriesCompleted': instance.distinctStoriesCompleted,
  'unfinishedStories': instance.unfinishedStories,
  'totalTimeSpentSeconds': instance.totalTimeSpentSeconds,
  'quizStoriesTaken': instance.quizStoriesTaken,
  'averageQuizBestPercent': instance.averageQuizBestPercent,
  'feelingCounts': instance.feelingCounts,
  'emotionCounts': instance.emotionCounts,
  'expEarned': instance.expEarned,
  'wordsCollected': instance.wordsCollected,
  'retellCount': instance.retellCount,
  'readAloudGoodPercent': instance.readAloudGoodPercent,
};

_ChildSkillVoiceDto _$ChildSkillVoiceDtoFromJson(Map<String, dynamic> json) =>
    _ChildSkillVoiceDto(
      recordings: (json['recordings'] as num?)?.toInt() ?? 0,
      goodWords: (json['goodWords'] as num?)?.toInt() ?? 0,
      retryWords: (json['retryWords'] as num?)?.toInt() ?? 0,
      skippedWords: (json['skippedWords'] as num?)?.toInt() ?? 0,
      totalWords: (json['totalWords'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ChildSkillVoiceDtoToJson(_ChildSkillVoiceDto instance) =>
    <String, dynamic>{
      'recordings': instance.recordings,
      'goodWords': instance.goodWords,
      'retryWords': instance.retryWords,
      'skippedWords': instance.skippedWords,
      'totalWords': instance.totalWords,
    };

_ChildSkillResultDto _$ChildSkillResultDtoFromJson(Map<String, dynamic> json) =>
    _ChildSkillResultDto(
      code: json['code'] as String? ?? '',
      name: json['name'] as String? ?? '',
      scoringMode: json['scoringMode'] as String? ?? '',
      label: json['label'] as String? ?? '',
      labelText: json['labelText'] as String? ?? '',
      score: (json['score'] as num?)?.toDouble(),
      validTurns: (json['validTurns'] as num?)?.toInt() ?? 0,
      storyCount: (json['storyCount'] as num?)?.toInt() ?? 0,
      participatedCount: (json['participatedCount'] as num?)?.toInt() ?? 0,
      voice: json['voice'] == null
          ? null
          : ChildSkillVoiceDto.fromJson(json['voice'] as Map<String, dynamic>),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$ChildSkillResultDtoToJson(
  _ChildSkillResultDto instance,
) => <String, dynamic>{
  'code': instance.code,
  'name': instance.name,
  'scoringMode': instance.scoringMode,
  'label': instance.label,
  'labelText': instance.labelText,
  'score': instance.score,
  'validTurns': instance.validTurns,
  'storyCount': instance.storyCount,
  'participatedCount': instance.participatedCount,
  'voice': instance.voice,
  'note': instance.note,
};

_ChildSkillProfileDto _$ChildSkillProfileDtoFromJson(
  Map<String, dynamic> json,
) => _ChildSkillProfileDto(
  skills:
      (json['skills'] as List<dynamic>?)
          ?.map((e) => ChildSkillResultDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ChildSkillResultDto>[],
  message: json['message'] as String?,
);

Map<String, dynamic> _$ChildSkillProfileDtoToJson(
  _ChildSkillProfileDto instance,
) => <String, dynamic>{'skills': instance.skills, 'message': instance.message};

_ChildRoadmapEnrollmentDto _$ChildRoadmapEnrollmentDtoFromJson(
  Map<String, dynamic> json,
) => _ChildRoadmapEnrollmentDto(
  id: (json['id'] as num?)?.toInt() ?? 0,
  roadmapName: json['roadmapName'] as String? ?? '',
  outcomeGoal: json['outcomeGoal'] as String?,
  status: json['status'] as String? ?? '',
  totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
  completedCount: (json['completedCount'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$ChildRoadmapEnrollmentDtoToJson(
  _ChildRoadmapEnrollmentDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'roadmapName': instance.roadmapName,
  'outcomeGoal': instance.outcomeGoal,
  'status': instance.status,
  'totalCount': instance.totalCount,
  'completedCount': instance.completedCount,
};

_RoadmapRecommendationDto _$RoadmapRecommendationDtoFromJson(
  Map<String, dynamic> json,
) => _RoadmapRecommendationDto(
  roadmapId: (json['roadmapId'] as num?)?.toInt() ?? 0,
  name: json['name'] as String? ?? '',
  storyCount: (json['storyCount'] as num?)?.toInt() ?? 0,
  totalDays: (json['totalDays'] as num?)?.toInt() ?? 0,
  completedBefore: json['completedBefore'] as bool? ?? false,
  reason: json['reason'] as String?,
);

Map<String, dynamic> _$RoadmapRecommendationDtoToJson(
  _RoadmapRecommendationDto instance,
) => <String, dynamic>{
  'roadmapId': instance.roadmapId,
  'name': instance.name,
  'storyCount': instance.storyCount,
  'totalDays': instance.totalDays,
  'completedBefore': instance.completedBefore,
  'reason': instance.reason,
};

_ChildRoadmapRecommendationsDto _$ChildRoadmapRecommendationsDtoFromJson(
  Map<String, dynamic> json,
) => _ChildRoadmapRecommendationsDto(
  mode: json['mode'] as String? ?? '',
  message: json['message'] as String?,
  weakSkills:
      (json['weakSkills'] as List<dynamic>?)
          ?.map((e) => ChildSkillResultDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ChildSkillResultDto>[],
  roadmaps:
      (json['roadmaps'] as List<dynamic>?)
          ?.map(
            (e) => RoadmapRecommendationDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <RoadmapRecommendationDto>[],
);

Map<String, dynamic> _$ChildRoadmapRecommendationsDtoToJson(
  _ChildRoadmapRecommendationsDto instance,
) => <String, dynamic>{
  'mode': instance.mode,
  'message': instance.message,
  'weakSkills': instance.weakSkills,
  'roadmaps': instance.roadmaps,
};
