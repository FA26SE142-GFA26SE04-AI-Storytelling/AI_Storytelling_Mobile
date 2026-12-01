// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'community_learning_preview_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CommunityLearningPreviewDto {

 int get storyId; int? get versionId; ListeningPreviewDto? get listening; QuizPreviewDto? get quiz;
/// Create a copy of CommunityLearningPreviewDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CommunityLearningPreviewDtoCopyWith<CommunityLearningPreviewDto> get copyWith => _$CommunityLearningPreviewDtoCopyWithImpl<CommunityLearningPreviewDto>(this as CommunityLearningPreviewDto, _$identity);

  /// Serializes this CommunityLearningPreviewDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CommunityLearningPreviewDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CommunityLearningPreviewDto&&(identical(other.storyId, _this.storyId) || other.storyId == _this.storyId)&&(identical(other.versionId, _this.versionId) || other.versionId == _this.versionId)&&(identical(other.listening, _this.listening) || other.listening == _this.listening)&&(identical(other.quiz, _this.quiz) || other.quiz == _this.quiz));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CommunityLearningPreviewDto;
  return Object.hash(runtimeType,_this.storyId,_this.versionId,_this.listening,_this.quiz);
}

@override
String toString() {
  final _this = this as CommunityLearningPreviewDto;
  return 'CommunityLearningPreviewDto(storyId: ${_this.storyId}, versionId: ${_this.versionId}, listening: ${_this.listening}, quiz: ${_this.quiz})';
}


}

/// @nodoc
abstract mixin class $CommunityLearningPreviewDtoCopyWith<$Res>  {
  factory $CommunityLearningPreviewDtoCopyWith(CommunityLearningPreviewDto value, $Res Function(CommunityLearningPreviewDto) _then) = _$CommunityLearningPreviewDtoCopyWithImpl;
@useResult
$Res call({
 int storyId, int? versionId, ListeningPreviewDto? listening, QuizPreviewDto? quiz
});


$ListeningPreviewDtoCopyWith<$Res>? get listening;$QuizPreviewDtoCopyWith<$Res>? get quiz;

}
/// @nodoc
class _$CommunityLearningPreviewDtoCopyWithImpl<$Res>
    implements $CommunityLearningPreviewDtoCopyWith<$Res> {
  _$CommunityLearningPreviewDtoCopyWithImpl(this._self, this._then);

  final CommunityLearningPreviewDto _self;
  final $Res Function(CommunityLearningPreviewDto) _then;

/// Create a copy of CommunityLearningPreviewDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? storyId = null,Object? versionId = freezed,Object? listening = freezed,Object? quiz = freezed,}) {
  return _then(CommunityLearningPreviewDto(
storyId: null == storyId ? _self.storyId : storyId // ignore: cast_nullable_to_non_nullable
as int,versionId: freezed == versionId ? _self.versionId : versionId // ignore: cast_nullable_to_non_nullable
as int?,listening: freezed == listening ? _self.listening : listening // ignore: cast_nullable_to_non_nullable
as ListeningPreviewDto?,quiz: freezed == quiz ? _self.quiz : quiz // ignore: cast_nullable_to_non_nullable
as QuizPreviewDto?,
  ));
}
/// Create a copy of CommunityLearningPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListeningPreviewDtoCopyWith<$Res>? get listening {
    if (_self.listening == null) {
    return null;
  }

  return $ListeningPreviewDtoCopyWith<$Res>(_self.listening!, (value) {
    return _then(_self.copyWith(listening: value));
  });
}/// Create a copy of CommunityLearningPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuizPreviewDtoCopyWith<$Res>? get quiz {
    if (_self.quiz == null) {
    return null;
  }

  return $QuizPreviewDtoCopyWith<$Res>(_self.quiz!, (value) {
    return _then(_self.copyWith(quiz: value));
  });
}
}


