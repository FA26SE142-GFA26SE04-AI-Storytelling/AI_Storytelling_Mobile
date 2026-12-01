// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'community_learning_preview_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CommunityLearningPreviewDto _$CommunityLearningPreviewDtoFromJson(
  Map<String, dynamic> json,
) => _CommunityLearningPreviewDto(
  storyId: (json['storyId'] as num).toInt(),
  versionId: (json['versionId'] as num?)?.toInt(),
  listening: json['listening'] == null
      ? null
      : ListeningPreviewDto.fromJson(json['listening'] as Map<String, dynamic>),
  quiz: json['quiz'] == null
      ? null
      : QuizPreviewDto.fromJson(json['quiz'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CommunityLearningPreviewDtoToJson(
  _CommunityLearningPreviewDto instance,
) => <String, dynamic>{
  'storyId': instance.storyId,
  'versionId': instance.versionId,
  'listening': instance.listening,
  'quiz': instance.quiz,
};

_ListeningPreviewDto _$ListeningPreviewDtoFromJson(Map<String, dynamic> json) =>
    _ListeningPreviewDto(
      items:
          (json['items'] as List<dynamic>?)
              ?.map(
                (e) =>
                    ListeningPreviewItemDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ListeningPreviewItemDto>[],
      ageSets:
          (json['ageSets'] as List<dynamic>?)
              ?.map(
                (e) => ListeningAgeSetDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ListeningAgeSetDto>[],
    );

Map<String, dynamic> _$ListeningPreviewDtoToJson(
  _ListeningPreviewDto instance,
) => <String, dynamic>{'items': instance.items, 'ageSets': instance.ageSets};

_ListeningAgeSetDto _$ListeningAgeSetDtoFromJson(Map<String, dynamic> json) =>
    _ListeningAgeSetDto(
      targetAge: (json['targetAge'] as num).toInt(),
      items:
          (json['items'] as List<dynamic>?)
              ?.map(
                (e) =>
                    ListeningPreviewItemDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <ListeningPreviewItemDto>[],
    );

Map<String, dynamic> _$ListeningAgeSetDtoToJson(_ListeningAgeSetDto instance) =>
    <String, dynamic>{'targetAge': instance.targetAge, 'items': instance.items};

_ListeningPreviewItemDto _$ListeningPreviewItemDtoFromJson(
  Map<String, dynamic> json,
) => _ListeningPreviewItemDto(
  id: (json['id'] as num).toInt(),
  type: json['type'] as String? ?? '',
  targetAge: (json['targetAge'] as num?)?.toInt(),
  sceneIndex: (json['sceneIndex'] as num?)?.toInt(),
  prompt: json['prompt'] as String?,
  sourceQuote: json['sourceQuote'] as String?,
  characterName: json['characterName'] as String?,
  hiddenWord: json['hiddenWord'] as String?,
  hint: json['hint'] as String?,
  explanation: json['explanation'] as String?,
  targetLabel: json['targetLabel'] as String?,
  options:
      (json['options'] as List<dynamic>?)
          ?.map(
            (e) =>
                ListeningPreviewOptionDto.fromJson(e as Map<String, dynamic>),
          )
          .toList() ??
      const <ListeningPreviewOptionDto>[],
);

Map<String, dynamic> _$ListeningPreviewItemDtoToJson(
  _ListeningPreviewItemDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': instance.type,
  'targetAge': instance.targetAge,
  'sceneIndex': instance.sceneIndex,
  'prompt': instance.prompt,
  'sourceQuote': instance.sourceQuote,
  'characterName': instance.characterName,
  'hiddenWord': instance.hiddenWord,
  'hint': instance.hint,
  'explanation': instance.explanation,
  'targetLabel': instance.targetLabel,
  'options': instance.options,
};

_ListeningPreviewOptionDto _$ListeningPreviewOptionDtoFromJson(
  Map<String, dynamic> json,
) => _ListeningPreviewOptionDto(
  id: (json['id'] as num).toInt(),
  sortOrder: (json['sortOrder'] as num).toInt(),
  text: json['text'] as String,
  isMatch: json['isMatch'] as bool? ?? false,
  role: json['role'] as String?,
);

Map<String, dynamic> _$ListeningPreviewOptionDtoToJson(
  _ListeningPreviewOptionDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'sortOrder': instance.sortOrder,
  'text': instance.text,
  'isMatch': instance.isMatch,
  'role': instance.role,
};

_QuizPreviewDto _$QuizPreviewDtoFromJson(Map<String, dynamic> json) =>
    _QuizPreviewDto(
      items:
          (json['items'] as List<dynamic>?)
              ?.map(
                (e) => QuizPreviewItemDto.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <QuizPreviewItemDto>[],
    );

Map<String, dynamic> _$QuizPreviewDtoToJson(_QuizPreviewDto instance) =>
    <String, dynamic>{'items': instance.items};

_QuizPreviewItemDto _$QuizPreviewItemDtoFromJson(Map<String, dynamic> json) =>
    _QuizPreviewItemDto(
      id: (json['id'] as num?)?.toInt(),
      type: json['type'] as String? ?? '',
      question: json['question'] as String? ?? '',
      correctAnswer: json['correctAnswer'] as String?,
      choices: (json['choices'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$QuizPreviewItemDtoToJson(_QuizPreviewItemDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'question': instance.question,
      'correctAnswer': instance.correctAnswer,
      'choices': instance.choices,
    };
