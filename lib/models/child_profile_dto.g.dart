// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'child_profile_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChildProfileDto _$ChildProfileDtoFromJson(Map<String, dynamic> json) =>
    _ChildProfileDto(
      id: (json['id'] as num).toInt(),
      nickname: json['nickname'] as String,
      avatarId: json['avatarId'] as String,
      ageBand: json['ageBand'] as String,
      status: json['status'] as String,
      age: (json['age'] as num?)?.toInt(),
      birthMonth: (json['birthMonth'] as num?)?.toInt(),
      birthYear: (json['birthYear'] as num?)?.toInt(),
      language: json['language'] as String?,
      createdAt: json['createdAt'] as String?,
      ownerUserId: (json['ownerUserId'] as num?)?.toInt(),
      shouldReapplyBlockedPreset: json['shouldReapplyBlockedPreset'] as bool?,
      suggestedReadingMode: json['suggestedReadingMode'] as String?,
    );

Map<String, dynamic> _$ChildProfileDtoToJson(_ChildProfileDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'nickname': instance.nickname,
      'avatarId': instance.avatarId,
      'ageBand': instance.ageBand,
      'status': instance.status,
      'age': instance.age,
      'birthMonth': instance.birthMonth,
      'birthYear': instance.birthYear,
      'language': instance.language,
      'createdAt': instance.createdAt,
      'ownerUserId': instance.ownerUserId,
      'shouldReapplyBlockedPreset': instance.shouldReapplyBlockedPreset,
      'suggestedReadingMode': instance.suggestedReadingMode,
    };