/// Adds pattern-matching-related methods to [CommunityLearningPreviewDto].
extension CommunityLearningPreviewDtoPatterns on CommunityLearningPreviewDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CommunityLearningPreviewDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CommunityLearningPreviewDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CommunityLearningPreviewDto value)  $default,){
final _that = this;
switch (_that) {
case _CommunityLearningPreviewDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CommunityLearningPreviewDto value)?  $default,){
final _that = this;
switch (_that) {
case _CommunityLearningPreviewDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int storyId,  int? versionId,  ListeningPreviewDto? listening,  QuizPreviewDto? quiz)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CommunityLearningPreviewDto() when $default != null:
return $default(_that.storyId,_that.versionId,_that.listening,_that.quiz);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int storyId,  int? versionId,  ListeningPreviewDto? listening,  QuizPreviewDto? quiz)  $default,) {final _that = this;
switch (_that) {
case _CommunityLearningPreviewDto():
return $default(_that.storyId,_that.versionId,_that.listening,_that.quiz);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int storyId,  int? versionId,  ListeningPreviewDto? listening,  QuizPreviewDto? quiz)?  $default,) {final _that = this;
switch (_that) {
case _CommunityLearningPreviewDto() when $default != null:
return $default(_that.storyId,_that.versionId,_that.listening,_that.quiz);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CommunityLearningPreviewDto implements CommunityLearningPreviewDto {
  const _CommunityLearningPreviewDto({required this.storyId, this.versionId, this.listening, this.quiz});
  factory _CommunityLearningPreviewDto.fromJson(Map<String, dynamic> json) => _$CommunityLearningPreviewDtoFromJson(json);

@override final  int storyId;
@override final  int? versionId;
@override final  ListeningPreviewDto? listening;
@override final  QuizPreviewDto? quiz;

/// Create a copy of CommunityLearningPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CommunityLearningPreviewDtoCopyWith<_CommunityLearningPreviewDto> get copyWith => __$CommunityLearningPreviewDtoCopyWithImpl<_CommunityLearningPreviewDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CommunityLearningPreviewDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CommunityLearningPreviewDto&&(identical(other.storyId, storyId) || other.storyId == storyId)&&(identical(other.versionId, versionId) || other.versionId == versionId)&&(identical(other.listening, listening) || other.listening == listening)&&(identical(other.quiz, quiz) || other.quiz == quiz));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,storyId,versionId,listening,quiz);
}

@override
String toString() {
    return 'CommunityLearningPreviewDto(storyId: $storyId, versionId: $versionId, listening: $listening, quiz: $quiz)';
}


}

/// @nodoc
abstract mixin class _$CommunityLearningPreviewDtoCopyWith<$Res> implements $CommunityLearningPreviewDtoCopyWith<$Res> {
  factory _$CommunityLearningPreviewDtoCopyWith(_CommunityLearningPreviewDto value, $Res Function(_CommunityLearningPreviewDto) _then) = __$CommunityLearningPreviewDtoCopyWithImpl;
@override @useResult
$Res call({
 int storyId, int? versionId, ListeningPreviewDto? listening, QuizPreviewDto? quiz
});


@override $ListeningPreviewDtoCopyWith<$Res>? get listening;@override $QuizPreviewDtoCopyWith<$Res>? get quiz;

}
/// @nodoc
class __$CommunityLearningPreviewDtoCopyWithImpl<$Res>
    implements _$CommunityLearningPreviewDtoCopyWith<$Res> {
  __$CommunityLearningPreviewDtoCopyWithImpl(this._self, this._then);

  final _CommunityLearningPreviewDto _self;
  final $Res Function(_CommunityLearningPreviewDto) _then;

/// Create a copy of CommunityLearningPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? storyId = null,Object? versionId = freezed,Object? listening = freezed,Object? quiz = freezed,}) {
  return _then(_CommunityLearningPreviewDto(
storyId: null == storyId ? _self.storyId : storyId // ignore: cast_nullable_to_non_nullable
as int,versionId: freezed == versionId ? _self.versionId : versionId // ignore: cast_nullable_to_non_nullable
as int?,listening: freezed == listening ? _self.listening : listening // ignore: cast_nullable_to_non_nullable
as ListeningPreviewDto?,quiz: freezed == quiz ? _self.quiz : quiz // ignore: cast_nullable_to_non_nullable
as QuizPreviewDto?,
  ));
}

/// Create a copy of CommunityLearningPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListeningPreviewDtoCopyWith<$Res>? get listening {
    if (_self.listening == null) {
    return null;
  }

  return $ListeningPreviewDtoCopyWith<$Res>(_self.listening!, (value) {
    return _then(_self.copyWith(listening: value));
  });
}/// Create a copy of CommunityLearningPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$QuizPreviewDtoCopyWith<$Res>? get quiz {
    if (_self.quiz == null) {
    return null;
  }

  return $QuizPreviewDtoCopyWith<$Res>(_self.quiz!, (value) {
    return _then(_self.copyWith(quiz: value));
  });
}
}


/// @nodoc
mixin _$ListeningPreviewDto {

 List<ListeningPreviewItemDto> get items; List<ListeningAgeSetDto> get ageSets;
/// Create a copy of ListeningPreviewDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningPreviewDtoCopyWith<ListeningPreviewDto> get copyWith => _$ListeningPreviewDtoCopyWithImpl<ListeningPreviewDto>(this as ListeningPreviewDto, _$identity);

  /// Serializes this ListeningPreviewDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningPreviewDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningPreviewDto&&const DeepCollectionEquality().equals(other.items, _this.items)&&const DeepCollectionEquality().equals(other.ageSets, _this.ageSets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningPreviewDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items),const DeepCollectionEquality().hash(_this.ageSets));
}

@override
String toString() {
  final _this = this as ListeningPreviewDto;
  return 'ListeningPreviewDto(items: ${_this.items}, ageSets: ${_this.ageSets})';
}


}

/// @nodoc
abstract mixin class $ListeningPreviewDtoCopyWith<$Res>  {
  factory $ListeningPreviewDtoCopyWith(ListeningPreviewDto value, $Res Function(ListeningPreviewDto) _then) = _$ListeningPreviewDtoCopyWithImpl;
@useResult
$Res call({
 List<ListeningPreviewItemDto> items, List<ListeningAgeSetDto> ageSets
});




}
/// @nodoc
class _$ListeningPreviewDtoCopyWithImpl<$Res>
    implements $ListeningPreviewDtoCopyWith<$Res> {
  _$ListeningPreviewDtoCopyWithImpl(this._self, this._then);

  final ListeningPreviewDto _self;
  final $Res Function(ListeningPreviewDto) _then;

/// Create a copy of ListeningPreviewDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,Object? ageSets = null,}) {
  return _then(ListeningPreviewDto(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ListeningPreviewItemDto>,ageSets: null == ageSets ? _self.ageSets : ageSets // ignore: cast_nullable_to_non_nullable
as List<ListeningAgeSetDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningPreviewDto].
extension ListeningPreviewDtoPatterns on ListeningPreviewDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningPreviewDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningPreviewDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningPreviewDto value)  $default,){
final _that = this;
switch (_that) {
case _ListeningPreviewDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningPreviewDto value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningPreviewDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<ListeningPreviewItemDto> items,  List<ListeningAgeSetDto> ageSets)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningPreviewDto() when $default != null:
return $default(_that.items,_that.ageSets);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<ListeningPreviewItemDto> items,  List<ListeningAgeSetDto> ageSets)  $default,) {final _that = this;
switch (_that) {
case _ListeningPreviewDto():
return $default(_that.items,_that.ageSets);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<ListeningPreviewItemDto> items,  List<ListeningAgeSetDto> ageSets)?  $default,) {final _that = this;
switch (_that) {
case _ListeningPreviewDto() when $default != null:
return $default(_that.items,_that.ageSets);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningPreviewDto implements ListeningPreviewDto {
  const _ListeningPreviewDto({ List<ListeningPreviewItemDto> items = const <ListeningPreviewItemDto>[],  List<ListeningAgeSetDto> ageSets = const <ListeningAgeSetDto>[]}): _items = items,_ageSets = ageSets;
  factory _ListeningPreviewDto.fromJson(Map<String, dynamic> json) => _$ListeningPreviewDtoFromJson(json);

 final  List<ListeningPreviewItemDto> _items;
@override@JsonKey() List<ListeningPreviewItemDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

 final  List<ListeningAgeSetDto> _ageSets;
@override@JsonKey() List<ListeningAgeSetDto> get ageSets {
  if (_ageSets is EqualUnmodifiableListView) return _ageSets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_ageSets);
}


/// Create a copy of ListeningPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningPreviewDtoCopyWith<_ListeningPreviewDto> get copyWith => __$ListeningPreviewDtoCopyWithImpl<_ListeningPreviewDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningPreviewDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningPreviewDto&&const DeepCollectionEquality().equals(other.items, _items)&&const DeepCollectionEquality().equals(other.ageSets, _ageSets));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items),const DeepCollectionEquality().hash(_ageSets));
}

@override
String toString() {
    return 'ListeningPreviewDto(items: $items, ageSets: $ageSets)';
}


}

