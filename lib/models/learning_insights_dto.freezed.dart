// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'learning_insights_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ParentReadingOverviewDto {

 int get completedSessions; int get distinctStoriesCompleted; int get unfinishedStories; int get totalTimeSpentSeconds; int get quizStoriesTaken; double? get averageQuizBestPercent;/// Khoá: VeryLike / Like / Neutral / Dislike / None.
 Map<String, int> get feelingCounts; Map<String, int> get emotionCounts; int get expEarned; int get wordsCollected; int get retellCount; double? get readAloudGoodPercent;
/// Create a copy of ParentReadingOverviewDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ParentReadingOverviewDtoCopyWith<ParentReadingOverviewDto> get copyWith => _$ParentReadingOverviewDtoCopyWithImpl<ParentReadingOverviewDto>(this as ParentReadingOverviewDto, _$identity);

  /// Serializes this ParentReadingOverviewDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ParentReadingOverviewDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ParentReadingOverviewDto&&(identical(other.completedSessions, _this.completedSessions) || other.completedSessions == _this.completedSessions)&&(identical(other.distinctStoriesCompleted, _this.distinctStoriesCompleted) || other.distinctStoriesCompleted == _this.distinctStoriesCompleted)&&(identical(other.unfinishedStories, _this.unfinishedStories) || other.unfinishedStories == _this.unfinishedStories)&&(identical(other.totalTimeSpentSeconds, _this.totalTimeSpentSeconds) || other.totalTimeSpentSeconds == _this.totalTimeSpentSeconds)&&(identical(other.quizStoriesTaken, _this.quizStoriesTaken) || other.quizStoriesTaken == _this.quizStoriesTaken)&&(identical(other.averageQuizBestPercent, _this.averageQuizBestPercent) || other.averageQuizBestPercent == _this.averageQuizBestPercent)&&const DeepCollectionEquality().equals(other.feelingCounts, _this.feelingCounts)&&const DeepCollectionEquality().equals(other.emotionCounts, _this.emotionCounts)&&(identical(other.expEarned, _this.expEarned) || other.expEarned == _this.expEarned)&&(identical(other.wordsCollected, _this.wordsCollected) || other.wordsCollected == _this.wordsCollected)&&(identical(other.retellCount, _this.retellCount) || other.retellCount == _this.retellCount)&&(identical(other.readAloudGoodPercent, _this.readAloudGoodPercent) || other.readAloudGoodPercent == _this.readAloudGoodPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ParentReadingOverviewDto;
  return Object.hash(runtimeType,_this.completedSessions,_this.distinctStoriesCompleted,_this.unfinishedStories,_this.totalTimeSpentSeconds,_this.quizStoriesTaken,_this.averageQuizBestPercent,const DeepCollectionEquality().hash(_this.feelingCounts),const DeepCollectionEquality().hash(_this.emotionCounts),_this.expEarned,_this.wordsCollected,_this.retellCount,_this.readAloudGoodPercent);
}

@override
String toString() {
  final _this = this as ParentReadingOverviewDto;
  return 'ParentReadingOverviewDto(completedSessions: ${_this.completedSessions}, distinctStoriesCompleted: ${_this.distinctStoriesCompleted}, unfinishedStories: ${_this.unfinishedStories}, totalTimeSpentSeconds: ${_this.totalTimeSpentSeconds}, quizStoriesTaken: ${_this.quizStoriesTaken}, averageQuizBestPercent: ${_this.averageQuizBestPercent}, feelingCounts: ${_this.feelingCounts}, emotionCounts: ${_this.emotionCounts}, expEarned: ${_this.expEarned}, wordsCollected: ${_this.wordsCollected}, retellCount: ${_this.retellCount}, readAloudGoodPercent: ${_this.readAloudGoodPercent})';
}


}