/// @nodoc
abstract mixin class _$ListeningPreviewDtoCopyWith<$Res> implements $ListeningPreviewDtoCopyWith<$Res> {
  factory _$ListeningPreviewDtoCopyWith(_ListeningPreviewDto value, $Res Function(_ListeningPreviewDto) _then) = __$ListeningPreviewDtoCopyWithImpl;
@override @useResult
$Res call({
 List<ListeningPreviewItemDto> items, List<ListeningAgeSetDto> ageSets
});




}
/// @nodoc
class __$ListeningPreviewDtoCopyWithImpl<$Res>
    implements _$ListeningPreviewDtoCopyWith<$Res> {
  __$ListeningPreviewDtoCopyWithImpl(this._self, this._then);

  final _ListeningPreviewDto _self;
  final $Res Function(_ListeningPreviewDto) _then;

/// Create a copy of ListeningPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,Object? ageSets = null,}) {
  return _then(_ListeningPreviewDto(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ListeningPreviewItemDto>,ageSets: null == ageSets ? _self._ageSets : ageSets // ignore: cast_nullable_to_non_nullable
as List<ListeningAgeSetDto>,
  ));
}


}


/// @nodoc
mixin _$ListeningAgeSetDto {

 int get targetAge; List<ListeningPreviewItemDto> get items;
/// Create a copy of ListeningAgeSetDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningAgeSetDtoCopyWith<ListeningAgeSetDto> get copyWith => _$ListeningAgeSetDtoCopyWithImpl<ListeningAgeSetDto>(this as ListeningAgeSetDto, _$identity);

  /// Serializes this ListeningAgeSetDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningAgeSetDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningAgeSetDto&&(identical(other.targetAge, _this.targetAge) || other.targetAge == _this.targetAge)&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningAgeSetDto;
  return Object.hash(runtimeType,_this.targetAge,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as ListeningAgeSetDto;
  return 'ListeningAgeSetDto(targetAge: ${_this.targetAge}, items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $ListeningAgeSetDtoCopyWith<$Res>  {
  factory $ListeningAgeSetDtoCopyWith(ListeningAgeSetDto value, $Res Function(ListeningAgeSetDto) _then) = _$ListeningAgeSetDtoCopyWithImpl;
@useResult
$Res call({
 int targetAge, List<ListeningPreviewItemDto> items
});




}
/// @nodoc
class _$ListeningAgeSetDtoCopyWithImpl<$Res>
    implements $ListeningAgeSetDtoCopyWith<$Res> {
  _$ListeningAgeSetDtoCopyWithImpl(this._self, this._then);

  final ListeningAgeSetDto _self;
  final $Res Function(ListeningAgeSetDto) _then;

/// Create a copy of ListeningAgeSetDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? targetAge = null,Object? items = null,}) {
  return _then(ListeningAgeSetDto(
targetAge: null == targetAge ? _self.targetAge : targetAge // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ListeningPreviewItemDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningAgeSetDto].
extension ListeningAgeSetDtoPatterns on ListeningAgeSetDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningAgeSetDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningAgeSetDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningAgeSetDto value)  $default,){
final _that = this;
switch (_that) {
case _ListeningAgeSetDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningAgeSetDto value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningAgeSetDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int targetAge,  List<ListeningPreviewItemDto> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningAgeSetDto() when $default != null:
return $default(_that.targetAge,_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int targetAge,  List<ListeningPreviewItemDto> items)  $default,) {final _that = this;
switch (_that) {
case _ListeningAgeSetDto():
return $default(_that.targetAge,_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int targetAge,  List<ListeningPreviewItemDto> items)?  $default,) {final _that = this;
switch (_that) {
case _ListeningAgeSetDto() when $default != null:
return $default(_that.targetAge,_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningAgeSetDto implements ListeningAgeSetDto {
  const _ListeningAgeSetDto({required this.targetAge,  List<ListeningPreviewItemDto> items = const <ListeningPreviewItemDto>[]}): _items = items;
  factory _ListeningAgeSetDto.fromJson(Map<String, dynamic> json) => _$ListeningAgeSetDtoFromJson(json);

@override final  int targetAge;
 final  List<ListeningPreviewItemDto> _items;
@override@JsonKey() List<ListeningPreviewItemDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of ListeningAgeSetDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningAgeSetDtoCopyWith<_ListeningAgeSetDto> get copyWith => __$ListeningAgeSetDtoCopyWithImpl<_ListeningAgeSetDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningAgeSetDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningAgeSetDto&&(identical(other.targetAge, targetAge) || other.targetAge == targetAge)&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,targetAge,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'ListeningAgeSetDto(targetAge: $targetAge, items: $items)';
}


}

/// @nodoc
abstract mixin class _$ListeningAgeSetDtoCopyWith<$Res> implements $ListeningAgeSetDtoCopyWith<$Res> {
  factory _$ListeningAgeSetDtoCopyWith(_ListeningAgeSetDto value, $Res Function(_ListeningAgeSetDto) _then) = __$ListeningAgeSetDtoCopyWithImpl;
@override @useResult
$Res call({
 int targetAge, List<ListeningPreviewItemDto> items
});




}
/// @nodoc
class __$ListeningAgeSetDtoCopyWithImpl<$Res>
    implements _$ListeningAgeSetDtoCopyWith<$Res> {
  __$ListeningAgeSetDtoCopyWithImpl(this._self, this._then);

  final _ListeningAgeSetDto _self;
  final $Res Function(_ListeningAgeSetDto) _then;

/// Create a copy of ListeningAgeSetDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? targetAge = null,Object? items = null,}) {
  return _then(_ListeningAgeSetDto(
targetAge: null == targetAge ? _self.targetAge : targetAge // ignore: cast_nullable_to_non_nullable
as int,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ListeningPreviewItemDto>,
  ));
}


}


/// @nodoc
mixin _$ListeningPreviewItemDto {

 int get id; String get type; int? get targetAge; int? get sceneIndex; String? get prompt; String? get sourceQuote; String? get characterName; String? get hiddenWord; String? get hint; String? get explanation; String? get targetLabel; List<ListeningPreviewOptionDto> get options;
/// Create a copy of ListeningPreviewItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningPreviewItemDtoCopyWith<ListeningPreviewItemDto> get copyWith => _$ListeningPreviewItemDtoCopyWithImpl<ListeningPreviewItemDto>(this as ListeningPreviewItemDto, _$identity);

  /// Serializes this ListeningPreviewItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningPreviewItemDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningPreviewItemDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.targetAge, _this.targetAge) || other.targetAge == _this.targetAge)&&(identical(other.sceneIndex, _this.sceneIndex) || other.sceneIndex == _this.sceneIndex)&&(identical(other.prompt, _this.prompt) || other.prompt == _this.prompt)&&(identical(other.sourceQuote, _this.sourceQuote) || other.sourceQuote == _this.sourceQuote)&&(identical(other.characterName, _this.characterName) || other.characterName == _this.characterName)&&(identical(other.hiddenWord, _this.hiddenWord) || other.hiddenWord == _this.hiddenWord)&&(identical(other.hint, _this.hint) || other.hint == _this.hint)&&(identical(other.explanation, _this.explanation) || other.explanation == _this.explanation)&&(identical(other.targetLabel, _this.targetLabel) || other.targetLabel == _this.targetLabel)&&const DeepCollectionEquality().equals(other.options, _this.options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningPreviewItemDto;
  return Object.hash(runtimeType,_this.id,_this.type,_this.targetAge,_this.sceneIndex,_this.prompt,_this.sourceQuote,_this.characterName,_this.hiddenWord,_this.hint,_this.explanation,_this.targetLabel,const DeepCollectionEquality().hash(_this.options));
}

@override
String toString() {
  final _this = this as ListeningPreviewItemDto;
  return 'ListeningPreviewItemDto(id: ${_this.id}, type: ${_this.type}, targetAge: ${_this.targetAge}, sceneIndex: ${_this.sceneIndex}, prompt: ${_this.prompt}, sourceQuote: ${_this.sourceQuote}, characterName: ${_this.characterName}, hiddenWord: ${_this.hiddenWord}, hint: ${_this.hint}, explanation: ${_this.explanation}, targetLabel: ${_this.targetLabel}, options: ${_this.options})';
}


}

/// @nodoc
abstract mixin class $ListeningPreviewItemDtoCopyWith<$Res>  {
  factory $ListeningPreviewItemDtoCopyWith(ListeningPreviewItemDto value, $Res Function(ListeningPreviewItemDto) _then) = _$ListeningPreviewItemDtoCopyWithImpl;
@useResult
$Res call({
 int id, String type, int? targetAge, int? sceneIndex, String? prompt, String? sourceQuote, String? characterName, String? hiddenWord, String? hint, String? explanation, String? targetLabel, List<ListeningPreviewOptionDto> options
});




}
/// @nodoc
class _$ListeningPreviewItemDtoCopyWithImpl<$Res>
    implements $ListeningPreviewItemDtoCopyWith<$Res> {
  _$ListeningPreviewItemDtoCopyWithImpl(this._self, this._then);

  final ListeningPreviewItemDto _self;
  final $Res Function(ListeningPreviewItemDto) _then;

/// Create a copy of ListeningPreviewItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? targetAge = freezed,Object? sceneIndex = freezed,Object? prompt = freezed,Object? sourceQuote = freezed,Object? characterName = freezed,Object? hiddenWord = freezed,Object? hint = freezed,Object? explanation = freezed,Object? targetLabel = freezed,Object? options = null,}) {
  return _then(ListeningPreviewItemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,targetAge: freezed == targetAge ? _self.targetAge : targetAge // ignore: cast_nullable_to_non_nullable
as int?,sceneIndex: freezed == sceneIndex ? _self.sceneIndex : sceneIndex // ignore: cast_nullable_to_non_nullable
as int?,prompt: freezed == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String?,sourceQuote: freezed == sourceQuote ? _self.sourceQuote : sourceQuote // ignore: cast_nullable_to_non_nullable
as String?,characterName: freezed == characterName ? _self.characterName : characterName // ignore: cast_nullable_to_non_nullable
as String?,hiddenWord: freezed == hiddenWord ? _self.hiddenWord : hiddenWord // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,targetLabel: freezed == targetLabel ? _self.targetLabel : targetLabel // ignore: cast_nullable_to_non_nullable
as String?,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<ListeningPreviewOptionDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningPreviewItemDto].
extension ListeningPreviewItemDtoPatterns on ListeningPreviewItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningPreviewItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningPreviewItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningPreviewItemDto value)  $default,){
final _that = this;
switch (_that) {
case _ListeningPreviewItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningPreviewItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningPreviewItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String type,  int? targetAge,  int? sceneIndex,  String? prompt,  String? sourceQuote,  String? characterName,  String? hiddenWord,  String? hint,  String? explanation,  String? targetLabel,  List<ListeningPreviewOptionDto> options)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningPreviewItemDto() when $default != null:
return $default(_that.id,_that.type,_that.targetAge,_that.sceneIndex,_that.prompt,_that.sourceQuote,_that.characterName,_that.hiddenWord,_that.hint,_that.explanation,_that.targetLabel,_that.options);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String type,  int? targetAge,  int? sceneIndex,  String? prompt,  String? sourceQuote,  String? characterName,  String? hiddenWord,  String? hint,  String? explanation,  String? targetLabel,  List<ListeningPreviewOptionDto> options)  $default,) {final _that = this;
switch (_that) {
case _ListeningPreviewItemDto():
return $default(_that.id,_that.type,_that.targetAge,_that.sceneIndex,_that.prompt,_that.sourceQuote,_that.characterName,_that.hiddenWord,_that.hint,_that.explanation,_that.targetLabel,_that.options);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String type,  int? targetAge,  int? sceneIndex,  String? prompt,  String? sourceQuote,  String? characterName,  String? hiddenWord,  String? hint,  String? explanation,  String? targetLabel,  List<ListeningPreviewOptionDto> options)?  $default,) {final _that = this;
switch (_that) {
case _ListeningPreviewItemDto() when $default != null:
return $default(_that.id,_that.type,_that.targetAge,_that.sceneIndex,_that.prompt,_that.sourceQuote,_that.characterName,_that.hiddenWord,_that.hint,_that.explanation,_that.targetLabel,_that.options);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningPreviewItemDto implements ListeningPreviewItemDto {
  const _ListeningPreviewItemDto({required this.id, this.type = '', this.targetAge, this.sceneIndex, this.prompt, this.sourceQuote, this.characterName, this.hiddenWord, this.hint, this.explanation, this.targetLabel,  List<ListeningPreviewOptionDto> options = const <ListeningPreviewOptionDto>[]}): _options = options;
  factory _ListeningPreviewItemDto.fromJson(Map<String, dynamic> json) => _$ListeningPreviewItemDtoFromJson(json);

@override final  int id;
@override@JsonKey() final  String type;
@override final  int? targetAge;
@override final  int? sceneIndex;
@override final  String? prompt;
@override final  String? sourceQuote;
@override final  String? characterName;
@override final  String? hiddenWord;
@override final  String? hint;
@override final  String? explanation;
@override final  String? targetLabel;
 final  List<ListeningPreviewOptionDto> _options;
@override@JsonKey() List<ListeningPreviewOptionDto> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}


/// Create a copy of ListeningPreviewItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningPreviewItemDtoCopyWith<_ListeningPreviewItemDto> get copyWith => __$ListeningPreviewItemDtoCopyWithImpl<_ListeningPreviewItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningPreviewItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningPreviewItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.targetAge, targetAge) || other.targetAge == targetAge)&&(identical(other.sceneIndex, sceneIndex) || other.sceneIndex == sceneIndex)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.sourceQuote, sourceQuote) || other.sourceQuote == sourceQuote)&&(identical(other.characterName, characterName) || other.characterName == characterName)&&(identical(other.hiddenWord, hiddenWord) || other.hiddenWord == hiddenWord)&&(identical(other.hint, hint) || other.hint == hint)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.targetLabel, targetLabel) || other.targetLabel == targetLabel)&&const DeepCollectionEquality().equals(other.options, _options));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,targetAge,sceneIndex,prompt,sourceQuote,characterName,hiddenWord,hint,explanation,targetLabel,const DeepCollectionEquality().hash(_options));
}

@override
String toString() {
    return 'ListeningPreviewItemDto(id: $id, type: $type, targetAge: $targetAge, sceneIndex: $sceneIndex, prompt: $prompt, sourceQuote: $sourceQuote, characterName: $characterName, hiddenWord: $hiddenWord, hint: $hint, explanation: $explanation, targetLabel: $targetLabel, options: $options)';
}


}

/// @nodoc
abstract mixin class _$ListeningPreviewItemDtoCopyWith<$Res> implements $ListeningPreviewItemDtoCopyWith<$Res> {
  factory _$ListeningPreviewItemDtoCopyWith(_ListeningPreviewItemDto value, $Res Function(_ListeningPreviewItemDto) _then) = __$ListeningPreviewItemDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, String type, int? targetAge, int? sceneIndex, String? prompt, String? sourceQuote, String? characterName, String? hiddenWord, String? hint, String? explanation, String? targetLabel, List<ListeningPreviewOptionDto> options
});




}
/// @nodoc
class __$ListeningPreviewItemDtoCopyWithImpl<$Res>
    implements _$ListeningPreviewItemDtoCopyWith<$Res> {
  __$ListeningPreviewItemDtoCopyWithImpl(this._self, this._then);

  final _ListeningPreviewItemDto _self;
  final $Res Function(_ListeningPreviewItemDto) _then;

/// Create a copy of ListeningPreviewItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? targetAge = freezed,Object? sceneIndex = freezed,Object? prompt = freezed,Object? sourceQuote = freezed,Object? characterName = freezed,Object? hiddenWord = freezed,Object? hint = freezed,Object? explanation = freezed,Object? targetLabel = freezed,Object? options = null,}) {
  return _then(_ListeningPreviewItemDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,targetAge: freezed == targetAge ? _self.targetAge : targetAge // ignore: cast_nullable_to_non_nullable
as int?,sceneIndex: freezed == sceneIndex ? _self.sceneIndex : sceneIndex // ignore: cast_nullable_to_non_nullable
as int?,prompt: freezed == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String?,sourceQuote: freezed == sourceQuote ? _self.sourceQuote : sourceQuote // ignore: cast_nullable_to_non_nullable
as String?,characterName: freezed == characterName ? _self.characterName : characterName // ignore: cast_nullable_to_non_nullable
as String?,hiddenWord: freezed == hiddenWord ? _self.hiddenWord : hiddenWord // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,targetLabel: freezed == targetLabel ? _self.targetLabel : targetLabel // ignore: cast_nullable_to_non_nullable
as String?,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<ListeningPreviewOptionDto>,
  ));
}


}


/// @nodoc
mixin _$ListeningPreviewOptionDto {

 int get id; int get sortOrder; String get text; bool get isMatch; String? get role;
/// Create a copy of ListeningPreviewOptionDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningPreviewOptionDtoCopyWith<ListeningPreviewOptionDto> get copyWith => _$ListeningPreviewOptionDtoCopyWithImpl<ListeningPreviewOptionDto>(this as ListeningPreviewOptionDto, _$identity);

  /// Serializes this ListeningPreviewOptionDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningPreviewOptionDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningPreviewOptionDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.sortOrder, _this.sortOrder) || other.sortOrder == _this.sortOrder)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.isMatch, _this.isMatch) || other.isMatch == _this.isMatch)&&(identical(other.role, _this.role) || other.role == _this.role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningPreviewOptionDto;
  return Object.hash(runtimeType,_this.id,_this.sortOrder,_this.text,_this.isMatch,_this.role);
}

@override
String toString() {
  final _this = this as ListeningPreviewOptionDto;
  return 'ListeningPreviewOptionDto(id: ${_this.id}, sortOrder: ${_this.sortOrder}, text: ${_this.text}, isMatch: ${_this.isMatch}, role: ${_this.role})';
}


}

/// @nodoc
abstract mixin class $ListeningPreviewOptionDtoCopyWith<$Res>  {
  factory $ListeningPreviewOptionDtoCopyWith(ListeningPreviewOptionDto value, $Res Function(ListeningPreviewOptionDto) _then) = _$ListeningPreviewOptionDtoCopyWithImpl;
@useResult
$Res call({
 int id, int sortOrder, String text, bool isMatch, String? role
});




}
/// @nodoc
class _$ListeningPreviewOptionDtoCopyWithImpl<$Res>
    implements $ListeningPreviewOptionDtoCopyWith<$Res> {
  _$ListeningPreviewOptionDtoCopyWithImpl(this._self, this._then);

  final ListeningPreviewOptionDto _self;
  final $Res Function(ListeningPreviewOptionDto) _then;

/// Create a copy of ListeningPreviewOptionDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? sortOrder = null,Object? text = null,Object? isMatch = null,Object? role = freezed,}) {
  return _then(ListeningPreviewOptionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isMatch: null == isMatch ? _self.isMatch : isMatch // ignore: cast_nullable_to_non_nullable
as bool,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningPreviewOptionDto].
extension ListeningPreviewOptionDtoPatterns on ListeningPreviewOptionDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningPreviewOptionDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningPreviewOptionDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningPreviewOptionDto value)  $default,){
final _that = this;
switch (_that) {
case _ListeningPreviewOptionDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningPreviewOptionDto value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningPreviewOptionDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int sortOrder,  String text,  bool isMatch,  String? role)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningPreviewOptionDto() when $default != null:
return $default(_that.id,_that.sortOrder,_that.text,_that.isMatch,_that.role);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int sortOrder,  String text,  bool isMatch,  String? role)  $default,) {final _that = this;
switch (_that) {
case _ListeningPreviewOptionDto():
return $default(_that.id,_that.sortOrder,_that.text,_that.isMatch,_that.role);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int sortOrder,  String text,  bool isMatch,  String? role)?  $default,) {final _that = this;
switch (_that) {
case _ListeningPreviewOptionDto() when $default != null:
return $default(_that.id,_that.sortOrder,_that.text,_that.isMatch,_that.role);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningPreviewOptionDto implements ListeningPreviewOptionDto {
  const _ListeningPreviewOptionDto({required this.id, required this.sortOrder, required this.text, this.isMatch = false, this.role});
  factory _ListeningPreviewOptionDto.fromJson(Map<String, dynamic> json) => _$ListeningPreviewOptionDtoFromJson(json);

@override final  int id;
@override final  int sortOrder;
@override final  String text;
@override@JsonKey() final  bool isMatch;
@override final  String? role;

/// Create a copy of ListeningPreviewOptionDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningPreviewOptionDtoCopyWith<_ListeningPreviewOptionDto> get copyWith => __$ListeningPreviewOptionDtoCopyWithImpl<_ListeningPreviewOptionDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningPreviewOptionDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningPreviewOptionDto&&(identical(other.id, id) || other.id == id)&&(identical(other.sortOrder, sortOrder) || other.sortOrder == sortOrder)&&(identical(other.text, text) || other.text == text)&&(identical(other.isMatch, isMatch) || other.isMatch == isMatch)&&(identical(other.role, role) || other.role == role));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,sortOrder,text,isMatch,role);
}

@override
String toString() {
    return 'ListeningPreviewOptionDto(id: $id, sortOrder: $sortOrder, text: $text, isMatch: $isMatch, role: $role)';
}


}

/// @nodoc
abstract mixin class _$ListeningPreviewOptionDtoCopyWith<$Res> implements $ListeningPreviewOptionDtoCopyWith<$Res> {
  factory _$ListeningPreviewOptionDtoCopyWith(_ListeningPreviewOptionDto value, $Res Function(_ListeningPreviewOptionDto) _then) = __$ListeningPreviewOptionDtoCopyWithImpl;
@override @useResult
$Res call({
 int id, int sortOrder, String text, bool isMatch, String? role
});




}
/// @nodoc
class __$ListeningPreviewOptionDtoCopyWithImpl<$Res>
    implements _$ListeningPreviewOptionDtoCopyWith<$Res> {
  __$ListeningPreviewOptionDtoCopyWithImpl(this._self, this._then);

  final _ListeningPreviewOptionDto _self;
  final $Res Function(_ListeningPreviewOptionDto) _then;

/// Create a copy of ListeningPreviewOptionDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? sortOrder = null,Object? text = null,Object? isMatch = null,Object? role = freezed,}) {
  return _then(_ListeningPreviewOptionDto(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,sortOrder: null == sortOrder ? _self.sortOrder : sortOrder // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,isMatch: null == isMatch ? _self.isMatch : isMatch // ignore: cast_nullable_to_non_nullable
as bool,role: freezed == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$QuizPreviewDto {

 List<QuizPreviewItemDto> get items;
/// Create a copy of QuizPreviewDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizPreviewDtoCopyWith<QuizPreviewDto> get copyWith => _$QuizPreviewDtoCopyWithImpl<QuizPreviewDto>(this as QuizPreviewDto, _$identity);

  /// Serializes this QuizPreviewDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuizPreviewDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizPreviewDto&&const DeepCollectionEquality().equals(other.items, _this.items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuizPreviewDto;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.items));
}

@override
String toString() {
  final _this = this as QuizPreviewDto;
  return 'QuizPreviewDto(items: ${_this.items})';
}


}

/// @nodoc
abstract mixin class $QuizPreviewDtoCopyWith<$Res>  {
  factory $QuizPreviewDtoCopyWith(QuizPreviewDto value, $Res Function(QuizPreviewDto) _then) = _$QuizPreviewDtoCopyWithImpl;
@useResult
$Res call({
 List<QuizPreviewItemDto> items
});




}
/// @nodoc
class _$QuizPreviewDtoCopyWithImpl<$Res>
    implements $QuizPreviewDtoCopyWith<$Res> {
  _$QuizPreviewDtoCopyWithImpl(this._self, this._then);

  final QuizPreviewDto _self;
  final $Res Function(QuizPreviewDto) _then;

/// Create a copy of QuizPreviewDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? items = null,}) {
  return _then(QuizPreviewDto(
items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<QuizPreviewItemDto>,
  ));
}

}


/// Adds pattern-matching-related methods to [QuizPreviewDto].
extension QuizPreviewDtoPatterns on QuizPreviewDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuizPreviewDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuizPreviewDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuizPreviewDto value)  $default,){
final _that = this;
switch (_that) {
case _QuizPreviewDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuizPreviewDto value)?  $default,){
final _that = this;
switch (_that) {
case _QuizPreviewDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<QuizPreviewItemDto> items)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuizPreviewDto() when $default != null:
return $default(_that.items);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<QuizPreviewItemDto> items)  $default,) {final _that = this;
switch (_that) {
case _QuizPreviewDto():
return $default(_that.items);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<QuizPreviewItemDto> items)?  $default,) {final _that = this;
switch (_that) {
case _QuizPreviewDto() when $default != null:
return $default(_that.items);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuizPreviewDto implements QuizPreviewDto {
  const _QuizPreviewDto({ List<QuizPreviewItemDto> items = const <QuizPreviewItemDto>[]}): _items = items;
  factory _QuizPreviewDto.fromJson(Map<String, dynamic> json) => _$QuizPreviewDtoFromJson(json);

 final  List<QuizPreviewItemDto> _items;
@override@JsonKey() List<QuizPreviewItemDto> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of QuizPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuizPreviewDtoCopyWith<_QuizPreviewDto> get copyWith => __$QuizPreviewDtoCopyWithImpl<_QuizPreviewDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuizPreviewDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuizPreviewDto&&const DeepCollectionEquality().equals(other.items, _items));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));
}