/// @nodoc
abstract mixin class $ParentReadingOverviewDtoCopyWith<$Res>  {
  factory $ParentReadingOverviewDtoCopyWith(ParentReadingOverviewDto value, $Res Function(ParentReadingOverviewDto) _then) = _$ParentReadingOverviewDtoCopyWithImpl;
@useResult
$Res call({
 int completedSessions, int distinctStoriesCompleted, int unfinishedStories, int totalTimeSpentSeconds, int quizStoriesTaken, double? averageQuizBestPercent, Map<String, int> feelingCounts, Map<String, int> emotionCounts, int expEarned, int wordsCollected, int retellCount, double? readAloudGoodPercent
});




}
/// @nodoc
class _$ParentReadingOverviewDtoCopyWithImpl<$Res>
    implements $ParentReadingOverviewDtoCopyWith<$Res> {
  _$ParentReadingOverviewDtoCopyWithImpl(this._self, this._then);

  final ParentReadingOverviewDto _self;
  final $Res Function(ParentReadingOverviewDto) _then;

/// Create a copy of ParentReadingOverviewDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? completedSessions = null,Object? distinctStoriesCompleted = null,Object? unfinishedStories = null,Object? totalTimeSpentSeconds = null,Object? quizStoriesTaken = null,Object? averageQuizBestPercent = freezed,Object? feelingCounts = null,Object? emotionCounts = null,Object? expEarned = null,Object? wordsCollected = null,Object? retellCount = null,Object? readAloudGoodPercent = freezed,}) {
  return _then(ParentReadingOverviewDto(
completedSessions: null == completedSessions ? _self.completedSessions : completedSessions // ignore: cast_nullable_to_non_nullable
as int,distinctStoriesCompleted: null == distinctStoriesCompleted ? _self.distinctStoriesCompleted : distinctStoriesCompleted // ignore: cast_nullable_to_non_nullable
as int,unfinishedStories: null == unfinishedStories ? _self.unfinishedStories : unfinishedStories // ignore: cast_nullable_to_non_nullable
as int,totalTimeSpentSeconds: null == totalTimeSpentSeconds ? _self.totalTimeSpentSeconds : totalTimeSpentSeconds // ignore: cast_nullable_to_non_nullable
as int,quizStoriesTaken: null == quizStoriesTaken ? _self.quizStoriesTaken : quizStoriesTaken // ignore: cast_nullable_to_non_nullable
as int,averageQuizBestPercent: freezed == averageQuizBestPercent ? _self.averageQuizBestPercent : averageQuizBestPercent // ignore: cast_nullable_to_non_nullable
as double?,feelingCounts: null == feelingCounts ? _self.feelingCounts : feelingCounts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,emotionCounts: null == emotionCounts ? _self.emotionCounts : emotionCounts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,expEarned: null == expEarned ? _self.expEarned : expEarned // ignore: cast_nullable_to_non_nullable
as int,wordsCollected: null == wordsCollected ? _self.wordsCollected : wordsCollected // ignore: cast_nullable_to_non_nullable
as int,retellCount: null == retellCount ? _self.retellCount : retellCount // ignore: cast_nullable_to_non_nullable
as int,readAloudGoodPercent: freezed == readAloudGoodPercent ? _self.readAloudGoodPercent : readAloudGoodPercent // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [ParentReadingOverviewDto].
extension ParentReadingOverviewDtoPatterns on ParentReadingOverviewDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ParentReadingOverviewDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ParentReadingOverviewDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ParentReadingOverviewDto value)  $default,){
final _that = this;
switch (_that) {
case _ParentReadingOverviewDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ParentReadingOverviewDto value)?  $default,){
final _that = this;
switch (_that) {
case _ParentReadingOverviewDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int completedSessions,  int distinctStoriesCompleted,  int unfinishedStories,  int totalTimeSpentSeconds,  int quizStoriesTaken,  double? averageQuizBestPercent,  Map<String, int> feelingCounts,  Map<String, int> emotionCounts,  int expEarned,  int wordsCollected,  int retellCount,  double? readAloudGoodPercent)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ParentReadingOverviewDto() when $default != null:
return $default(_that.completedSessions,_that.distinctStoriesCompleted,_that.unfinishedStories,_that.totalTimeSpentSeconds,_that.quizStoriesTaken,_that.averageQuizBestPercent,_that.feelingCounts,_that.emotionCounts,_that.expEarned,_that.wordsCollected,_that.retellCount,_that.readAloudGoodPercent);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int completedSessions,  int distinctStoriesCompleted,  int unfinishedStories,  int totalTimeSpentSeconds,  int quizStoriesTaken,  double? averageQuizBestPercent,  Map<String, int> feelingCounts,  Map<String, int> emotionCounts,  int expEarned,  int wordsCollected,  int retellCount,  double? readAloudGoodPercent)  $default,) {final _that = this;
switch (_that) {
case _ParentReadingOverviewDto():
return $default(_that.completedSessions,_that.distinctStoriesCompleted,_that.unfinishedStories,_that.totalTimeSpentSeconds,_that.quizStoriesTaken,_that.averageQuizBestPercent,_that.feelingCounts,_that.emotionCounts,_that.expEarned,_that.wordsCollected,_that.retellCount,_that.readAloudGoodPercent);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int completedSessions,  int distinctStoriesCompleted,  int unfinishedStories,  int totalTimeSpentSeconds,  int quizStoriesTaken,  double? averageQuizBestPercent,  Map<String, int> feelingCounts,  Map<String, int> emotionCounts,  int expEarned,  int wordsCollected,  int retellCount,  double? readAloudGoodPercent)?  $default,) {final _that = this;
switch (_that) {
case _ParentReadingOverviewDto() when $default != null:
return $default(_that.completedSessions,_that.distinctStoriesCompleted,_that.unfinishedStories,_that.totalTimeSpentSeconds,_that.quizStoriesTaken,_that.averageQuizBestPercent,_that.feelingCounts,_that.emotionCounts,_that.expEarned,_that.wordsCollected,_that.retellCount,_that.readAloudGoodPercent);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ParentReadingOverviewDto implements ParentReadingOverviewDto {
  const _ParentReadingOverviewDto({this.completedSessions = 0, this.distinctStoriesCompleted = 0, this.unfinishedStories = 0, this.totalTimeSpentSeconds = 0, this.quizStoriesTaken = 0, this.averageQuizBestPercent,  Map<String, int> feelingCounts = const <String, int>{},  Map<String, int> emotionCounts = const <String, int>{}, this.expEarned = 0, this.wordsCollected = 0, this.retellCount = 0, this.readAloudGoodPercent}): _feelingCounts = feelingCounts,_emotionCounts = emotionCounts;
  factory _ParentReadingOverviewDto.fromJson(Map<String, dynamic> json) => _$ParentReadingOverviewDtoFromJson(json);

@override@JsonKey() final  int completedSessions;
@override@JsonKey() final  int distinctStoriesCompleted;
@override@JsonKey() final  int unfinishedStories;
@override@JsonKey() final  int totalTimeSpentSeconds;
@override@JsonKey() final  int quizStoriesTaken;
@override final  double? averageQuizBestPercent;
/// Khoá: VeryLike / Like / Neutral / Dislike / None.
 final  Map<String, int> _feelingCounts;
/// Khoá: VeryLike / Like / Neutral / Dislike / None.
@override@JsonKey() Map<String, int> get feelingCounts {
  if (_feelingCounts is EqualUnmodifiableMapView) return _feelingCounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_feelingCounts);
}

 final  Map<String, int> _emotionCounts;
@override@JsonKey() Map<String, int> get emotionCounts {
  if (_emotionCounts is EqualUnmodifiableMapView) return _emotionCounts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_emotionCounts);
}

@override@JsonKey() final  int expEarned;
@override@JsonKey() final  int wordsCollected;
@override@JsonKey() final  int retellCount;
@override final  double? readAloudGoodPercent;

/// Create a copy of ParentReadingOverviewDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ParentReadingOverviewDtoCopyWith<_ParentReadingOverviewDto> get copyWith => __$ParentReadingOverviewDtoCopyWithImpl<_ParentReadingOverviewDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ParentReadingOverviewDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ParentReadingOverviewDto&&(identical(other.completedSessions, completedSessions) || other.completedSessions == completedSessions)&&(identical(other.distinctStoriesCompleted, distinctStoriesCompleted) || other.distinctStoriesCompleted == distinctStoriesCompleted)&&(identical(other.unfinishedStories, unfinishedStories) || other.unfinishedStories == unfinishedStories)&&(identical(other.totalTimeSpentSeconds, totalTimeSpentSeconds) || other.totalTimeSpentSeconds == totalTimeSpentSeconds)&&(identical(other.quizStoriesTaken, quizStoriesTaken) || other.quizStoriesTaken == quizStoriesTaken)&&(identical(other.averageQuizBestPercent, averageQuizBestPercent) || other.averageQuizBestPercent == averageQuizBestPercent)&&const DeepCollectionEquality().equals(other.feelingCounts, _feelingCounts)&&const DeepCollectionEquality().equals(other.emotionCounts, _emotionCounts)&&(identical(other.expEarned, expEarned) || other.expEarned == expEarned)&&(identical(other.wordsCollected, wordsCollected) || other.wordsCollected == wordsCollected)&&(identical(other.retellCount, retellCount) || other.retellCount == retellCount)&&(identical(other.readAloudGoodPercent, readAloudGoodPercent) || other.readAloudGoodPercent == readAloudGoodPercent));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,completedSessions,distinctStoriesCompleted,unfinishedStories,totalTimeSpentSeconds,quizStoriesTaken,averageQuizBestPercent,const DeepCollectionEquality().hash(_feelingCounts),const DeepCollectionEquality().hash(_emotionCounts),expEarned,wordsCollected,retellCount,readAloudGoodPercent);
}

@override
String toString() {
    return 'ParentReadingOverviewDto(completedSessions: $completedSessions, distinctStoriesCompleted: $distinctStoriesCompleted, unfinishedStories: $unfinishedStories, totalTimeSpentSeconds: $totalTimeSpentSeconds, quizStoriesTaken: $quizStoriesTaken, averageQuizBestPercent: $averageQuizBestPercent, feelingCounts: $feelingCounts, emotionCounts: $emotionCounts, expEarned: $expEarned, wordsCollected: $wordsCollected, retellCount: $retellCount, readAloudGoodPercent: $readAloudGoodPercent)';
}


}