@override
String toString() {
    return 'QuizPreviewDto(items: $items)';
}


}

/// @nodoc
abstract mixin class _$QuizPreviewDtoCopyWith<$Res> implements $QuizPreviewDtoCopyWith<$Res> {
  factory _$QuizPreviewDtoCopyWith(_QuizPreviewDto value, $Res Function(_QuizPreviewDto) _then) = __$QuizPreviewDtoCopyWithImpl;
@override @useResult
$Res call({
 List<QuizPreviewItemDto> items
});




}
/// @nodoc
class __$QuizPreviewDtoCopyWithImpl<$Res>
    implements _$QuizPreviewDtoCopyWith<$Res> {
  __$QuizPreviewDtoCopyWithImpl(this._self, this._then);

  final _QuizPreviewDto _self;
  final $Res Function(_QuizPreviewDto) _then;

/// Create a copy of QuizPreviewDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_QuizPreviewDto(
items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<QuizPreviewItemDto>,
  ));
}


}


/// @nodoc
mixin _$QuizPreviewItemDto {

 int? get id; String get type; String get question; String? get correctAnswer; List<String>? get choices;
/// Create a copy of QuizPreviewItemDto
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$QuizPreviewItemDtoCopyWith<QuizPreviewItemDto> get copyWith => _$QuizPreviewItemDtoCopyWithImpl<QuizPreviewItemDto>(this as QuizPreviewItemDto, _$identity);

  /// Serializes this QuizPreviewItemDto to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as QuizPreviewItemDto;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is QuizPreviewItemDto&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.question, _this.question) || other.question == _this.question)&&(identical(other.correctAnswer, _this.correctAnswer) || other.correctAnswer == _this.correctAnswer)&&const DeepCollectionEquality().equals(other.choices, _this.choices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as QuizPreviewItemDto;
  return Object.hash(runtimeType,_this.id,_this.type,_this.question,_this.correctAnswer,const DeepCollectionEquality().hash(_this.choices));
}

@override
String toString() {
  final _this = this as QuizPreviewItemDto;
  return 'QuizPreviewItemDto(id: ${_this.id}, type: ${_this.type}, question: ${_this.question}, correctAnswer: ${_this.correctAnswer}, choices: ${_this.choices})';
}


}

/// @nodoc
abstract mixin class $QuizPreviewItemDtoCopyWith<$Res>  {
  factory $QuizPreviewItemDtoCopyWith(QuizPreviewItemDto value, $Res Function(QuizPreviewItemDto) _then) = _$QuizPreviewItemDtoCopyWithImpl;
@useResult
$Res call({
 int? id, String type, String question, String? correctAnswer, List<String>? choices
});




}
/// @nodoc
class _$QuizPreviewItemDtoCopyWithImpl<$Res>
    implements $QuizPreviewItemDtoCopyWith<$Res> {
  _$QuizPreviewItemDtoCopyWithImpl(this._self, this._then);

  final QuizPreviewItemDto _self;
  final $Res Function(QuizPreviewItemDto) _then;

/// Create a copy of QuizPreviewItemDto
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? type = null,Object? question = null,Object? correctAnswer = freezed,Object? choices = freezed,}) {
  return _then(QuizPreviewItemDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,correctAnswer: freezed == correctAnswer ? _self.correctAnswer : correctAnswer // ignore: cast_nullable_to_non_nullable
as String?,choices: freezed == choices ? _self.choices : choices // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [QuizPreviewItemDto].
extension QuizPreviewItemDtoPatterns on QuizPreviewItemDto {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _QuizPreviewItemDto value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _QuizPreviewItemDto() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _QuizPreviewItemDto value)  $default,){
final _that = this;
switch (_that) {
case _QuizPreviewItemDto():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _QuizPreviewItemDto value)?  $default,){
final _that = this;
switch (_that) {
case _QuizPreviewItemDto() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int? id,  String type,  String question,  String? correctAnswer,  List<String>? choices)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _QuizPreviewItemDto() when $default != null:
return $default(_that.id,_that.type,_that.question,_that.correctAnswer,_that.choices);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int? id,  String type,  String question,  String? correctAnswer,  List<String>? choices)  $default,) {final _that = this;
switch (_that) {
case _QuizPreviewItemDto():
return $default(_that.id,_that.type,_that.question,_that.correctAnswer,_that.choices);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int? id,  String type,  String question,  String? correctAnswer,  List<String>? choices)?  $default,) {final _that = this;
switch (_that) {
case _QuizPreviewItemDto() when $default != null:
return $default(_that.id,_that.type,_that.question,_that.correctAnswer,_that.choices);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _QuizPreviewItemDto implements QuizPreviewItemDto {
  const _QuizPreviewItemDto({this.id, this.type = '', this.question = '', this.correctAnswer,  List<String>? choices}): _choices = choices;
  factory _QuizPreviewItemDto.fromJson(Map<String, dynamic> json) => _$QuizPreviewItemDtoFromJson(json);

@override final  int? id;
@override@JsonKey() final  String type;
@override@JsonKey() final  String question;
@override final  String? correctAnswer;
 final  List<String>? _choices;
@override List<String>? get choices {
  final value = _choices;
  if (value == null) return null;
  if (_choices is EqualUnmodifiableListView) return _choices;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of QuizPreviewItemDto
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$QuizPreviewItemDtoCopyWith<_QuizPreviewItemDto> get copyWith => __$QuizPreviewItemDtoCopyWithImpl<_QuizPreviewItemDto>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$QuizPreviewItemDtoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _QuizPreviewItemDto&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.question, question) || other.question == question)&&(identical(other.correctAnswer, correctAnswer) || other.correctAnswer == correctAnswer)&&const DeepCollectionEquality().equals(other.choices, _choices));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,type,question,correctAnswer,const DeepCollectionEquality().hash(_choices));
}