/// @nodoc
abstract mixin class _$ParentReadingOverviewDtoCopyWith<$Res> implements $ParentReadingOverviewDtoCopyWith<$Res> {
  factory _$ParentReadingOverviewDtoCopyWith(_ParentReadingOverviewDto value, $Res Function(_ParentReadingOverviewDto) _then) = __$ParentReadingOverviewDtoCopyWithImpl;
@override @useResult
$Res call({
 int completedSessions, int distinctStoriesCompleted, int unfinishedStories, int totalTimeSpentSeconds, int quizStoriesTaken, double? averageQuizBestPercent, Map<String, int> feelingCounts, Map<String, int> emotionCounts, int expEarned, int wordsCollected, int retellCount, double? readAloudGoodPercent
});




}
/// @nodoc
class __$ParentReadingOverviewDtoCopyWithImpl<$Res>
    implements _$ParentReadingOverviewDtoCopyWith<$Res> {
  __$ParentReadingOverviewDtoCopyWithImpl(this._self, this._then);

  final _ParentReadingOverviewDto _self;
  final $Res Function(_ParentReadingOverviewDto) _then;

/// Create a copy of ParentReadingOverviewDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? completedSessions = null,Object? distinctStoriesCompleted = null,Object? unfinishedStories = null,Object? totalTimeSpentSeconds = null,Object? quizStoriesTaken = null,Object? averageQuizBestPercent = freezed,Object? feelingCounts = null,Object? emotionCounts = null,Object? expEarned = null,Object? wordsCollected = null,Object? retellCount = null,Object? readAloudGoodPercent = freezed,}) {
  return _then(_ParentReadingOverviewDto(
completedSessions: null == completedSessions ? _self.completedSessions : completedSessions // ignore: cast_nullable_to_non_nullable
as int,distinctStoriesCompleted: null == distinctStoriesCompleted ? _self.distinctStoriesCompleted : distinctStoriesCompleted // ignore: cast_nullable_to_non_nullable
as int,unfinishedStories: null == unfinishedStories ? _self.unfinishedStories : unfinishedStories // ignore: cast_nullable_to_non_nullable
as int,totalTimeSpentSeconds: null == totalTimeSpentSeconds ? _self.totalTimeSpentSeconds : totalTimeSpentSeconds // ignore: cast_nullable_to_non_nullable
as int,quizStoriesTaken: null == quizStoriesTaken ? _self.quizStoriesTaken : quizStoriesTaken // ignore: cast_nullable_to_non_nullable
as int,averageQuizBestPercent: freezed == averageQuizBestPercent ? _self.averageQuizBestPercent : averageQuizBestPercent // ignore: cast_nullable_to_non_nullable
as double?,feelingCounts: null == feelingCounts ? _self._feelingCounts : feelingCounts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,emotionCounts: null == emotionCounts ? _self._emotionCounts : emotionCounts // ignore: cast_nullable_to_non_nullable
as Map<String, int>,expEarned: null == expEarned ? _self.expEarned : expEarned // ignore: cast_nullable_to_non_nullable
as int,wordsCollected: null == wordsCollected ? _self.wordsCollected : wordsCollected // ignore: cast_nullable_to_non_nullable
as int,retellCount: null == retellCount ? _self.retellCount : retellCount // ignore: cast_nullable_to_non_nullable
as int,readAloudGoodPercent: freezed == readAloudGoodPercent ? _self.readAloudGoodPercent : readAloudGoodPercent // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}


/// @nodoc
mixin _$ChildSkillVoiceDto {

 int get recordings; int get goodWords; int get retryWords; int get skippedWords; int get totalWords;
/// Create a copy of ChildSkillVoiceDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChildSkillVoiceDtoCopyWith<ChildSkillVoiceDto> get copyWith => _$ChildSkillVoiceDtoCopyWithImpl<ChildSkillVoiceDto>(this as ChildSkillVoiceDto, _$identity);

  /// Serializes this ChildSkillVoiceDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChildSkillVoiceDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChildSkillVoiceDto&&(identical(other.recordings, _this.recordings) || other.recordings == _this.recordings)&&(identical(other.goodWords, _this.goodWords) || other.goodWords == _this.goodWords)&&(identical(other.retryWords, _this.retryWords) || other.retryWords == _this.retryWords)&&(identical(other.skippedWords, _this.skippedWords) || other.skippedWords == _this.skippedWords)&&(identical(other.totalWords, _this.totalWords) || other.totalWords == _this.totalWords));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChildSkillVoiceDto;
  return Object.hash(runtimeType,_this.recordings,_this.goodWords,_this.retryWords,_this.skippedWords,_this.totalWords);
}

@override
String toString() {
  final _this = this as ChildSkillVoiceDto;
  return 'ChildSkillVoiceDto(recordings: ${_this.recordings}, goodWords: ${_this.goodWords}, retryWords: ${_this.retryWords}, skippedWords: ${_this.skippedWords}, totalWords: ${_this.totalWords})';
}


}

/// @nodoc
abstract mixin class $ChildSkillVoiceDtoCopyWith<$Res>  {
  factory $ChildSkillVoiceDtoCopyWith(ChildSkillVoiceDto value, $Res Function(ChildSkillVoiceDto) _then) = _$ChildSkillVoiceDtoCopyWithImpl;
@useResult
$Res call({
 int recordings, int goodWords, int retryWords, int skippedWords, int totalWords
});




}
/// @nodoc
class _$ChildSkillVoiceDtoCopyWithImpl<$Res>
    implements $ChildSkillVoiceDtoCopyWith<$Res> {
  _$ChildSkillVoiceDtoCopyWithImpl(this._self, this._then);

  final ChildSkillVoiceDto _self;
  final $Res Function(ChildSkillVoiceDto) _then;

/// Create a copy of ChildSkillVoiceDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? recordings = null,Object? goodWords = null,Object? retryWords = null,Object? skippedWords = null,Object? totalWords = null,}) {
  return _then(ChildSkillVoiceDto(
recordings: null == recordings ? _self.recordings : recordings // ignore: cast_nullable_to_non_nullable
as int,goodWords: null == goodWords ? _self.goodWords : goodWords // ignore: cast_nullable_to_non_nullable
as int,retryWords: null == retryWords ? _self.retryWords : retryWords // ignore: cast_nullable_to_non_nullable
as int,skippedWords: null == skippedWords ? _self.skippedWords : skippedWords // ignore: cast_nullable_to_non_nullable
as int,totalWords: null == totalWords ? _self.totalWords : totalWords // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ChildSkillVoiceDto].
extension ChildSkillVoiceDtoPatterns on ChildSkillVoiceDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChildSkillVoiceDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChildSkillVoiceDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChildSkillVoiceDto value)  $default,){
final _that = this;
switch (_that) {
case _ChildSkillVoiceDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChildSkillVoiceDto value)?  $default,){
final _that = this;
switch (_that) {
case _ChildSkillVoiceDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int recordings,  int goodWords,  int retryWords,  int skippedWords,  int totalWords)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChildSkillVoiceDto() when $default != null:
return $default(_that.recordings,_that.goodWords,_that.retryWords,_that.skippedWords,_that.totalWords);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int recordings,  int goodWords,  int retryWords,  int skippedWords,  int totalWords)  $default,) {final _that = this;
switch (_that) {
case _ChildSkillVoiceDto():
return $default(_that.recordings,_that.goodWords,_that.retryWords,_that.skippedWords,_that.totalWords);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int recordings,  int goodWords,  int retryWords,  int skippedWords,  int totalWords)?  $default,) {final _that = this;
switch (_that) {
case _ChildSkillVoiceDto() when $default != null:
return $default(_that.recordings,_that.goodWords,_that.retryWords,_that.skippedWords,_that.totalWords);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChildSkillVoiceDto implements ChildSkillVoiceDto {
  const _ChildSkillVoiceDto({this.recordings = 0, this.goodWords = 0, this.retryWords = 0, this.skippedWords = 0, this.totalWords = 0});
  factory _ChildSkillVoiceDto.fromJson(Map<String, dynamic> json) => _$ChildSkillVoiceDtoFromJson(json);

@override@JsonKey() final  int recordings;
@override@JsonKey() final  int goodWords;
@override@JsonKey() final  int retryWords;
@override@JsonKey() final  int skippedWords;
@override@JsonKey() final  int totalWords;

/// Create a copy of ChildSkillVoiceDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChildSkillVoiceDtoCopyWith<_ChildSkillVoiceDto> get copyWith => __$ChildSkillVoiceDtoCopyWithImpl<_ChildSkillVoiceDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChildSkillVoiceDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChildSkillVoiceDto&&(identical(other.recordings, recordings) || other.recordings == recordings)&&(identical(other.goodWords, goodWords) || other.goodWords == goodWords)&&(identical(other.retryWords, retryWords) || other.retryWords == retryWords)&&(identical(other.skippedWords, skippedWords) || other.skippedWords == skippedWords)&&(identical(other.totalWords, totalWords) || other.totalWords == totalWords));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,recordings,goodWords,retryWords,skippedWords,totalWords);
}

@override
String toString() {
    return 'ChildSkillVoiceDto(recordings: $recordings, goodWords: $goodWords, retryWords: $retryWords, skippedWords: $skippedWords, totalWords: $totalWords)';
}


}

/// @nodoc
abstract mixin class _$ChildSkillVoiceDtoCopyWith<$Res> implements $ChildSkillVoiceDtoCopyWith<$Res> {
  factory _$ChildSkillVoiceDtoCopyWith(_ChildSkillVoiceDto value, $Res Function(_ChildSkillVoiceDto) _then) = __$ChildSkillVoiceDtoCopyWithImpl;
@override @useResult
$Res call({
 int recordings, int goodWords, int retryWords, int skippedWords, int totalWords
});




}
/// @nodoc
class __$ChildSkillVoiceDtoCopyWithImpl<$Res>
    implements _$ChildSkillVoiceDtoCopyWith<$Res> {
  __$ChildSkillVoiceDtoCopyWithImpl(this._self, this._then);

  final _ChildSkillVoiceDto _self;
  final $Res Function(_ChildSkillVoiceDto) _then;

/// Create a copy of ChildSkillVoiceDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? recordings = null,Object? goodWords = null,Object? retryWords = null,Object? skippedWords = null,Object? totalWords = null,}) {
  return _then(_ChildSkillVoiceDto(
recordings: null == recordings ? _self.recordings : recordings // ignore: cast_nullable_to_non_nullable
as int,goodWords: null == goodWords ? _self.goodWords : goodWords // ignore: cast_nullable_to_non_nullable
as int,retryWords: null == retryWords ? _self.retryWords : retryWords // ignore: cast_nullable_to_non_nullable
as int,skippedWords: null == skippedWords ? _self.skippedWords : skippedWords // ignore: cast_nullable_to_non_nullable
as int,totalWords: null == totalWords ? _self.totalWords : totalWords // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ChildSkillResultDto {

 String get code; String get name; String get scoringMode; String get label; String get labelText; double? get score; int get validTurns; int get storyCount; int get participatedCount; ChildSkillVoiceDto? get voice; String? get note;
/// Create a copy of ChildSkillResultDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChildSkillResultDtoCopyWith<ChildSkillResultDto> get copyWith => _$ChildSkillResultDtoCopyWithImpl<ChildSkillResultDto>(this as ChildSkillResultDto, _$identity);

  /// Serializes this ChildSkillResultDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChildSkillResultDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChildSkillResultDto&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.scoringMode, _this.scoringMode) || other.scoringMode == _this.scoringMode)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.labelText, _this.labelText) || other.labelText == _this.labelText)&&(identical(other.score, _this.score) || other.score == _this.score)&&(identical(other.validTurns, _this.validTurns) || other.validTurns == _this.validTurns)&&(identical(other.storyCount, _this.storyCount) || other.storyCount == _this.storyCount)&&(identical(other.participatedCount, _this.participatedCount) || other.participatedCount == _this.participatedCount)&&(identical(other.voice, _this.voice) || other.voice == _this.voice)&&(identical(other.note, _this.note) || other.note == _this.note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChildSkillResultDto;
  return Object.hash(runtimeType,_this.code,_this.name,_this.scoringMode,_this.label,_this.labelText,_this.score,_this.validTurns,_this.storyCount,_this.participatedCount,_this.voice,_this.note);
}

@override
String toString() {
  final _this = this as ChildSkillResultDto;
  return 'ChildSkillResultDto(code: ${_this.code}, name: ${_this.name}, scoringMode: ${_this.scoringMode}, label: ${_this.label}, labelText: ${_this.labelText}, score: ${_this.score}, validTurns: ${_this.validTurns}, storyCount: ${_this.storyCount}, participatedCount: ${_this.participatedCount}, voice: ${_this.voice}, note: ${_this.note})';
}


}

/// @nodoc
abstract mixin class $ChildSkillResultDtoCopyWith<$Res>  {
  factory $ChildSkillResultDtoCopyWith(ChildSkillResultDto value, $Res Function(ChildSkillResultDto) _then) = _$ChildSkillResultDtoCopyWithImpl;
@useResult
$Res call({
 String code, String name, String scoringMode, String label, String labelText, double? score, int validTurns, int storyCount, int participatedCount, ChildSkillVoiceDto? voice, String? note
});


$ChildSkillVoiceDtoCopyWith<$Res>? get voice;

}
/// @nodoc
class _$ChildSkillResultDtoCopyWithImpl<$Res>
    implements $ChildSkillResultDtoCopyWith<$Res> {
  _$ChildSkillResultDtoCopyWithImpl(this._self, this._then);

  final ChildSkillResultDto _self;
  final $Res Function(ChildSkillResultDto) _then;

/// Create a copy of ChildSkillResultDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? name = null,Object? scoringMode = null,Object? label = null,Object? labelText = null,Object? score = freezed,Object? validTurns = null,Object? storyCount = null,Object? participatedCount = null,Object? voice = freezed,Object? note = freezed,}) {
  return _then(ChildSkillResultDto(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,scoringMode: null == scoringMode ? _self.scoringMode : scoringMode // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,labelText: null == labelText ? _self.labelText : labelText // ignore: cast_nullable_to_non_nullable
as String,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,validTurns: null == validTurns ? _self.validTurns : validTurns // ignore: cast_nullable_to_non_nullable
as int,storyCount: null == storyCount ? _self.storyCount : storyCount // ignore: cast_nullable_to_non_nullable
as int,participatedCount: null == participatedCount ? _self.participatedCount : participatedCount // ignore: cast_nullable_to_non_nullable
as int,voice: freezed == voice ? _self.voice : voice // ignore: cast_nullable_to_non_nullable
as ChildSkillVoiceDto?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ChildSkillResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChildSkillVoiceDtoCopyWith<$Res>? get voice {
    if (_self.voice == null) {
    return null;
  }

  return $ChildSkillVoiceDtoCopyWith<$Res>(_self.voice!, (value) {
    return _then(_self.copyWith(voice: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChildSkillResultDto].
extension ChildSkillResultDtoPatterns on ChildSkillResultDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChildSkillResultDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChildSkillResultDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChildSkillResultDto value)  $default,){
final _that = this;
switch (_that) {
case _ChildSkillResultDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChildSkillResultDto value)?  $default,){
final _that = this;
switch (_that) {
case _ChildSkillResultDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String name,  String scoringMode,  String label,  String labelText,  double? score,  int validTurns,  int storyCount,  int participatedCount,  ChildSkillVoiceDto? voice,  String? note)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChildSkillResultDto() when $default != null:
return $default(_that.code,_that.name,_that.scoringMode,_that.label,_that.labelText,_that.score,_that.validTurns,_that.storyCount,_that.participatedCount,_that.voice,_that.note);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String name,  String scoringMode,  String label,  String labelText,  double? score,  int validTurns,  int storyCount,  int participatedCount,  ChildSkillVoiceDto? voice,  String? note)  $default,) {final _that = this;
switch (_that) {
case _ChildSkillResultDto():
return $default(_that.code,_that.name,_that.scoringMode,_that.label,_that.labelText,_that.score,_that.validTurns,_that.storyCount,_that.participatedCount,_that.voice,_that.note);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String name,  String scoringMode,  String label,  String labelText,  double? score,  int validTurns,  int storyCount,  int participatedCount,  ChildSkillVoiceDto? voice,  String? note)?  $default,) {final _that = this;
switch (_that) {
case _ChildSkillResultDto() when $default != null:
return $default(_that.code,_that.name,_that.scoringMode,_that.label,_that.labelText,_that.score,_that.validTurns,_that.storyCount,_that.participatedCount,_that.voice,_that.note);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChildSkillResultDto implements ChildSkillResultDto {
  const _ChildSkillResultDto({this.code = '', this.name = '', this.scoringMode = '', this.label = '', this.labelText = '', this.score, this.validTurns = 0, this.storyCount = 0, this.participatedCount = 0, this.voice, this.note});
  factory _ChildSkillResultDto.fromJson(Map<String, dynamic> json) => _$ChildSkillResultDtoFromJson(json);

@override@JsonKey() final  String code;
@override@JsonKey() final  String name;
@override@JsonKey() final  String scoringMode;
@override@JsonKey() final  String label;
@override@JsonKey() final  String labelText;
@override final  double? score;
@override@JsonKey() final  int validTurns;
@override@JsonKey() final  int storyCount;
@override@JsonKey() final  int participatedCount;
@override final  ChildSkillVoiceDto? voice;
@override final  String? note;

/// Create a copy of ChildSkillResultDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChildSkillResultDtoCopyWith<_ChildSkillResultDto> get copyWith => __$ChildSkillResultDtoCopyWithImpl<_ChildSkillResultDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChildSkillResultDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChildSkillResultDto&&(identical(other.code, code) || other.code == code)&&(identical(other.name, name) || other.name == name)&&(identical(other.scoringMode, scoringMode) || other.scoringMode == scoringMode)&&(identical(other.label, label) || other.label == label)&&(identical(other.labelText, labelText) || other.labelText == labelText)&&(identical(other.score, score) || other.score == score)&&(identical(other.validTurns, validTurns) || other.validTurns == validTurns)&&(identical(other.storyCount, storyCount) || other.storyCount == storyCount)&&(identical(other.participatedCount, participatedCount) || other.participatedCount == participatedCount)&&(identical(other.voice, voice) || other.voice == voice)&&(identical(other.note, note) || other.note == note));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,name,scoringMode,label,labelText,score,validTurns,storyCount,participatedCount,voice,note);
}

@override
String toString() {
    return 'ChildSkillResultDto(code: $code, name: $name, scoringMode: $scoringMode, label: $label, labelText: $labelText, score: $score, validTurns: $validTurns, storyCount: $storyCount, participatedCount: $participatedCount, voice: $voice, note: $note)';
}


}

/// @nodoc
abstract mixin class _$ChildSkillResultDtoCopyWith<$Res> implements $ChildSkillResultDtoCopyWith<$Res> {
  factory _$ChildSkillResultDtoCopyWith(_ChildSkillResultDto value, $Res Function(_ChildSkillResultDto) _then) = __$ChildSkillResultDtoCopyWithImpl;
@override @useResult
$Res call({
 String code, String name, String scoringMode, String label, String labelText, double? score, int validTurns, int storyCount, int participatedCount, ChildSkillVoiceDto? voice, String? note
});


@override $ChildSkillVoiceDtoCopyWith<$Res>? get voice;

}
/// @nodoc
class __$ChildSkillResultDtoCopyWithImpl<$Res>
    implements _$ChildSkillResultDtoCopyWith<$Res> {
  __$ChildSkillResultDtoCopyWithImpl(this._self, this._then);

  final _ChildSkillResultDto _self;
  final $Res Function(_ChildSkillResultDto) _then;

/// Create a copy of ChildSkillResultDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? name = null,Object? scoringMode = null,Object? label = null,Object? labelText = null,Object? score = freezed,Object? validTurns = null,Object? storyCount = null,Object? participatedCount = null,Object? voice = freezed,Object? note = freezed,}) {
  return _then(_ChildSkillResultDto(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,scoringMode: null == scoringMode ? _self.scoringMode : scoringMode // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,labelText: null == labelText ? _self.labelText : labelText // ignore: cast_nullable_to_non_nullable
as String,score: freezed == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as double?,validTurns: null == validTurns ? _self.validTurns : validTurns // ignore: cast_nullable_to_non_nullable
as int,storyCount: null == storyCount ? _self.storyCount : storyCount // ignore: cast_nullable_to_non_nullable
as int,participatedCount: null == participatedCount ? _self.participatedCount : participatedCount // ignore: cast_nullable_to_non_nullable
as int,voice: freezed == voice ? _self.voice : voice // ignore: cast_nullable_to_non_nullable
as ChildSkillVoiceDto?,note: freezed == note ? _self.note : note // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ChildSkillResultDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChildSkillVoiceDtoCopyWith<$Res>? get voice {
    if (_self.voice == null) {
    return null;
  }

  return $ChildSkillVoiceDtoCopyWith<$Res>(_self.voice!, (value) {
    return _then(_self.copyWith(voice: value));
  });
}
}


/// @nodoc
mixin _$ChildSkillProfileDto {

 List<ChildSkillResultDto> get skills; String? get message;
/// Create a copy of ChildSkillProfileDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChildSkillProfileDtoCopyWith<ChildSkillProfileDto> get copyWith => _$ChildSkillProfileDtoCopyWithImpl<ChildSkillProfileDto>(this as ChildSkillProfileDto, _$identity);

  /// Serializes this ChildSkillProfileDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChildSkillProfileDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChildSkillProfileDto&&const DeepCollectionEquality().equals(other.skills, _this.skills)&&(identical(other.message, _this.message) || other.message == _this.message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChildSkillProfileDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.skills),_this.message);
}

@override
String toString() {
  final _this = this as ChildSkillProfileDto;
  return 'ChildSkillProfileDto(skills: ${_this.skills}, message: ${_this.message})';
}


}

/// @nodoc
abstract mixin class $ChildSkillProfileDtoCopyWith<$Res>  {
  factory $ChildSkillProfileDtoCopyWith(ChildSkillProfileDto value, $Res Function(ChildSkillProfileDto) _then) = _$ChildSkillProfileDtoCopyWithImpl;
@useResult
$Res call({
 List<ChildSkillResultDto> skills, String? message
});




}
/// @nodoc
class _$ChildSkillProfileDtoCopyWithImpl<$Res>
    implements $ChildSkillProfileDtoCopyWith<$Res> {
  _$ChildSkillProfileDtoCopyWithImpl(this._self, this._then);

  final ChildSkillProfileDto _self;
  final $Res Function(ChildSkillProfileDto) _then;

/// Create a copy of ChildSkillProfileDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? skills = null,Object? message = freezed,}) {
  return _then(ChildSkillProfileDto(
skills: null == skills ? _self.skills : skills // ignore: cast_nullable_to_non_nullable
as List<ChildSkillResultDto>,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChildSkillProfileDto].
extension ChildSkillProfileDtoPatterns on ChildSkillProfileDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChildSkillProfileDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChildSkillProfileDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChildSkillProfileDto value)  $default,){
final _that = this;
switch (_that) {
case _ChildSkillProfileDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChildSkillProfileDto value)?  $default,){
final _that = this;
switch (_that) {
case _ChildSkillProfileDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ChildSkillResultDto> skills,  String? message)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChildSkillProfileDto() when $default != null:
return $default(_that.skills,_that.message);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ChildSkillResultDto> skills,  String? message)  $default,) {final _that = this;
switch (_that) {
case _ChildSkillProfileDto():
return $default(_that.skills,_that.message);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ChildSkillResultDto> skills,  String? message)?  $default,) {final _that = this;
switch (_that) {
case _ChildSkillProfileDto() when $default != null:
return $default(_that.skills,_that.message);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChildSkillProfileDto implements ChildSkillProfileDto {
  const _ChildSkillProfileDto({ List<ChildSkillResultDto> skills = const <ChildSkillResultDto>[], this.message}): _skills = skills;
  factory _ChildSkillProfileDto.fromJson(Map<String, dynamic> json) => _$ChildSkillProfileDtoFromJson(json);

 final  List<ChildSkillResultDto> _skills;
@override@JsonKey() List<ChildSkillResultDto> get skills {
  if (_skills is EqualUnmodifiableListView) return _skills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_skills);
}

@override final  String? message;

/// Create a copy of ChildSkillProfileDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChildSkillProfileDtoCopyWith<_ChildSkillProfileDto> get copyWith => __$ChildSkillProfileDtoCopyWithImpl<_ChildSkillProfileDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChildSkillProfileDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChildSkillProfileDto&&const DeepCollectionEquality().equals(other.skills, _skills)&&(identical(other.message, message) || other.message == message));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_skills),message);
}

@override
String toString() {
    return 'ChildSkillProfileDto(skills: $skills, message: $message)';
}


}

/// @nodoc
abstract mixin class _$ChildSkillProfileDtoCopyWith<$Res> implements $ChildSkillProfileDtoCopyWith<$Res> {
  factory _$ChildSkillProfileDtoCopyWith(_ChildSkillProfileDto value, $Res Function(_ChildSkillProfileDto) _then) = __$ChildSkillProfileDtoCopyWithImpl;
@override @useResult
$Res call({
 List<ChildSkillResultDto> skills, String? message
});




}
/// @nodoc
class __$ChildSkillProfileDtoCopyWithImpl<$Res>
    implements _$ChildSkillProfileDtoCopyWith<$Res> {
  __$ChildSkillProfileDtoCopyWithImpl(this._self, this._then);

  final _ChildSkillProfileDto _self;
  final $Res Function(_ChildSkillProfileDto) _then;

/// Create a copy of ChildSkillProfileDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? skills = null,Object? message = freezed,}) {
  return _then(_ChildSkillProfileDto(
skills: null == skills ? _self._skills : skills // ignore: cast_nullable_to_non_nullable
as List<ChildSkillResultDto>,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ChildRoadmapEnrollmentDto {

 int get id; String get roadmapName; String? get outcomeGoal; String get status; int get totalCount; int get completedCount;
/// Create a copy of ChildRoadmapEnrollmentDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChildRoadmapEnrollmentDtoCopyWith<ChildRoadmapEnrollmentDto> get copyWith => _$ChildRoadmapEnrollmentDtoCopyWithImpl<ChildRoadmapEnrollmentDto>(this as ChildRoadmapEnrollmentDto, _$identity);

  /// Serializes this ChildRoadmapEnrollmentDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChildRoadmapEnrollmentDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChildRoadmapEnrollmentDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.roadmapName, _this.roadmapName) || other.roadmapName == _this.roadmapName)&&(identical(other.outcomeGoal, _this.outcomeGoal) || other.outcomeGoal == _this.outcomeGoal)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.totalCount, _this.totalCount) || other.totalCount == _this.totalCount)&&(identical(other.completedCount, _this.completedCount) || other.completedCount == _this.completedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChildRoadmapEnrollmentDto;
  return Object.hash(runtimeType,_this.id,_this.roadmapName,_this.outcomeGoal,_this.status,_this.totalCount,_this.completedCount);
}

@override
String toString() {
  final _this = this as ChildRoadmapEnrollmentDto;
  return 'ChildRoadmapEnrollmentDto(id: ${_this.id}, roadmapName: ${_this.roadmapName}, outcomeGoal: ${_this.outcomeGoal}, status: ${_this.status}, totalCount: ${_this.totalCount}, completedCount: ${_this.completedCount})';
}


}

/// @nodoc
abstract mixin class $ChildRoadmapEnrollmentDtoCopyWith<$Res>  {
  factory $ChildRoadmapEnrollmentDtoCopyWith(ChildRoadmapEnrollmentDto value, $Res Function(ChildRoadmapEnrollmentDto) _then) = _$ChildRoadmapEnrollmentDtoCopyWithImpl;
@useResult
$Res call({
 int id, String roadmapName, String? outcomeGoal, String status, int totalCount, int completedCount
});




}
/// @nodoc
class _$ChildRoadmapEnrollmentDtoCopyWithImpl<$Res>
    implements $ChildRoadmapEnrollmentDtoCopyWith<$Res> {
  _$ChildRoadmapEnrollmentDtoCopyWithImpl(this._self, this._then);

  final ChildRoadmapEnrollmentDto _self;
  final $Res Function(ChildRoadmapEnrollmentDto) _then;

/// Create a copy of ChildRoadmapEnrollmentDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? roadmapName = null,Object? outcomeGoal = freezed,Object? status = null,Object? totalCount = null,Object? completedCount = null,}) {
  return _then(ChildRoadmapEnrollmentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,roadmapName: null == roadmapName ? _self.roadmapName : roadmapName // ignore: cast_nullable_to_non_nullable
as String,outcomeGoal: freezed == outcomeGoal ? _self.outcomeGoal : outcomeGoal // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,completedCount: null == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ChildRoadmapEnrollmentDto].
extension ChildRoadmapEnrollmentDtoPatterns on ChildRoadmapEnrollmentDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChildRoadmapEnrollmentDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChildRoadmapEnrollmentDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChildRoadmapEnrollmentDto value)  $default,){
final _that = this;
switch (_that) {
case _ChildRoadmapEnrollmentDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChildRoadmapEnrollmentDto value)?  $default,){
final _that = this;
switch (_that) {
case _ChildRoadmapEnrollmentDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String roadmapName,  String? outcomeGoal,  String status,  int totalCount,  int completedCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChildRoadmapEnrollmentDto() when $default != null:
return $default(_that.id,_that.roadmapName,_that.outcomeGoal,_that.status,_that.totalCount,_that.completedCount);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String roadmapName,  String? outcomeGoal,  String status,  int totalCount,  int completedCount)  $default,) {final _that = this;
switch (_that) {
case _ChildRoadmapEnrollmentDto():
return $default(_that.id,_that.roadmapName,_that.outcomeGoal,_that.status,_that.totalCount,_that.completedCount);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String roadmapName,  String? outcomeGoal,  String status,  int totalCount,  int completedCount)?  $default,) {final _that = this;
switch (_that) {
case _ChildRoadmapEnrollmentDto() when $default != null:
return $default(_that.id,_that.roadmapName,_that.outcomeGoal,_that.status,_that.totalCount,_that.completedCount);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChildRoadmapEnrollmentDto implements ChildRoadmapEnrollmentDto {
  const _ChildRoadmapEnrollmentDto({this.id = 0, this.roadmapName = '', this.outcomeGoal, this.status = '', this.totalCount = 0, this.completedCount = 0});
  factory _ChildRoadmapEnrollmentDto.fromJson(Map<String, dynamic> json) => _$ChildRoadmapEnrollmentDtoFromJson(json);

@override@JsonKey() final  int id;
@override@JsonKey() final  String roadmapName;
@override final  String? outcomeGoal;
@override@JsonKey() final  String status;
@override@JsonKey() final  int totalCount;
@override@JsonKey() final  int completedCount;

/// Create a copy of ChildRoadmapEnrollmentDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChildRoadmapEnrollmentDtoCopyWith<_ChildRoadmapEnrollmentDto> get copyWith => __$ChildRoadmapEnrollmentDtoCopyWithImpl<_ChildRoadmapEnrollmentDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChildRoadmapEnrollmentDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChildRoadmapEnrollmentDto&&(identical(other.id, id) || other.id == id)&&(identical(other.roadmapName, roadmapName) || other.roadmapName == roadmapName)&&(identical(other.outcomeGoal, outcomeGoal) || other.outcomeGoal == outcomeGoal)&&(identical(other.status, status) || other.status == status)&&(identical(other.totalCount, totalCount) || other.totalCount == totalCount)&&(identical(other.completedCount, completedCount) || other.completedCount == completedCount));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,roadmapName,outcomeGoal,status,totalCount,completedCount);
}

@override
String toString() {
    return 'ChildRoadmapEnrollmentDto(id: $id, roadmapName: $roadmapName, outcomeGoal: $outcomeGoal, status: $status, totalCount: $totalCount, completedCount: $completedCount)';
}


}

/// @nodoc
abstract mixin class _$ChildRoadmapEnrollmentDtoCopyWith<$Res> implements $ChildRoadmapEnrollmentDtoCopyWith<$Res> {
  factory _$ChildRoadmapEnrollmentDtoCopyWith(_ChildRoadmapEnrollmentDto value, $Res Function(_ChildRoadmapEnrollmentDto) _then) = __$ChildRoadmapEnrollmentDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String roadmapName, String? outcomeGoal, String status, int totalCount, int completedCount
});




}
/// @nodoc
class __$ChildRoadmapEnrollmentDtoCopyWithImpl<$Res>
    implements _$ChildRoadmapEnrollmentDtoCopyWith<$Res> {
  __$ChildRoadmapEnrollmentDtoCopyWithImpl(this._self, this._then);

  final _ChildRoadmapEnrollmentDto _self;
  final $Res Function(_ChildRoadmapEnrollmentDto) _then;

/// Create a copy of ChildRoadmapEnrollmentDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? roadmapName = null,Object? outcomeGoal = freezed,Object? status = null,Object? totalCount = null,Object? completedCount = null,}) {
  return _then(_ChildRoadmapEnrollmentDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,roadmapName: null == roadmapName ? _self.roadmapName : roadmapName // ignore: cast_nullable_to_non_nullable
as String,outcomeGoal: freezed == outcomeGoal ? _self.outcomeGoal : outcomeGoal // ignore: cast_nullable_to_non_nullable
as String?,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,totalCount: null == totalCount ? _self.totalCount : totalCount // ignore: cast_nullable_to_non_nullable
as int,completedCount: null == completedCount ? _self.completedCount : completedCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$RoadmapRecommendationDto {

 int get roadmapId; String get name; int get storyCount; int get totalDays; bool get completedBefore; String? get reason;
/// Create a copy of RoadmapRecommendationDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RoadmapRecommendationDtoCopyWith<RoadmapRecommendationDto> get copyWith => _$RoadmapRecommendationDtoCopyWithImpl<RoadmapRecommendationDto>(this as RoadmapRecommendationDto, _$identity);

  /// Serializes this RoadmapRecommendationDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as RoadmapRecommendationDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RoadmapRecommendationDto&&(identical(other.roadmapId, _this.roadmapId) || other.roadmapId == _this.roadmapId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.storyCount, _this.storyCount) || other.storyCount == _this.storyCount)&&(identical(other.totalDays, _this.totalDays) || other.totalDays == _this.totalDays)&&(identical(other.completedBefore, _this.completedBefore) || other.completedBefore == _this.completedBefore)&&(identical(other.reason, _this.reason) || other.reason == _this.reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as RoadmapRecommendationDto;
  return Object.hash(runtimeType,_this.roadmapId,_this.name,_this.storyCount,_this.totalDays,_this.completedBefore,_this.reason);
}

@override
String toString() {
  final _this = this as RoadmapRecommendationDto;
  return 'RoadmapRecommendationDto(roadmapId: ${_this.roadmapId}, name: ${_this.name}, storyCount: ${_this.storyCount}, totalDays: ${_this.totalDays}, completedBefore: ${_this.completedBefore}, reason: ${_this.reason})';
}


}

/// @nodoc
abstract mixin class $RoadmapRecommendationDtoCopyWith<$Res>  {
  factory $RoadmapRecommendationDtoCopyWith(RoadmapRecommendationDto value, $Res Function(RoadmapRecommendationDto) _then) = _$RoadmapRecommendationDtoCopyWithImpl;
@useResult
$Res call({
 int roadmapId, String name, int storyCount, int totalDays, bool completedBefore, String? reason
});




}
/// @nodoc
class _$RoadmapRecommendationDtoCopyWithImpl<$Res>
    implements $RoadmapRecommendationDtoCopyWith<$Res> {
  _$RoadmapRecommendationDtoCopyWithImpl(this._self, this._then);

  final RoadmapRecommendationDto _self;
  final $Res Function(RoadmapRecommendationDto) _then;

/// Create a copy of RoadmapRecommendationDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? roadmapId = null,Object? name = null,Object? storyCount = null,Object? totalDays = null,Object? completedBefore = null,Object? reason = freezed,}) {
  return _then(RoadmapRecommendationDto(
roadmapId: null == roadmapId ? _self.roadmapId : roadmapId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,storyCount: null == storyCount ? _self.storyCount : storyCount // ignore: cast_nullable_to_non_nullable
as int,totalDays: null == totalDays ? _self.totalDays : totalDays // ignore: cast_nullable_to_non_nullable
as int,completedBefore: null == completedBefore ? _self.completedBefore : completedBefore // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [RoadmapRecommendationDto].
extension RoadmapRecommendationDtoPatterns on RoadmapRecommendationDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RoadmapRecommendationDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RoadmapRecommendationDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RoadmapRecommendationDto value)  $default,){
final _that = this;
switch (_that) {
case _RoadmapRecommendationDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RoadmapRecommendationDto value)?  $default,){
final _that = this;
switch (_that) {
case _RoadmapRecommendationDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int roadmapId,  String name,  int storyCount,  int totalDays,  bool completedBefore,  String? reason)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RoadmapRecommendationDto() when $default != null:
return $default(_that.roadmapId,_that.name,_that.storyCount,_that.totalDays,_that.completedBefore,_that.reason);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int roadmapId,  String name,  int storyCount,  int totalDays,  bool completedBefore,  String? reason)  $default,) {final _that = this;
switch (_that) {
case _RoadmapRecommendationDto():
return $default(_that.roadmapId,_that.name,_that.storyCount,_that.totalDays,_that.completedBefore,_that.reason);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int roadmapId,  String name,  int storyCount,  int totalDays,  bool completedBefore,  String? reason)?  $default,) {final _that = this;
switch (_that) {
case _RoadmapRecommendationDto() when $default != null:
return $default(_that.roadmapId,_that.name,_that.storyCount,_that.totalDays,_that.completedBefore,_that.reason);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _RoadmapRecommendationDto implements RoadmapRecommendationDto {
  const _RoadmapRecommendationDto({this.roadmapId = 0, this.name = '', this.storyCount = 0, this.totalDays = 0, this.completedBefore = false, this.reason});
  factory _RoadmapRecommendationDto.fromJson(Map<String, dynamic> json) => _$RoadmapRecommendationDtoFromJson(json);

@override@JsonKey() final  int roadmapId;
@override@JsonKey() final  String name;
@override@JsonKey() final  int storyCount;
@override@JsonKey() final  int totalDays;
@override@JsonKey() final  bool completedBefore;
@override final  String? reason;

/// Create a copy of RoadmapRecommendationDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RoadmapRecommendationDtoCopyWith<_RoadmapRecommendationDto> get copyWith => __$RoadmapRecommendationDtoCopyWithImpl<_RoadmapRecommendationDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RoadmapRecommendationDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RoadmapRecommendationDto&&(identical(other.roadmapId, roadmapId) || other.roadmapId == roadmapId)&&(identical(other.name, name) || other.name == name)&&(identical(other.storyCount, storyCount) || other.storyCount == storyCount)&&(identical(other.totalDays, totalDays) || other.totalDays == totalDays)&&(identical(other.completedBefore, completedBefore) || other.completedBefore == completedBefore)&&(identical(other.reason, reason) || other.reason == reason));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,roadmapId,name,storyCount,totalDays,completedBefore,reason);
}

@override
String toString() {
    return 'RoadmapRecommendationDto(roadmapId: $roadmapId, name: $name, storyCount: $storyCount, totalDays: $totalDays, completedBefore: $completedBefore, reason: $reason)';
}


}

/// @nodoc
abstract mixin class _$RoadmapRecommendationDtoCopyWith<$Res> implements $RoadmapRecommendationDtoCopyWith<$Res> {
  factory _$RoadmapRecommendationDtoCopyWith(_RoadmapRecommendationDto value, $Res Function(_RoadmapRecommendationDto) _then) = __$RoadmapRecommendationDtoCopyWithImpl;
@override @useResult
$Res call({
 int roadmapId, String name, int storyCount, int totalDays, bool completedBefore, String? reason
});




}
/// @nodoc
class __$RoadmapRecommendationDtoCopyWithImpl<$Res>
    implements _$RoadmapRecommendationDtoCopyWith<$Res> {
  __$RoadmapRecommendationDtoCopyWithImpl(this._self, this._then);

  final _RoadmapRecommendationDto _self;
  final $Res Function(_RoadmapRecommendationDto) _then;

/// Create a copy of RoadmapRecommendationDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? roadmapId = null,Object? name = null,Object? storyCount = null,Object? totalDays = null,Object? completedBefore = null,Object? reason = freezed,}) {
  return _then(_RoadmapRecommendationDto(
roadmapId: null == roadmapId ? _self.roadmapId : roadmapId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,storyCount: null == storyCount ? _self.storyCount : storyCount // ignore: cast_nullable_to_non_nullable
as int,totalDays: null == totalDays ? _self.totalDays : totalDays // ignore: cast_nullable_to_non_nullable
as int,completedBefore: null == completedBefore ? _self.completedBefore : completedBefore // ignore: cast_nullable_to_non_nullable
as bool,reason: freezed == reason ? _self.reason : reason // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ChildRoadmapRecommendationsDto {

 String get mode; String? get message; List<ChildSkillResultDto> get weakSkills; List<RoadmapRecommendationDto> get roadmaps;
/// Create a copy of ChildRoadmapRecommendationsDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChildRoadmapRecommendationsDtoCopyWith<ChildRoadmapRecommendationsDto> get copyWith => _$ChildRoadmapRecommendationsDtoCopyWithImpl<ChildRoadmapRecommendationsDto>(this as ChildRoadmapRecommendationsDto, _$identity);

  /// Serializes this ChildRoadmapRecommendationsDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChildRoadmapRecommendationsDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChildRoadmapRecommendationsDto&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.message, _this.message) || other.message == _this.message)&&const DeepCollectionEquality().equals(other.weakSkills, _this.weakSkills)&&const DeepCollectionEquality().equals(other.roadmaps, _this.roadmaps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChildRoadmapRecommendationsDto;
  return Object.hash(runtimeType,_this.mode,_this.message,const DeepCollectionEquality().hash(_this.weakSkills),const DeepCollectionEquality().hash(_this.roadmaps));
}

@override
String toString() {
  final _this = this as ChildRoadmapRecommendationsDto;
  return 'ChildRoadmapRecommendationsDto(mode: ${_this.mode}, message: ${_this.message}, weakSkills: ${_this.weakSkills}, roadmaps: ${_this.roadmaps})';
}


}

/// @nodoc
abstract mixin class $ChildRoadmapRecommendationsDtoCopyWith<$Res>  {
  factory $ChildRoadmapRecommendationsDtoCopyWith(ChildRoadmapRecommendationsDto value, $Res Function(ChildRoadmapRecommendationsDto) _then) = _$ChildRoadmapRecommendationsDtoCopyWithImpl;
@useResult
$Res call({
 String mode, String? message, List<ChildSkillResultDto> weakSkills, List<RoadmapRecommendationDto> roadmaps
});




}
/// @nodoc
class _$ChildRoadmapRecommendationsDtoCopyWithImpl<$Res>
    implements $ChildRoadmapRecommendationsDtoCopyWith<$Res> {
  _$ChildRoadmapRecommendationsDtoCopyWithImpl(this._self, this._then);

  final ChildRoadmapRecommendationsDto _self;
  final $Res Function(ChildRoadmapRecommendationsDto) _then;

/// Create a copy of ChildRoadmapRecommendationsDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? message = freezed,Object? weakSkills = null,Object? roadmaps = null,}) {
  return _then(ChildRoadmapRecommendationsDto(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,weakSkills: null == weakSkills ? _self.weakSkills : weakSkills // ignore: cast_nullable_to_non_nullable
as List<ChildSkillResultDto>,roadmaps: null == roadmaps ? _self.roadmaps : roadmaps // ignore: cast_nullable_to_non_nullable
as List<RoadmapRecommendationDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ChildRoadmapRecommendationsDto].
extension ChildRoadmapRecommendationsDtoPatterns on ChildRoadmapRecommendationsDto {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChildRoadmapRecommendationsDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChildRoadmapRecommendationsDto() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChildRoadmapRecommendationsDto value)  $default,){
final _that = this;
switch (_that) {
case _ChildRoadmapRecommendationsDto():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChildRoadmapRecommendationsDto value)?  $default,){
final _that = this;
switch (_that) {
case _ChildRoadmapRecommendationsDto() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String mode,  String? message,  List<ChildSkillResultDto> weakSkills,  List<RoadmapRecommendationDto> roadmaps)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChildRoadmapRecommendationsDto() when $default != null:
return $default(_that.mode,_that.message,_that.weakSkills,_that.roadmaps);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String mode,  String? message,  List<ChildSkillResultDto> weakSkills,  List<RoadmapRecommendationDto> roadmaps)  $default,) {final _that = this;
switch (_that) {
case _ChildRoadmapRecommendationsDto():
return $default(_that.mode,_that.message,_that.weakSkills,_that.roadmaps);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String mode,  String? message,  List<ChildSkillResultDto> weakSkills,  List<RoadmapRecommendationDto> roadmaps)?  $default,) {final _that = this;
switch (_that) {
case _ChildRoadmapRecommendationsDto() when $default != null:
return $default(_that.mode,_that.message,_that.weakSkills,_that.roadmaps);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChildRoadmapRecommendationsDto implements ChildRoadmapRecommendationsDto {
  const _ChildRoadmapRecommendationsDto({this.mode = '', this.message,  List<ChildSkillResultDto> weakSkills = const <ChildSkillResultDto>[],  List<RoadmapRecommendationDto> roadmaps = const <RoadmapRecommendationDto>[]}): _weakSkills = weakSkills,_roadmaps = roadmaps;
  factory _ChildRoadmapRecommendationsDto.fromJson(Map<String, dynamic> json) => _$ChildRoadmapRecommendationsDtoFromJson(json);

@override@JsonKey() final  String mode;
@override final  String? message;
 final  List<ChildSkillResultDto> _weakSkills;
@override@JsonKey() List<ChildSkillResultDto> get weakSkills {
  if (_weakSkills is EqualUnmodifiableListView) return _weakSkills;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weakSkills);
}

 final  List<RoadmapRecommendationDto> _roadmaps;
@override@JsonKey() List<RoadmapRecommendationDto> get roadmaps {
  if (_roadmaps is EqualUnmodifiableListView) return _roadmaps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_roadmaps);
}


/// Create a copy of ChildRoadmapRecommendationsDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChildRoadmapRecommendationsDtoCopyWith<_ChildRoadmapRecommendationsDto> get copyWith => __$ChildRoadmapRecommendationsDtoCopyWithImpl<_ChildRoadmapRecommendationsDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChildRoadmapRecommendationsDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChildRoadmapRecommendationsDto&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.message, message) || other.message == message)&&const DeepCollectionEquality().equals(other.weakSkills, _weakSkills)&&const DeepCollectionEquality().equals(other.roadmaps, _roadmaps));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,mode,message,const DeepCollectionEquality().hash(_weakSkills),const DeepCollectionEquality().hash(_roadmaps));
}

@override
String toString() {
    return 'ChildRoadmapRecommendationsDto(mode: $mode, message: $message, weakSkills: $weakSkills, roadmaps: $roadmaps)';
}


}

/// @nodoc
abstract mixin class _$ChildRoadmapRecommendationsDtoCopyWith<$Res> implements $ChildRoadmapRecommendationsDtoCopyWith<$Res> {
  factory _$ChildRoadmapRecommendationsDtoCopyWith(_ChildRoadmapRecommendationsDto value, $Res Function(_ChildRoadmapRecommendationsDto) _then) = __$ChildRoadmapRecommendationsDtoCopyWithImpl;
@override @useResult
$Res call({
 String mode, String? message, List<ChildSkillResultDto> weakSkills, List<RoadmapRecommendationDto> roadmaps
});




}
/// @nodoc
class __$ChildRoadmapRecommendationsDtoCopyWithImpl<$Res>
    implements _$ChildRoadmapRecommendationsDtoCopyWith<$Res> {
  __$ChildRoadmapRecommendationsDtoCopyWithImpl(this._self, this._then);

  final _ChildRoadmapRecommendationsDto _self;
  final $Res Function(_ChildRoadmapRecommendationsDto) _then;

/// Create a copy of ChildRoadmapRecommendationsDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? message = freezed,Object? weakSkills = null,Object? roadmaps = null,}) {
  return _then(_ChildRoadmapRecommendationsDto(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as String,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,weakSkills: null == weakSkills ? _self._weakSkills : weakSkills // ignore: cast_nullable_to_non_nullable
as List<ChildSkillResultDto>,roadmaps: null == roadmaps ? _self._roadmaps : roadmaps // ignore: cast_nullable_to_non_nullable
as List<RoadmapRecommendationDto>,
  ));
}


}

// dart format on