@override
String toString() {
    return 'QuizPreviewItemDto(id: $id, type: $type, question: $question, correctAnswer: $correctAnswer, choices: $choices)';
}


}

/// @nodoc
abstract mixin class _$QuizPreviewItemDtoCopyWith<$Res> implements $QuizPreviewItemDtoCopyWith<$Res> {
  factory _$QuizPreviewItemDtoCopyWith(_QuizPreviewItemDto value, $Res Function(_QuizPreviewItemDto) _then) = __$QuizPreviewItemDtoCopyWithImpl;
@override @useResult
$Res call({
 int? id, String type, String question, String? correctAnswer, List<String>? choices
});




}
/// @nodoc
class __$QuizPreviewItemDtoCopyWithImpl<$Res>
    implements _$QuizPreviewItemDtoCopyWith<$Res> {
  __$QuizPreviewItemDtoCopyWithImpl(this._self, this._then);

  final _QuizPreviewItemDto _self;
  final $Res Function(_QuizPreviewItemDto) _then;

/// Create a copy of QuizPreviewItemDto
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? type = null,Object? question = null,Object? correctAnswer = freezed,Object? choices = freezed,}) {
  return _then(_QuizPreviewItemDto(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int?,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,question: null == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String,correctAnswer: freezed == correctAnswer ? _self.correctAnswer : correctAnswer // ignore: cast_nullable_to_non_nullable
as String?,choices: freezed == choices ? _self._choices : choices // ignore: cast_nullable_to_non_nullable
as List<String>?,
  ));
}


}

// dart format on
