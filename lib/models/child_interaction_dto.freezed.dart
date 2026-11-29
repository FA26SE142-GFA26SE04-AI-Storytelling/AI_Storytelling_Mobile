// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'child_interaction_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InteractionOption {

 int get id; String get text; String? get imageUrl; String? get audioUrl; String? get feedback; String? get feedbackAudioUrl;
/// Create a copy of InteractionOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InteractionOptionCopyWith<InteractionOption> get copyWith => _$InteractionOptionCopyWithImpl<InteractionOption>(this as InteractionOption, _$identity);

  /// Serializes this InteractionOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InteractionOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InteractionOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.audioUrl, _this.audioUrl) || other.audioUrl == _this.audioUrl)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback)&&(identical(other.feedbackAudioUrl, _this.feedbackAudioUrl) || other.feedbackAudioUrl == _this.feedbackAudioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InteractionOption;
  return Object.hash(runtimeType,_this.id,_this.text,_this.imageUrl,_this.audioUrl,_this.feedback,_this.feedbackAudioUrl);
}

@override
String toString() {
  final _this = this as InteractionOption;
  return 'InteractionOption(id: ${_this.id}, text: ${_this.text}, imageUrl: ${_this.imageUrl}, audioUrl: ${_this.audioUrl}, feedback: ${_this.feedback}, feedbackAudioUrl: ${_this.feedbackAudioUrl})';
}


}

/// @nodoc
abstract mixin class $InteractionOptionCopyWith<$Res>  {
  factory $InteractionOptionCopyWith(InteractionOption value, $Res Function(InteractionOption) _then) = _$InteractionOptionCopyWithImpl;
@useResult
$Res call({
 int id, String text, String? imageUrl, String? audioUrl, String? feedback, String? feedbackAudioUrl
});




}
/// @nodoc
class _$InteractionOptionCopyWithImpl<$Res>
    implements $InteractionOptionCopyWith<$Res> {
  _$InteractionOptionCopyWithImpl(this._self, this._then);

  final InteractionOption _self;
  final $Res Function(InteractionOption) _then;

/// Create a copy of InteractionOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,Object? imageUrl = freezed,Object? audioUrl = freezed,Object? feedback = freezed,Object? feedbackAudioUrl = freezed,}) {
  return _then(InteractionOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,feedbackAudioUrl: freezed == feedbackAudioUrl ? _self.feedbackAudioUrl : feedbackAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InteractionOption].
extension InteractionOptionPatterns on InteractionOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InteractionOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InteractionOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InteractionOption value)  $default,){
final _that = this;
switch (_that) {
case _InteractionOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InteractionOption value)?  $default,){
final _that = this;
switch (_that) {
case _InteractionOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String text,  String? imageUrl,  String? audioUrl,  String? feedback,  String? feedbackAudioUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InteractionOption() when $default != null:
return $default(_that.id,_that.text,_that.imageUrl,_that.audioUrl,_that.feedback,_that.feedbackAudioUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String text,  String? imageUrl,  String? audioUrl,  String? feedback,  String? feedbackAudioUrl)  $default,) {final _that = this;
switch (_that) {
case _InteractionOption():
return $default(_that.id,_that.text,_that.imageUrl,_that.audioUrl,_that.feedback,_that.feedbackAudioUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String text,  String? imageUrl,  String? audioUrl,  String? feedback,  String? feedbackAudioUrl)?  $default,) {final _that = this;
switch (_that) {
case _InteractionOption() when $default != null:
return $default(_that.id,_that.text,_that.imageUrl,_that.audioUrl,_that.feedback,_that.feedbackAudioUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InteractionOption implements InteractionOption {
  const _InteractionOption({required this.id, this.text = '', this.imageUrl, this.audioUrl, this.feedback, this.feedbackAudioUrl});
  factory _InteractionOption.fromJson(Map<String, dynamic> json) => _$InteractionOptionFromJson(json);

@override final  int id;
@override@JsonKey() final  String text;
@override final  String? imageUrl;
@override final  String? audioUrl;
@override final  String? feedback;
@override final  String? feedbackAudioUrl;

/// Create a copy of InteractionOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InteractionOptionCopyWith<_InteractionOption> get copyWith => __$InteractionOptionCopyWithImpl<_InteractionOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InteractionOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InteractionOption&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.feedbackAudioUrl, feedbackAudioUrl) || other.feedbackAudioUrl == feedbackAudioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,text,imageUrl,audioUrl,feedback,feedbackAudioUrl);
}

@override
String toString() {
    return 'InteractionOption(id: $id, text: $text, imageUrl: $imageUrl, audioUrl: $audioUrl, feedback: $feedback, feedbackAudioUrl: $feedbackAudioUrl)';
}


}

/// @nodoc
abstract mixin class _$InteractionOptionCopyWith<$Res> implements $InteractionOptionCopyWith<$Res> {
  factory _$InteractionOptionCopyWith(_InteractionOption value, $Res Function(_InteractionOption) _then) = __$InteractionOptionCopyWithImpl;
@override @useResult
$Res call({
 int id, String text, String? imageUrl, String? audioUrl, String? feedback, String? feedbackAudioUrl
});




}
/// @nodoc
class __$InteractionOptionCopyWithImpl<$Res>
    implements _$InteractionOptionCopyWith<$Res> {
  __$InteractionOptionCopyWithImpl(this._self, this._then);

  final _InteractionOption _self;
  final $Res Function(_InteractionOption) _then;

/// Create a copy of InteractionOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,Object? imageUrl = freezed,Object? audioUrl = freezed,Object? feedback = freezed,Object? feedbackAudioUrl = freezed,}) {
  return _then(_InteractionOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,feedbackAudioUrl: freezed == feedbackAudioUrl ? _self.feedbackAudioUrl : feedbackAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$InteractionCard {

 int get id; String get text; String? get audioUrl;
/// Create a copy of InteractionCard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InteractionCardCopyWith<InteractionCard> get copyWith => _$InteractionCardCopyWithImpl<InteractionCard>(this as InteractionCard, _$identity);

  /// Serializes this InteractionCard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InteractionCard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InteractionCard&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.audioUrl, _this.audioUrl) || other.audioUrl == _this.audioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InteractionCard;
  return Object.hash(runtimeType,_this.id,_this.text,_this.audioUrl);
}

@override
String toString() {
  final _this = this as InteractionCard;
  return 'InteractionCard(id: ${_this.id}, text: ${_this.text}, audioUrl: ${_this.audioUrl})';
}


}

/// @nodoc
abstract mixin class $InteractionCardCopyWith<$Res>  {
  factory $InteractionCardCopyWith(InteractionCard value, $Res Function(InteractionCard) _then) = _$InteractionCardCopyWithImpl;
@useResult
$Res call({
 int id, String text, String? audioUrl
});




}
/// @nodoc
class _$InteractionCardCopyWithImpl<$Res>
    implements $InteractionCardCopyWith<$Res> {
  _$InteractionCardCopyWithImpl(this._self, this._then);

  final InteractionCard _self;
  final $Res Function(InteractionCard) _then;

/// Create a copy of InteractionCard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,Object? audioUrl = freezed,}) {
  return _then(InteractionCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InteractionCard].
extension InteractionCardPatterns on InteractionCard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InteractionCard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InteractionCard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InteractionCard value)  $default,){
final _that = this;
switch (_that) {
case _InteractionCard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InteractionCard value)?  $default,){
final _that = this;
switch (_that) {
case _InteractionCard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String text,  String? audioUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InteractionCard() when $default != null:
return $default(_that.id,_that.text,_that.audioUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String text,  String? audioUrl)  $default,) {final _that = this;
switch (_that) {
case _InteractionCard():
return $default(_that.id,_that.text,_that.audioUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String text,  String? audioUrl)?  $default,) {final _that = this;
switch (_that) {
case _InteractionCard() when $default != null:
return $default(_that.id,_that.text,_that.audioUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InteractionCard implements InteractionCard {
  const _InteractionCard({required this.id, this.text = '', this.audioUrl});
  factory _InteractionCard.fromJson(Map<String, dynamic> json) => _$InteractionCardFromJson(json);

@override final  int id;
@override@JsonKey() final  String text;
@override final  String? audioUrl;

/// Create a copy of InteractionCard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InteractionCardCopyWith<_InteractionCard> get copyWith => __$InteractionCardCopyWithImpl<_InteractionCard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InteractionCardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InteractionCard&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,text,audioUrl);
}

@override
String toString() {
    return 'InteractionCard(id: $id, text: $text, audioUrl: $audioUrl)';
}


}

/// @nodoc
abstract mixin class _$InteractionCardCopyWith<$Res> implements $InteractionCardCopyWith<$Res> {
  factory _$InteractionCardCopyWith(_InteractionCard value, $Res Function(_InteractionCard) _then) = __$InteractionCardCopyWithImpl;
@override @useResult
$Res call({
 int id, String text, String? audioUrl
});




}
/// @nodoc
class __$InteractionCardCopyWithImpl<$Res>
    implements _$InteractionCardCopyWith<$Res> {
  __$InteractionCardCopyWithImpl(this._self, this._then);

  final _InteractionCard _self;
  final $Res Function(_InteractionCard) _then;

/// Create a copy of InteractionCard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,Object? audioUrl = freezed,}) {
  return _then(_InteractionCard(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$InteractionActionItem {

 int get id; String get name; String? get imageUrl; String? get audioUrl;
/// Create a copy of InteractionActionItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InteractionActionItemCopyWith<InteractionActionItem> get copyWith => _$InteractionActionItemCopyWithImpl<InteractionActionItem>(this as InteractionActionItem, _$identity);

  /// Serializes this InteractionActionItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InteractionActionItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InteractionActionItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.audioUrl, _this.audioUrl) || other.audioUrl == _this.audioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InteractionActionItem;
  return Object.hash(runtimeType,_this.id,_this.name,_this.imageUrl,_this.audioUrl);
}

@override
String toString() {
  final _this = this as InteractionActionItem;
  return 'InteractionActionItem(id: ${_this.id}, name: ${_this.name}, imageUrl: ${_this.imageUrl}, audioUrl: ${_this.audioUrl})';
}


}

/// @nodoc
abstract mixin class $InteractionActionItemCopyWith<$Res>  {
  factory $InteractionActionItemCopyWith(InteractionActionItem value, $Res Function(InteractionActionItem) _then) = _$InteractionActionItemCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? imageUrl, String? audioUrl
});




}
/// @nodoc
class _$InteractionActionItemCopyWithImpl<$Res>
    implements $InteractionActionItemCopyWith<$Res> {
  _$InteractionActionItemCopyWithImpl(this._self, this._then);

  final InteractionActionItem _self;
  final $Res Function(InteractionActionItem) _then;

/// Create a copy of InteractionActionItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? imageUrl = freezed,Object? audioUrl = freezed,}) {
  return _then(InteractionActionItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InteractionActionItem].
extension InteractionActionItemPatterns on InteractionActionItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InteractionActionItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InteractionActionItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InteractionActionItem value)  $default,){
final _that = this;
switch (_that) {
case _InteractionActionItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InteractionActionItem value)?  $default,){
final _that = this;
switch (_that) {
case _InteractionActionItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? imageUrl,  String? audioUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InteractionActionItem() when $default != null:
return $default(_that.id,_that.name,_that.imageUrl,_that.audioUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? imageUrl,  String? audioUrl)  $default,) {final _that = this;
switch (_that) {
case _InteractionActionItem():
return $default(_that.id,_that.name,_that.imageUrl,_that.audioUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? imageUrl,  String? audioUrl)?  $default,) {final _that = this;
switch (_that) {
case _InteractionActionItem() when $default != null:
return $default(_that.id,_that.name,_that.imageUrl,_that.audioUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InteractionActionItem implements InteractionActionItem {
  const _InteractionActionItem({required this.id, this.name = '', this.imageUrl, this.audioUrl});
  factory _InteractionActionItem.fromJson(Map<String, dynamic> json) => _$InteractionActionItemFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override final  String? imageUrl;
@override final  String? audioUrl;

/// Create a copy of InteractionActionItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InteractionActionItemCopyWith<_InteractionActionItem> get copyWith => __$InteractionActionItemCopyWithImpl<_InteractionActionItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InteractionActionItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InteractionActionItem&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,imageUrl,audioUrl);
}

@override
String toString() {
    return 'InteractionActionItem(id: $id, name: $name, imageUrl: $imageUrl, audioUrl: $audioUrl)';
}


}

/// @nodoc
abstract mixin class _$InteractionActionItemCopyWith<$Res> implements $InteractionActionItemCopyWith<$Res> {
  factory _$InteractionActionItemCopyWith(_InteractionActionItem value, $Res Function(_InteractionActionItem) _then) = __$InteractionActionItemCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? imageUrl, String? audioUrl
});




}
/// @nodoc
class __$InteractionActionItemCopyWithImpl<$Res>
    implements _$InteractionActionItemCopyWith<$Res> {
  __$InteractionActionItemCopyWithImpl(this._self, this._then);

  final _InteractionActionItem _self;
  final $Res Function(_InteractionActionItem) _then;

/// Create a copy of InteractionActionItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? imageUrl = freezed,Object? audioUrl = freezed,}) {
  return _then(_InteractionActionItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$InteractionSpeaker {

 int get id; String get name; String? get imageUrl; String? get nameAudioUrl;
/// Create a copy of InteractionSpeaker
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InteractionSpeakerCopyWith<InteractionSpeaker> get copyWith => _$InteractionSpeakerCopyWithImpl<InteractionSpeaker>(this as InteractionSpeaker, _$identity);

  /// Serializes this InteractionSpeaker to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InteractionSpeaker;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InteractionSpeaker&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&(identical(other.nameAudioUrl, _this.nameAudioUrl) || other.nameAudioUrl == _this.nameAudioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InteractionSpeaker;
  return Object.hash(runtimeType,_this.id,_this.name,_this.imageUrl,_this.nameAudioUrl);
}

@override
String toString() {
  final _this = this as InteractionSpeaker;
  return 'InteractionSpeaker(id: ${_this.id}, name: ${_this.name}, imageUrl: ${_this.imageUrl}, nameAudioUrl: ${_this.nameAudioUrl})';
}


}

/// @nodoc
abstract mixin class $InteractionSpeakerCopyWith<$Res>  {
  factory $InteractionSpeakerCopyWith(InteractionSpeaker value, $Res Function(InteractionSpeaker) _then) = _$InteractionSpeakerCopyWithImpl;
@useResult
$Res call({
 int id, String name, String? imageUrl, String? nameAudioUrl
});




}
/// @nodoc
class _$InteractionSpeakerCopyWithImpl<$Res>
    implements $InteractionSpeakerCopyWith<$Res> {
  _$InteractionSpeakerCopyWithImpl(this._self, this._then);

  final InteractionSpeaker _self;
  final $Res Function(InteractionSpeaker) _then;

/// Create a copy of InteractionSpeaker
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? imageUrl = freezed,Object? nameAudioUrl = freezed,}) {
  return _then(InteractionSpeaker(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,nameAudioUrl: freezed == nameAudioUrl ? _self.nameAudioUrl : nameAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InteractionSpeaker].
extension InteractionSpeakerPatterns on InteractionSpeaker {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InteractionSpeaker value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InteractionSpeaker() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InteractionSpeaker value)  $default,){
final _that = this;
switch (_that) {
case _InteractionSpeaker():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InteractionSpeaker value)?  $default,){
final _that = this;
switch (_that) {
case _InteractionSpeaker() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String? imageUrl,  String? nameAudioUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InteractionSpeaker() when $default != null:
return $default(_that.id,_that.name,_that.imageUrl,_that.nameAudioUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String? imageUrl,  String? nameAudioUrl)  $default,) {final _that = this;
switch (_that) {
case _InteractionSpeaker():
return $default(_that.id,_that.name,_that.imageUrl,_that.nameAudioUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String? imageUrl,  String? nameAudioUrl)?  $default,) {final _that = this;
switch (_that) {
case _InteractionSpeaker() when $default != null:
return $default(_that.id,_that.name,_that.imageUrl,_that.nameAudioUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InteractionSpeaker implements InteractionSpeaker {
  const _InteractionSpeaker({required this.id, this.name = '', this.imageUrl, this.nameAudioUrl});
  factory _InteractionSpeaker.fromJson(Map<String, dynamic> json) => _$InteractionSpeakerFromJson(json);

@override final  int id;
@override@JsonKey() final  String name;
@override final  String? imageUrl;
@override final  String? nameAudioUrl;

/// Create a copy of InteractionSpeaker
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InteractionSpeakerCopyWith<_InteractionSpeaker> get copyWith => __$InteractionSpeakerCopyWithImpl<_InteractionSpeaker>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InteractionSpeakerToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InteractionSpeaker&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&(identical(other.nameAudioUrl, nameAudioUrl) || other.nameAudioUrl == nameAudioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,imageUrl,nameAudioUrl);
}

@override
String toString() {
    return 'InteractionSpeaker(id: $id, name: $name, imageUrl: $imageUrl, nameAudioUrl: $nameAudioUrl)';
}


}

/// @nodoc
abstract mixin class _$InteractionSpeakerCopyWith<$Res> implements $InteractionSpeakerCopyWith<$Res> {
  factory _$InteractionSpeakerCopyWith(_InteractionSpeaker value, $Res Function(_InteractionSpeaker) _then) = __$InteractionSpeakerCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String? imageUrl, String? nameAudioUrl
});




}
/// @nodoc
class __$InteractionSpeakerCopyWithImpl<$Res>
    implements _$InteractionSpeakerCopyWith<$Res> {
  __$InteractionSpeakerCopyWithImpl(this._self, this._then);

  final _InteractionSpeaker _self;
  final $Res Function(_InteractionSpeaker) _then;

/// Create a copy of InteractionSpeaker
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? imageUrl = freezed,Object? nameAudioUrl = freezed,}) {
  return _then(_InteractionSpeaker(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,nameAudioUrl: freezed == nameAudioUrl ? _self.nameAudioUrl : nameAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$InteractionLetterOption {

 int get id; String get text; String? get soundAudioUrl;
/// Create a copy of InteractionLetterOption
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InteractionLetterOptionCopyWith<InteractionLetterOption> get copyWith => _$InteractionLetterOptionCopyWithImpl<InteractionLetterOption>(this as InteractionLetterOption, _$identity);

  /// Serializes this InteractionLetterOption to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InteractionLetterOption;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InteractionLetterOption&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.soundAudioUrl, _this.soundAudioUrl) || other.soundAudioUrl == _this.soundAudioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InteractionLetterOption;
  return Object.hash(runtimeType,_this.id,_this.text,_this.soundAudioUrl);
}

@override
String toString() {
  final _this = this as InteractionLetterOption;
  return 'InteractionLetterOption(id: ${_this.id}, text: ${_this.text}, soundAudioUrl: ${_this.soundAudioUrl})';
}


}

/// @nodoc
abstract mixin class $InteractionLetterOptionCopyWith<$Res>  {
  factory $InteractionLetterOptionCopyWith(InteractionLetterOption value, $Res Function(InteractionLetterOption) _then) = _$InteractionLetterOptionCopyWithImpl;
@useResult
$Res call({
 int id, String text, String? soundAudioUrl
});




}
/// @nodoc
class _$InteractionLetterOptionCopyWithImpl<$Res>
    implements $InteractionLetterOptionCopyWith<$Res> {
  _$InteractionLetterOptionCopyWithImpl(this._self, this._then);

  final InteractionLetterOption _self;
  final $Res Function(InteractionLetterOption) _then;

/// Create a copy of InteractionLetterOption
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? text = null,Object? soundAudioUrl = freezed,}) {
  return _then(InteractionLetterOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,soundAudioUrl: freezed == soundAudioUrl ? _self.soundAudioUrl : soundAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InteractionLetterOption].
extension InteractionLetterOptionPatterns on InteractionLetterOption {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InteractionLetterOption value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InteractionLetterOption() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InteractionLetterOption value)  $default,){
final _that = this;
switch (_that) {
case _InteractionLetterOption():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InteractionLetterOption value)?  $default,){
final _that = this;
switch (_that) {
case _InteractionLetterOption() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String text,  String? soundAudioUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InteractionLetterOption() when $default != null:
return $default(_that.id,_that.text,_that.soundAudioUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String text,  String? soundAudioUrl)  $default,) {final _that = this;
switch (_that) {
case _InteractionLetterOption():
return $default(_that.id,_that.text,_that.soundAudioUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String text,  String? soundAudioUrl)?  $default,) {final _that = this;
switch (_that) {
case _InteractionLetterOption() when $default != null:
return $default(_that.id,_that.text,_that.soundAudioUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InteractionLetterOption implements InteractionLetterOption {
  const _InteractionLetterOption({required this.id, this.text = '', this.soundAudioUrl});
  factory _InteractionLetterOption.fromJson(Map<String, dynamic> json) => _$InteractionLetterOptionFromJson(json);

@override final  int id;
@override@JsonKey() final  String text;
@override final  String? soundAudioUrl;

/// Create a copy of InteractionLetterOption
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InteractionLetterOptionCopyWith<_InteractionLetterOption> get copyWith => __$InteractionLetterOptionCopyWithImpl<_InteractionLetterOption>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InteractionLetterOptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InteractionLetterOption&&(identical(other.id, id) || other.id == id)&&(identical(other.text, text) || other.text == text)&&(identical(other.soundAudioUrl, soundAudioUrl) || other.soundAudioUrl == soundAudioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,text,soundAudioUrl);
}

@override
String toString() {
    return 'InteractionLetterOption(id: $id, text: $text, soundAudioUrl: $soundAudioUrl)';
}


}

/// @nodoc
abstract mixin class _$InteractionLetterOptionCopyWith<$Res> implements $InteractionLetterOptionCopyWith<$Res> {
  factory _$InteractionLetterOptionCopyWith(_InteractionLetterOption value, $Res Function(_InteractionLetterOption) _then) = __$InteractionLetterOptionCopyWithImpl;
@override @useResult
$Res call({
 int id, String text, String? soundAudioUrl
});




}
/// @nodoc
class __$InteractionLetterOptionCopyWithImpl<$Res>
    implements _$InteractionLetterOptionCopyWith<$Res> {
  __$InteractionLetterOptionCopyWithImpl(this._self, this._then);

  final _InteractionLetterOption _self;
  final $Res Function(_InteractionLetterOption) _then;

/// Create a copy of InteractionLetterOption
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? text = null,Object? soundAudioUrl = freezed,}) {
  return _then(_InteractionLetterOption(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,soundAudioUrl: freezed == soundAudioUrl ? _self.soundAudioUrl : soundAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$InteractionLine {

 int get id; String get speaker; String get text; String? get audioUrl; String? get wordTimings;
/// Create a copy of InteractionLine
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InteractionLineCopyWith<InteractionLine> get copyWith => _$InteractionLineCopyWithImpl<InteractionLine>(this as InteractionLine, _$identity);

  /// Serializes this InteractionLine to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InteractionLine;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InteractionLine&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.speaker, _this.speaker) || other.speaker == _this.speaker)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.audioUrl, _this.audioUrl) || other.audioUrl == _this.audioUrl)&&(identical(other.wordTimings, _this.wordTimings) || other.wordTimings == _this.wordTimings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InteractionLine;
  return Object.hash(runtimeType,_this.id,_this.speaker,_this.text,_this.audioUrl,_this.wordTimings);
}

@override
String toString() {
  final _this = this as InteractionLine;
  return 'InteractionLine(id: ${_this.id}, speaker: ${_this.speaker}, text: ${_this.text}, audioUrl: ${_this.audioUrl}, wordTimings: ${_this.wordTimings})';
}


}

/// @nodoc
abstract mixin class $InteractionLineCopyWith<$Res>  {
  factory $InteractionLineCopyWith(InteractionLine value, $Res Function(InteractionLine) _then) = _$InteractionLineCopyWithImpl;
@useResult
$Res call({
 int id, String speaker, String text, String? audioUrl, String? wordTimings
});




}
/// @nodoc
class _$InteractionLineCopyWithImpl<$Res>
    implements $InteractionLineCopyWith<$Res> {
  _$InteractionLineCopyWithImpl(this._self, this._then);

  final InteractionLine _self;
  final $Res Function(InteractionLine) _then;

/// Create a copy of InteractionLine
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? speaker = null,Object? text = null,Object? audioUrl = freezed,Object? wordTimings = freezed,}) {
  return _then(InteractionLine(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,speaker: null == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,wordTimings: freezed == wordTimings ? _self.wordTimings : wordTimings // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [InteractionLine].
extension InteractionLinePatterns on InteractionLine {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InteractionLine value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InteractionLine() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InteractionLine value)  $default,){
final _that = this;
switch (_that) {
case _InteractionLine():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InteractionLine value)?  $default,){
final _that = this;
switch (_that) {
case _InteractionLine() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String speaker,  String text,  String? audioUrl,  String? wordTimings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InteractionLine() when $default != null:
return $default(_that.id,_that.speaker,_that.text,_that.audioUrl,_that.wordTimings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String speaker,  String text,  String? audioUrl,  String? wordTimings)  $default,) {final _that = this;
switch (_that) {
case _InteractionLine():
return $default(_that.id,_that.speaker,_that.text,_that.audioUrl,_that.wordTimings);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String speaker,  String text,  String? audioUrl,  String? wordTimings)?  $default,) {final _that = this;
switch (_that) {
case _InteractionLine() when $default != null:
return $default(_that.id,_that.speaker,_that.text,_that.audioUrl,_that.wordTimings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InteractionLine implements InteractionLine {
  const _InteractionLine({required this.id, this.speaker = '', this.text = '', this.audioUrl, this.wordTimings});
  factory _InteractionLine.fromJson(Map<String, dynamic> json) => _$InteractionLineFromJson(json);

@override final  int id;
@override@JsonKey() final  String speaker;
@override@JsonKey() final  String text;
@override final  String? audioUrl;
@override final  String? wordTimings;

/// Create a copy of InteractionLine
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InteractionLineCopyWith<_InteractionLine> get copyWith => __$InteractionLineCopyWithImpl<_InteractionLine>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InteractionLineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InteractionLine&&(identical(other.id, id) || other.id == id)&&(identical(other.speaker, speaker) || other.speaker == speaker)&&(identical(other.text, text) || other.text == text)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl)&&(identical(other.wordTimings, wordTimings) || other.wordTimings == wordTimings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,speaker,text,audioUrl,wordTimings);
}

@override
String toString() {
    return 'InteractionLine(id: $id, speaker: $speaker, text: $text, audioUrl: $audioUrl, wordTimings: $wordTimings)';
}


}

/// @nodoc
abstract mixin class _$InteractionLineCopyWith<$Res> implements $InteractionLineCopyWith<$Res> {
  factory _$InteractionLineCopyWith(_InteractionLine value, $Res Function(_InteractionLine) _then) = __$InteractionLineCopyWithImpl;
@override @useResult
$Res call({
 int id, String speaker, String text, String? audioUrl, String? wordTimings
});




}
/// @nodoc
class __$InteractionLineCopyWithImpl<$Res>
    implements _$InteractionLineCopyWith<$Res> {
  __$InteractionLineCopyWithImpl(this._self, this._then);

  final _InteractionLine _self;
  final $Res Function(_InteractionLine) _then;

/// Create a copy of InteractionLine
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? speaker = null,Object? text = null,Object? audioUrl = freezed,Object? wordTimings = freezed,}) {
  return _then(_InteractionLine(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,speaker: null == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,wordTimings: freezed == wordTimings ? _self.wordTimings : wordTimings // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$InteractionVerdict {

 String get code; String get label;
/// Create a copy of InteractionVerdict
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InteractionVerdictCopyWith<InteractionVerdict> get copyWith => _$InteractionVerdictCopyWithImpl<InteractionVerdict>(this as InteractionVerdict, _$identity);

  /// Serializes this InteractionVerdict to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InteractionVerdict;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InteractionVerdict&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.label, _this.label) || other.label == _this.label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InteractionVerdict;
  return Object.hash(runtimeType,_this.code,_this.label);
}

@override
String toString() {
  final _this = this as InteractionVerdict;
  return 'InteractionVerdict(code: ${_this.code}, label: ${_this.label})';
}


}

/// @nodoc
abstract mixin class $InteractionVerdictCopyWith<$Res>  {
  factory $InteractionVerdictCopyWith(InteractionVerdict value, $Res Function(InteractionVerdict) _then) = _$InteractionVerdictCopyWithImpl;
@useResult
$Res call({
 String code, String label
});




}
/// @nodoc
class _$InteractionVerdictCopyWithImpl<$Res>
    implements $InteractionVerdictCopyWith<$Res> {
  _$InteractionVerdictCopyWithImpl(this._self, this._then);

  final InteractionVerdict _self;
  final $Res Function(InteractionVerdict) _then;

/// Create a copy of InteractionVerdict
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? label = null,}) {
  return _then(InteractionVerdict(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InteractionVerdict].
extension InteractionVerdictPatterns on InteractionVerdict {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InteractionVerdict value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InteractionVerdict() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InteractionVerdict value)  $default,){
final _that = this;
switch (_that) {
case _InteractionVerdict():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InteractionVerdict value)?  $default,){
final _that = this;
switch (_that) {
case _InteractionVerdict() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String label)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InteractionVerdict() when $default != null:
return $default(_that.code,_that.label);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String label)  $default,) {final _that = this;
switch (_that) {
case _InteractionVerdict():
return $default(_that.code,_that.label);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String label)?  $default,) {final _that = this;
switch (_that) {
case _InteractionVerdict() when $default != null:
return $default(_that.code,_that.label);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InteractionVerdict implements InteractionVerdict {
  const _InteractionVerdict({this.code = '', this.label = ''});
  factory _InteractionVerdict.fromJson(Map<String, dynamic> json) => _$InteractionVerdictFromJson(json);

@override@JsonKey() final  String code;
@override@JsonKey() final  String label;

/// Create a copy of InteractionVerdict
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InteractionVerdictCopyWith<_InteractionVerdict> get copyWith => __$InteractionVerdictCopyWithImpl<_InteractionVerdict>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InteractionVerdictToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InteractionVerdict&&(identical(other.code, code) || other.code == code)&&(identical(other.label, label) || other.label == label));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,code,label);
}

@override
String toString() {
    return 'InteractionVerdict(code: $code, label: $label)';
}


}

/// @nodoc
abstract mixin class _$InteractionVerdictCopyWith<$Res> implements $InteractionVerdictCopyWith<$Res> {
  factory _$InteractionVerdictCopyWith(_InteractionVerdict value, $Res Function(_InteractionVerdict) _then) = __$InteractionVerdictCopyWithImpl;
@override @useResult
$Res call({
 String code, String label
});




}
/// @nodoc
class __$InteractionVerdictCopyWithImpl<$Res>
    implements _$InteractionVerdictCopyWith<$Res> {
  __$InteractionVerdictCopyWithImpl(this._self, this._then);

  final _InteractionVerdict _self;
  final $Res Function(_InteractionVerdict) _then;

/// Create a copy of InteractionVerdict
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? label = null,}) {
  return _then(_InteractionVerdict(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$InteractionRetoldSentence {

 int get index; String get text;
/// Create a copy of InteractionRetoldSentence
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InteractionRetoldSentenceCopyWith<InteractionRetoldSentence> get copyWith => _$InteractionRetoldSentenceCopyWithImpl<InteractionRetoldSentence>(this as InteractionRetoldSentence, _$identity);

  /// Serializes this InteractionRetoldSentence to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InteractionRetoldSentence;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InteractionRetoldSentence&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.text, _this.text) || other.text == _this.text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InteractionRetoldSentence;
  return Object.hash(runtimeType,_this.index,_this.text);
}

@override
String toString() {
  final _this = this as InteractionRetoldSentence;
  return 'InteractionRetoldSentence(index: ${_this.index}, text: ${_this.text})';
}


}

/// @nodoc
abstract mixin class $InteractionRetoldSentenceCopyWith<$Res>  {
  factory $InteractionRetoldSentenceCopyWith(InteractionRetoldSentence value, $Res Function(InteractionRetoldSentence) _then) = _$InteractionRetoldSentenceCopyWithImpl;
@useResult
$Res call({
 int index, String text
});




}
/// @nodoc
class _$InteractionRetoldSentenceCopyWithImpl<$Res>
    implements $InteractionRetoldSentenceCopyWith<$Res> {
  _$InteractionRetoldSentenceCopyWithImpl(this._self, this._then);

  final InteractionRetoldSentence _self;
  final $Res Function(InteractionRetoldSentence) _then;

/// Create a copy of InteractionRetoldSentence
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? text = null,}) {
  return _then(InteractionRetoldSentence(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [InteractionRetoldSentence].
extension InteractionRetoldSentencePatterns on InteractionRetoldSentence {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InteractionRetoldSentence value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InteractionRetoldSentence() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InteractionRetoldSentence value)  $default,){
final _that = this;
switch (_that) {
case _InteractionRetoldSentence():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InteractionRetoldSentence value)?  $default,){
final _that = this;
switch (_that) {
case _InteractionRetoldSentence() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int index,  String text)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InteractionRetoldSentence() when $default != null:
return $default(_that.index,_that.text);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int index,  String text)  $default,) {final _that = this;
switch (_that) {
case _InteractionRetoldSentence():
return $default(_that.index,_that.text);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int index,  String text)?  $default,) {final _that = this;
switch (_that) {
case _InteractionRetoldSentence() when $default != null:
return $default(_that.index,_that.text);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InteractionRetoldSentence implements InteractionRetoldSentence {
  const _InteractionRetoldSentence({required this.index, this.text = ''});
  factory _InteractionRetoldSentence.fromJson(Map<String, dynamic> json) => _$InteractionRetoldSentenceFromJson(json);

@override final  int index;
@override@JsonKey() final  String text;

/// Create a copy of InteractionRetoldSentence
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InteractionRetoldSentenceCopyWith<_InteractionRetoldSentence> get copyWith => __$InteractionRetoldSentenceCopyWithImpl<_InteractionRetoldSentence>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InteractionRetoldSentenceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InteractionRetoldSentence&&(identical(other.index, index) || other.index == index)&&(identical(other.text, text) || other.text == text));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,index,text);
}

@override
String toString() {
    return 'InteractionRetoldSentence(index: $index, text: $text)';
}


}

/// @nodoc
abstract mixin class _$InteractionRetoldSentenceCopyWith<$Res> implements $InteractionRetoldSentenceCopyWith<$Res> {
  factory _$InteractionRetoldSentenceCopyWith(_InteractionRetoldSentence value, $Res Function(_InteractionRetoldSentence) _then) = __$InteractionRetoldSentenceCopyWithImpl;
@override @useResult
$Res call({
 int index, String text
});




}
/// @nodoc
class __$InteractionRetoldSentenceCopyWithImpl<$Res>
    implements _$InteractionRetoldSentenceCopyWith<$Res> {
  __$InteractionRetoldSentenceCopyWithImpl(this._self, this._then);

  final _InteractionRetoldSentence _self;
  final $Res Function(_InteractionRetoldSentence) _then;

/// Create a copy of InteractionRetoldSentence
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? text = null,}) {
  return _then(_InteractionRetoldSentence(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$InteractionMapEdge {

 int get index; int get fromNodeId; int get toNodeId;
/// Create a copy of InteractionMapEdge
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$InteractionMapEdgeCopyWith<InteractionMapEdge> get copyWith => _$InteractionMapEdgeCopyWithImpl<InteractionMapEdge>(this as InteractionMapEdge, _$identity);

  /// Serializes this InteractionMapEdge to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as InteractionMapEdge;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is InteractionMapEdge&&(identical(other.index, _this.index) || other.index == _this.index)&&(identical(other.fromNodeId, _this.fromNodeId) || other.fromNodeId == _this.fromNodeId)&&(identical(other.toNodeId, _this.toNodeId) || other.toNodeId == _this.toNodeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as InteractionMapEdge;
  return Object.hash(runtimeType,_this.index,_this.fromNodeId,_this.toNodeId);
}

@override
String toString() {
  final _this = this as InteractionMapEdge;
  return 'InteractionMapEdge(index: ${_this.index}, fromNodeId: ${_this.fromNodeId}, toNodeId: ${_this.toNodeId})';
}


}

/// @nodoc
abstract mixin class $InteractionMapEdgeCopyWith<$Res>  {
  factory $InteractionMapEdgeCopyWith(InteractionMapEdge value, $Res Function(InteractionMapEdge) _then) = _$InteractionMapEdgeCopyWithImpl;
@useResult
$Res call({
 int index, int fromNodeId, int toNodeId
});




}
/// @nodoc
class _$InteractionMapEdgeCopyWithImpl<$Res>
    implements $InteractionMapEdgeCopyWith<$Res> {
  _$InteractionMapEdgeCopyWithImpl(this._self, this._then);

  final InteractionMapEdge _self;
  final $Res Function(InteractionMapEdge) _then;

/// Create a copy of InteractionMapEdge
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? index = null,Object? fromNodeId = null,Object? toNodeId = null,}) {
  return _then(InteractionMapEdge(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,fromNodeId: null == fromNodeId ? _self.fromNodeId : fromNodeId // ignore: cast_nullable_to_non_nullable
as int,toNodeId: null == toNodeId ? _self.toNodeId : toNodeId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [InteractionMapEdge].
extension InteractionMapEdgePatterns on InteractionMapEdge {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _InteractionMapEdge value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _InteractionMapEdge() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _InteractionMapEdge value)  $default,){
final _that = this;
switch (_that) {
case _InteractionMapEdge():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _InteractionMapEdge value)?  $default,){
final _that = this;
switch (_that) {
case _InteractionMapEdge() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int index,  int fromNodeId,  int toNodeId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _InteractionMapEdge() when $default != null:
return $default(_that.index,_that.fromNodeId,_that.toNodeId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int index,  int fromNodeId,  int toNodeId)  $default,) {final _that = this;
switch (_that) {
case _InteractionMapEdge():
return $default(_that.index,_that.fromNodeId,_that.toNodeId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int index,  int fromNodeId,  int toNodeId)?  $default,) {final _that = this;
switch (_that) {
case _InteractionMapEdge() when $default != null:
return $default(_that.index,_that.fromNodeId,_that.toNodeId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _InteractionMapEdge implements InteractionMapEdge {
  const _InteractionMapEdge({required this.index, required this.fromNodeId, required this.toNodeId});
  factory _InteractionMapEdge.fromJson(Map<String, dynamic> json) => _$InteractionMapEdgeFromJson(json);

@override final  int index;
@override final  int fromNodeId;
@override final  int toNodeId;

/// Create a copy of InteractionMapEdge
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$InteractionMapEdgeCopyWith<_InteractionMapEdge> get copyWith => __$InteractionMapEdgeCopyWithImpl<_InteractionMapEdge>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$InteractionMapEdgeToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _InteractionMapEdge&&(identical(other.index, index) || other.index == index)&&(identical(other.fromNodeId, fromNodeId) || other.fromNodeId == fromNodeId)&&(identical(other.toNodeId, toNodeId) || other.toNodeId == toNodeId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,index,fromNodeId,toNodeId);
}

@override
String toString() {
    return 'InteractionMapEdge(index: $index, fromNodeId: $fromNodeId, toNodeId: $toNodeId)';
}


}

/// @nodoc
abstract mixin class _$InteractionMapEdgeCopyWith<$Res> implements $InteractionMapEdgeCopyWith<$Res> {
  factory _$InteractionMapEdgeCopyWith(_InteractionMapEdge value, $Res Function(_InteractionMapEdge) _then) = __$InteractionMapEdgeCopyWithImpl;
@override @useResult
$Res call({
 int index, int fromNodeId, int toNodeId
});




}
/// @nodoc
class __$InteractionMapEdgeCopyWithImpl<$Res>
    implements _$InteractionMapEdgeCopyWith<$Res> {
  __$InteractionMapEdgeCopyWithImpl(this._self, this._then);

  final _InteractionMapEdge _self;
  final $Res Function(_InteractionMapEdge) _then;

/// Create a copy of InteractionMapEdge
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? index = null,Object? fromNodeId = null,Object? toNodeId = null,}) {
  return _then(_InteractionMapEdge(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,fromNodeId: null == fromNodeId ? _self.fromNodeId : fromNodeId // ignore: cast_nullable_to_non_nullable
as int,toNodeId: null == toNodeId ? _self.toNodeId : toNodeId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ReadingInteraction {

 int get id; String get type; String? get kind; String? get prompt; String? get instruction; int? get targetAge; int get maxChoices; bool get graded; int? get maxVoiceRetries; String? get characterName; String? get characterImageUrl; String? get modelSentence; String? get modelAudioUrl; String? get maskedSentence; String? get hint; String? get waitFeedback; int? get revealSceneIndex; Map<String, String> get audioUrls; Map<String, String> get audioWordTimings; List<InteractionOption> get options; String? get maskedName; List<String?>? get nameUnits; List<InteractionLetterOption>? get letterOptions; String? get speakerLine; List<InteractionSpeaker>? get speakers; String? get searchImageUrl; String? get searchTarget; List<InteractionCard>? get statements; List<InteractionActionItem>? get actionItems; InteractionActionItem? get actionTarget; List<InteractionCard>? get wordCards; int? get slotCount; List<String>? get characters; List<InteractionLine>? get lines; String? get passage; List<InteractionCard>? get effects; List<InteractionCard>? get causes; String? get sceneImageUrl; String? get situation; List<InteractionVerdict>? get verdicts; List<InteractionOption>? get reasons; List<InteractionRetoldSentence>? get retoldSentences; List<InteractionActionItem>? get nodes; List<InteractionMapEdge>? get edges; List<InteractionOption>? get cards; List<InteractionOption>? get editSentences; int? get keepLimit; String? get question; List<InteractionOption>? get outcomes; bool get allowsFreeAnswer; int? get freeAnswerMaxLength;
/// Create a copy of ReadingInteraction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ReadingInteractionCopyWith<ReadingInteraction> get copyWith => _$ReadingInteractionCopyWithImpl<ReadingInteraction>(this as ReadingInteraction, _$identity);

  /// Serializes this ReadingInteraction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ReadingInteraction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ReadingInteraction&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.kind, _this.kind) || other.kind == _this.kind)&&(identical(other.prompt, _this.prompt) || other.prompt == _this.prompt)&&(identical(other.instruction, _this.instruction) || other.instruction == _this.instruction)&&(identical(other.targetAge, _this.targetAge) || other.targetAge == _this.targetAge)&&(identical(other.maxChoices, _this.maxChoices) || other.maxChoices == _this.maxChoices)&&(identical(other.graded, _this.graded) || other.graded == _this.graded)&&(identical(other.maxVoiceRetries, _this.maxVoiceRetries) || other.maxVoiceRetries == _this.maxVoiceRetries)&&(identical(other.characterName, _this.characterName) || other.characterName == _this.characterName)&&(identical(other.characterImageUrl, _this.characterImageUrl) || other.characterImageUrl == _this.characterImageUrl)&&(identical(other.modelSentence, _this.modelSentence) || other.modelSentence == _this.modelSentence)&&(identical(other.modelAudioUrl, _this.modelAudioUrl) || other.modelAudioUrl == _this.modelAudioUrl)&&(identical(other.maskedSentence, _this.maskedSentence) || other.maskedSentence == _this.maskedSentence)&&(identical(other.hint, _this.hint) || other.hint == _this.hint)&&(identical(other.waitFeedback, _this.waitFeedback) || other.waitFeedback == _this.waitFeedback)&&(identical(other.revealSceneIndex, _this.revealSceneIndex) || other.revealSceneIndex == _this.revealSceneIndex)&&const DeepCollectionEquality().equals(other.audioUrls, _this.audioUrls)&&const DeepCollectionEquality().equals(other.audioWordTimings, _this.audioWordTimings)&&const DeepCollectionEquality().equals(other.options, _this.options)&&(identical(other.maskedName, _this.maskedName) || other.maskedName == _this.maskedName)&&const DeepCollectionEquality().equals(other.nameUnits, _this.nameUnits)&&const DeepCollectionEquality().equals(other.letterOptions, _this.letterOptions)&&(identical(other.speakerLine, _this.speakerLine) || other.speakerLine == _this.speakerLine)&&const DeepCollectionEquality().equals(other.speakers, _this.speakers)&&(identical(other.searchImageUrl, _this.searchImageUrl) || other.searchImageUrl == _this.searchImageUrl)&&(identical(other.searchTarget, _this.searchTarget) || other.searchTarget == _this.searchTarget)&&const DeepCollectionEquality().equals(other.statements, _this.statements)&&const DeepCollectionEquality().equals(other.actionItems, _this.actionItems)&&(identical(other.actionTarget, _this.actionTarget) || other.actionTarget == _this.actionTarget)&&const DeepCollectionEquality().equals(other.wordCards, _this.wordCards)&&(identical(other.slotCount, _this.slotCount) || other.slotCount == _this.slotCount)&&const DeepCollectionEquality().equals(other.characters, _this.characters)&&const DeepCollectionEquality().equals(other.lines, _this.lines)&&(identical(other.passage, _this.passage) || other.passage == _this.passage)&&const DeepCollectionEquality().equals(other.effects, _this.effects)&&const DeepCollectionEquality().equals(other.causes, _this.causes)&&(identical(other.sceneImageUrl, _this.sceneImageUrl) || other.sceneImageUrl == _this.sceneImageUrl)&&(identical(other.situation, _this.situation) || other.situation == _this.situation)&&const DeepCollectionEquality().equals(other.verdicts, _this.verdicts)&&const DeepCollectionEquality().equals(other.reasons, _this.reasons)&&const DeepCollectionEquality().equals(other.retoldSentences, _this.retoldSentences)&&const DeepCollectionEquality().equals(other.nodes, _this.nodes)&&const DeepCollectionEquality().equals(other.edges, _this.edges)&&const DeepCollectionEquality().equals(other.cards, _this.cards)&&const DeepCollectionEquality().equals(other.editSentences, _this.editSentences)&&(identical(other.keepLimit, _this.keepLimit) || other.keepLimit == _this.keepLimit)&&(identical(other.question, _this.question) || other.question == _this.question)&&const DeepCollectionEquality().equals(other.outcomes, _this.outcomes)&&(identical(other.allowsFreeAnswer, _this.allowsFreeAnswer) || other.allowsFreeAnswer == _this.allowsFreeAnswer)&&(identical(other.freeAnswerMaxLength, _this.freeAnswerMaxLength) || other.freeAnswerMaxLength == _this.freeAnswerMaxLength));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ReadingInteraction;
  return Object.hashAll([runtimeType,_this.id,_this.type,_this.kind,_this.prompt,_this.instruction,_this.targetAge,_this.maxChoices,_this.graded,_this.maxVoiceRetries,_this.characterName,_this.characterImageUrl,_this.modelSentence,_this.modelAudioUrl,_this.maskedSentence,_this.hint,_this.waitFeedback,_this.revealSceneIndex,const DeepCollectionEquality().hash(_this.audioUrls),const DeepCollectionEquality().hash(_this.audioWordTimings),const DeepCollectionEquality().hash(_this.options),_this.maskedName,const DeepCollectionEquality().hash(_this.nameUnits),const DeepCollectionEquality().hash(_this.letterOptions),_this.speakerLine,const DeepCollectionEquality().hash(_this.speakers),_this.searchImageUrl,_this.searchTarget,const DeepCollectionEquality().hash(_this.statements),const DeepCollectionEquality().hash(_this.actionItems),_this.actionTarget,const DeepCollectionEquality().hash(_this.wordCards),_this.slotCount,const DeepCollectionEquality().hash(_this.characters),const DeepCollectionEquality().hash(_this.lines),_this.passage,const DeepCollectionEquality().hash(_this.effects),const DeepCollectionEquality().hash(_this.causes),_this.sceneImageUrl,_this.situation,const DeepCollectionEquality().hash(_this.verdicts),const DeepCollectionEquality().hash(_this.reasons),const DeepCollectionEquality().hash(_this.retoldSentences),const DeepCollectionEquality().hash(_this.nodes),const DeepCollectionEquality().hash(_this.edges),const DeepCollectionEquality().hash(_this.cards),const DeepCollectionEquality().hash(_this.editSentences),_this.keepLimit,_this.question,const DeepCollectionEquality().hash(_this.outcomes),_this.allowsFreeAnswer,_this.freeAnswerMaxLength]);
}

@override
String toString() {
  final _this = this as ReadingInteraction;
  return 'ReadingInteraction(id: ${_this.id}, type: ${_this.type}, kind: ${_this.kind}, prompt: ${_this.prompt}, instruction: ${_this.instruction}, targetAge: ${_this.targetAge}, maxChoices: ${_this.maxChoices}, graded: ${_this.graded}, maxVoiceRetries: ${_this.maxVoiceRetries}, characterName: ${_this.characterName}, characterImageUrl: ${_this.characterImageUrl}, modelSentence: ${_this.modelSentence}, modelAudioUrl: ${_this.modelAudioUrl}, maskedSentence: ${_this.maskedSentence}, hint: ${_this.hint}, waitFeedback: ${_this.waitFeedback}, revealSceneIndex: ${_this.revealSceneIndex}, audioUrls: ${_this.audioUrls}, audioWordTimings: ${_this.audioWordTimings}, options: ${_this.options}, maskedName: ${_this.maskedName}, nameUnits: ${_this.nameUnits}, letterOptions: ${_this.letterOptions}, speakerLine: ${_this.speakerLine}, speakers: ${_this.speakers}, searchImageUrl: ${_this.searchImageUrl}, searchTarget: ${_this.searchTarget}, statements: ${_this.statements}, actionItems: ${_this.actionItems}, actionTarget: ${_this.actionTarget}, wordCards: ${_this.wordCards}, slotCount: ${_this.slotCount}, characters: ${_this.characters}, lines: ${_this.lines}, passage: ${_this.passage}, effects: ${_this.effects}, causes: ${_this.causes}, sceneImageUrl: ${_this.sceneImageUrl}, situation: ${_this.situation}, verdicts: ${_this.verdicts}, reasons: ${_this.reasons}, retoldSentences: ${_this.retoldSentences}, nodes: ${_this.nodes}, edges: ${_this.edges}, cards: ${_this.cards}, editSentences: ${_this.editSentences}, keepLimit: ${_this.keepLimit}, question: ${_this.question}, outcomes: ${_this.outcomes}, allowsFreeAnswer: ${_this.allowsFreeAnswer}, freeAnswerMaxLength: ${_this.freeAnswerMaxLength})';
}


}

/// @nodoc
abstract mixin class $ReadingInteractionCopyWith<$Res>  {
  factory $ReadingInteractionCopyWith(ReadingInteraction value, $Res Function(ReadingInteraction) _then) = _$ReadingInteractionCopyWithImpl;
@useResult
$Res call({
 int id, String type, String? kind, String? prompt, String? instruction, int? targetAge, int maxChoices, bool graded, int? maxVoiceRetries, String? characterName, String? characterImageUrl, String? modelSentence, String? modelAudioUrl, String? maskedSentence, String? hint, String? waitFeedback, int? revealSceneIndex, Map<String, String> audioUrls, Map<String, String> audioWordTimings, List<InteractionOption> options, String? maskedName, List<String?>? nameUnits, List<InteractionLetterOption>? letterOptions, String? speakerLine, List<InteractionSpeaker>? speakers, String? searchImageUrl, String? searchTarget, List<InteractionCard>? statements, List<InteractionActionItem>? actionItems, InteractionActionItem? actionTarget, List<InteractionCard>? wordCards, int? slotCount, List<String>? characters, List<InteractionLine>? lines, String? passage, List<InteractionCard>? effects, List<InteractionCard>? causes, String? sceneImageUrl, String? situation, List<InteractionVerdict>? verdicts, List<InteractionOption>? reasons, List<InteractionRetoldSentence>? retoldSentences, List<InteractionActionItem>? nodes, List<InteractionMapEdge>? edges, List<InteractionOption>? cards, List<InteractionOption>? editSentences, int? keepLimit, String? question, List<InteractionOption>? outcomes, bool allowsFreeAnswer, int? freeAnswerMaxLength
});


$InteractionActionItemCopyWith<$Res>? get actionTarget;

}
/// @nodoc
class _$ReadingInteractionCopyWithImpl<$Res>
    implements $ReadingInteractionCopyWith<$Res> {
  _$ReadingInteractionCopyWithImpl(this._self, this._then);

  final ReadingInteraction _self;
  final $Res Function(ReadingInteraction) _then;

/// Create a copy of ReadingInteraction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? kind = freezed,Object? prompt = freezed,Object? instruction = freezed,Object? targetAge = freezed,Object? maxChoices = null,Object? graded = null,Object? maxVoiceRetries = freezed,Object? characterName = freezed,Object? characterImageUrl = freezed,Object? modelSentence = freezed,Object? modelAudioUrl = freezed,Object? maskedSentence = freezed,Object? hint = freezed,Object? waitFeedback = freezed,Object? revealSceneIndex = freezed,Object? audioUrls = null,Object? audioWordTimings = null,Object? options = null,Object? maskedName = freezed,Object? nameUnits = freezed,Object? letterOptions = freezed,Object? speakerLine = freezed,Object? speakers = freezed,Object? searchImageUrl = freezed,Object? searchTarget = freezed,Object? statements = freezed,Object? actionItems = freezed,Object? actionTarget = freezed,Object? wordCards = freezed,Object? slotCount = freezed,Object? characters = freezed,Object? lines = freezed,Object? passage = freezed,Object? effects = freezed,Object? causes = freezed,Object? sceneImageUrl = freezed,Object? situation = freezed,Object? verdicts = freezed,Object? reasons = freezed,Object? retoldSentences = freezed,Object? nodes = freezed,Object? edges = freezed,Object? cards = freezed,Object? editSentences = freezed,Object? keepLimit = freezed,Object? question = freezed,Object? outcomes = freezed,Object? allowsFreeAnswer = null,Object? freeAnswerMaxLength = freezed,}) {
  return _then(ReadingInteraction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,prompt: freezed == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String?,instruction: freezed == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String?,targetAge: freezed == targetAge ? _self.targetAge : targetAge // ignore: cast_nullable_to_non_nullable
as int?,maxChoices: null == maxChoices ? _self.maxChoices : maxChoices // ignore: cast_nullable_to_non_nullable
as int,graded: null == graded ? _self.graded : graded // ignore: cast_nullable_to_non_nullable
as bool,maxVoiceRetries: freezed == maxVoiceRetries ? _self.maxVoiceRetries : maxVoiceRetries // ignore: cast_nullable_to_non_nullable
as int?,characterName: freezed == characterName ? _self.characterName : characterName // ignore: cast_nullable_to_non_nullable
as String?,characterImageUrl: freezed == characterImageUrl ? _self.characterImageUrl : characterImageUrl // ignore: cast_nullable_to_non_nullable
as String?,modelSentence: freezed == modelSentence ? _self.modelSentence : modelSentence // ignore: cast_nullable_to_non_nullable
as String?,modelAudioUrl: freezed == modelAudioUrl ? _self.modelAudioUrl : modelAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,maskedSentence: freezed == maskedSentence ? _self.maskedSentence : maskedSentence // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,waitFeedback: freezed == waitFeedback ? _self.waitFeedback : waitFeedback // ignore: cast_nullable_to_non_nullable
as String?,revealSceneIndex: freezed == revealSceneIndex ? _self.revealSceneIndex : revealSceneIndex // ignore: cast_nullable_to_non_nullable
as int?,audioUrls: null == audioUrls ? _self.audioUrls : audioUrls // ignore: cast_nullable_to_non_nullable
as Map<String, String>,audioWordTimings: null == audioWordTimings ? _self.audioWordTimings : audioWordTimings // ignore: cast_nullable_to_non_nullable
as Map<String, String>,options: null == options ? _self.options : options // ignore: cast_nullable_to_non_nullable
as List<InteractionOption>,maskedName: freezed == maskedName ? _self.maskedName : maskedName // ignore: cast_nullable_to_non_nullable
as String?,nameUnits: freezed == nameUnits ? _self.nameUnits : nameUnits // ignore: cast_nullable_to_non_nullable
as List<String?>?,letterOptions: freezed == letterOptions ? _self.letterOptions : letterOptions // ignore: cast_nullable_to_non_nullable
as List<InteractionLetterOption>?,speakerLine: freezed == speakerLine ? _self.speakerLine : speakerLine // ignore: cast_nullable_to_non_nullable
as String?,speakers: freezed == speakers ? _self.speakers : speakers // ignore: cast_nullable_to_non_nullable
as List<InteractionSpeaker>?,searchImageUrl: freezed == searchImageUrl ? _self.searchImageUrl : searchImageUrl // ignore: cast_nullable_to_non_nullable
as String?,searchTarget: freezed == searchTarget ? _self.searchTarget : searchTarget // ignore: cast_nullable_to_non_nullable
as String?,statements: freezed == statements ? _self.statements : statements // ignore: cast_nullable_to_non_nullable
as List<InteractionCard>?,actionItems: freezed == actionItems ? _self.actionItems : actionItems // ignore: cast_nullable_to_non_nullable
as List<InteractionActionItem>?,actionTarget: freezed == actionTarget ? _self.actionTarget : actionTarget // ignore: cast_nullable_to_non_nullable
as InteractionActionItem?,wordCards: freezed == wordCards ? _self.wordCards : wordCards // ignore: cast_nullable_to_non_nullable
as List<InteractionCard>?,slotCount: freezed == slotCount ? _self.slotCount : slotCount // ignore: cast_nullable_to_non_nullable
as int?,characters: freezed == characters ? _self.characters : characters // ignore: cast_nullable_to_non_nullable
as List<String>?,lines: freezed == lines ? _self.lines : lines // ignore: cast_nullable_to_non_nullable
as List<InteractionLine>?,passage: freezed == passage ? _self.passage : passage // ignore: cast_nullable_to_non_nullable
as String?,effects: freezed == effects ? _self.effects : effects // ignore: cast_nullable_to_non_nullable
as List<InteractionCard>?,causes: freezed == causes ? _self.causes : causes // ignore: cast_nullable_to_non_nullable
as List<InteractionCard>?,sceneImageUrl: freezed == sceneImageUrl ? _self.sceneImageUrl : sceneImageUrl // ignore: cast_nullable_to_non_nullable
as String?,situation: freezed == situation ? _self.situation : situation // ignore: cast_nullable_to_non_nullable
as String?,verdicts: freezed == verdicts ? _self.verdicts : verdicts // ignore: cast_nullable_to_non_nullable
as List<InteractionVerdict>?,reasons: freezed == reasons ? _self.reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<InteractionOption>?,retoldSentences: freezed == retoldSentences ? _self.retoldSentences : retoldSentences // ignore: cast_nullable_to_non_nullable
as List<InteractionRetoldSentence>?,nodes: freezed == nodes ? _self.nodes : nodes // ignore: cast_nullable_to_non_nullable
as List<InteractionActionItem>?,edges: freezed == edges ? _self.edges : edges // ignore: cast_nullable_to_non_nullable
as List<InteractionMapEdge>?,cards: freezed == cards ? _self.cards : cards // ignore: cast_nullable_to_non_nullable
as List<InteractionOption>?,editSentences: freezed == editSentences ? _self.editSentences : editSentences // ignore: cast_nullable_to_non_nullable
as List<InteractionOption>?,keepLimit: freezed == keepLimit ? _self.keepLimit : keepLimit // ignore: cast_nullable_to_non_nullable
as int?,question: freezed == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String?,outcomes: freezed == outcomes ? _self.outcomes : outcomes // ignore: cast_nullable_to_non_nullable
as List<InteractionOption>?,allowsFreeAnswer: null == allowsFreeAnswer ? _self.allowsFreeAnswer : allowsFreeAnswer // ignore: cast_nullable_to_non_nullable
as bool,freeAnswerMaxLength: freezed == freeAnswerMaxLength ? _self.freeAnswerMaxLength : freeAnswerMaxLength // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ReadingInteraction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InteractionActionItemCopyWith<$Res>? get actionTarget {
    if (_self.actionTarget == null) {
    return null;
  }

  return $InteractionActionItemCopyWith<$Res>(_self.actionTarget!, (value) {
    return _then(_self.copyWith(actionTarget: value));
  });
}
}


/// Adds pattern-matching-related methods to [ReadingInteraction].
extension ReadingInteractionPatterns on ReadingInteraction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ReadingInteraction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ReadingInteraction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ReadingInteraction value)  $default,){
final _that = this;
switch (_that) {
case _ReadingInteraction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ReadingInteraction value)?  $default,){
final _that = this;
switch (_that) {
case _ReadingInteraction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String type,  String? kind,  String? prompt,  String? instruction,  int? targetAge,  int maxChoices,  bool graded,  int? maxVoiceRetries,  String? characterName,  String? characterImageUrl,  String? modelSentence,  String? modelAudioUrl,  String? maskedSentence,  String? hint,  String? waitFeedback,  int? revealSceneIndex,  Map<String, String> audioUrls,  Map<String, String> audioWordTimings,  List<InteractionOption> options,  String? maskedName,  List<String?>? nameUnits,  List<InteractionLetterOption>? letterOptions,  String? speakerLine,  List<InteractionSpeaker>? speakers,  String? searchImageUrl,  String? searchTarget,  List<InteractionCard>? statements,  List<InteractionActionItem>? actionItems,  InteractionActionItem? actionTarget,  List<InteractionCard>? wordCards,  int? slotCount,  List<String>? characters,  List<InteractionLine>? lines,  String? passage,  List<InteractionCard>? effects,  List<InteractionCard>? causes,  String? sceneImageUrl,  String? situation,  List<InteractionVerdict>? verdicts,  List<InteractionOption>? reasons,  List<InteractionRetoldSentence>? retoldSentences,  List<InteractionActionItem>? nodes,  List<InteractionMapEdge>? edges,  List<InteractionOption>? cards,  List<InteractionOption>? editSentences,  int? keepLimit,  String? question,  List<InteractionOption>? outcomes,  bool allowsFreeAnswer,  int? freeAnswerMaxLength)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ReadingInteraction() when $default != null:
return $default(_that.id,_that.type,_that.kind,_that.prompt,_that.instruction,_that.targetAge,_that.maxChoices,_that.graded,_that.maxVoiceRetries,_that.characterName,_that.characterImageUrl,_that.modelSentence,_that.modelAudioUrl,_that.maskedSentence,_that.hint,_that.waitFeedback,_that.revealSceneIndex,_that.audioUrls,_that.audioWordTimings,_that.options,_that.maskedName,_that.nameUnits,_that.letterOptions,_that.speakerLine,_that.speakers,_that.searchImageUrl,_that.searchTarget,_that.statements,_that.actionItems,_that.actionTarget,_that.wordCards,_that.slotCount,_that.characters,_that.lines,_that.passage,_that.effects,_that.causes,_that.sceneImageUrl,_that.situation,_that.verdicts,_that.reasons,_that.retoldSentences,_that.nodes,_that.edges,_that.cards,_that.editSentences,_that.keepLimit,_that.question,_that.outcomes,_that.allowsFreeAnswer,_that.freeAnswerMaxLength);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String type,  String? kind,  String? prompt,  String? instruction,  int? targetAge,  int maxChoices,  bool graded,  int? maxVoiceRetries,  String? characterName,  String? characterImageUrl,  String? modelSentence,  String? modelAudioUrl,  String? maskedSentence,  String? hint,  String? waitFeedback,  int? revealSceneIndex,  Map<String, String> audioUrls,  Map<String, String> audioWordTimings,  List<InteractionOption> options,  String? maskedName,  List<String?>? nameUnits,  List<InteractionLetterOption>? letterOptions,  String? speakerLine,  List<InteractionSpeaker>? speakers,  String? searchImageUrl,  String? searchTarget,  List<InteractionCard>? statements,  List<InteractionActionItem>? actionItems,  InteractionActionItem? actionTarget,  List<InteractionCard>? wordCards,  int? slotCount,  List<String>? characters,  List<InteractionLine>? lines,  String? passage,  List<InteractionCard>? effects,  List<InteractionCard>? causes,  String? sceneImageUrl,  String? situation,  List<InteractionVerdict>? verdicts,  List<InteractionOption>? reasons,  List<InteractionRetoldSentence>? retoldSentences,  List<InteractionActionItem>? nodes,  List<InteractionMapEdge>? edges,  List<InteractionOption>? cards,  List<InteractionOption>? editSentences,  int? keepLimit,  String? question,  List<InteractionOption>? outcomes,  bool allowsFreeAnswer,  int? freeAnswerMaxLength)  $default,) {final _that = this;
switch (_that) {
case _ReadingInteraction():
return $default(_that.id,_that.type,_that.kind,_that.prompt,_that.instruction,_that.targetAge,_that.maxChoices,_that.graded,_that.maxVoiceRetries,_that.characterName,_that.characterImageUrl,_that.modelSentence,_that.modelAudioUrl,_that.maskedSentence,_that.hint,_that.waitFeedback,_that.revealSceneIndex,_that.audioUrls,_that.audioWordTimings,_that.options,_that.maskedName,_that.nameUnits,_that.letterOptions,_that.speakerLine,_that.speakers,_that.searchImageUrl,_that.searchTarget,_that.statements,_that.actionItems,_that.actionTarget,_that.wordCards,_that.slotCount,_that.characters,_that.lines,_that.passage,_that.effects,_that.causes,_that.sceneImageUrl,_that.situation,_that.verdicts,_that.reasons,_that.retoldSentences,_that.nodes,_that.edges,_that.cards,_that.editSentences,_that.keepLimit,_that.question,_that.outcomes,_that.allowsFreeAnswer,_that.freeAnswerMaxLength);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String type,  String? kind,  String? prompt,  String? instruction,  int? targetAge,  int maxChoices,  bool graded,  int? maxVoiceRetries,  String? characterName,  String? characterImageUrl,  String? modelSentence,  String? modelAudioUrl,  String? maskedSentence,  String? hint,  String? waitFeedback,  int? revealSceneIndex,  Map<String, String> audioUrls,  Map<String, String> audioWordTimings,  List<InteractionOption> options,  String? maskedName,  List<String?>? nameUnits,  List<InteractionLetterOption>? letterOptions,  String? speakerLine,  List<InteractionSpeaker>? speakers,  String? searchImageUrl,  String? searchTarget,  List<InteractionCard>? statements,  List<InteractionActionItem>? actionItems,  InteractionActionItem? actionTarget,  List<InteractionCard>? wordCards,  int? slotCount,  List<String>? characters,  List<InteractionLine>? lines,  String? passage,  List<InteractionCard>? effects,  List<InteractionCard>? causes,  String? sceneImageUrl,  String? situation,  List<InteractionVerdict>? verdicts,  List<InteractionOption>? reasons,  List<InteractionRetoldSentence>? retoldSentences,  List<InteractionActionItem>? nodes,  List<InteractionMapEdge>? edges,  List<InteractionOption>? cards,  List<InteractionOption>? editSentences,  int? keepLimit,  String? question,  List<InteractionOption>? outcomes,  bool allowsFreeAnswer,  int? freeAnswerMaxLength)?  $default,) {final _that = this;
switch (_that) {
case _ReadingInteraction() when $default != null:
return $default(_that.id,_that.type,_that.kind,_that.prompt,_that.instruction,_that.targetAge,_that.maxChoices,_that.graded,_that.maxVoiceRetries,_that.characterName,_that.characterImageUrl,_that.modelSentence,_that.modelAudioUrl,_that.maskedSentence,_that.hint,_that.waitFeedback,_that.revealSceneIndex,_that.audioUrls,_that.audioWordTimings,_that.options,_that.maskedName,_that.nameUnits,_that.letterOptions,_that.speakerLine,_that.speakers,_that.searchImageUrl,_that.searchTarget,_that.statements,_that.actionItems,_that.actionTarget,_that.wordCards,_that.slotCount,_that.characters,_that.lines,_that.passage,_that.effects,_that.causes,_that.sceneImageUrl,_that.situation,_that.verdicts,_that.reasons,_that.retoldSentences,_that.nodes,_that.edges,_that.cards,_that.editSentences,_that.keepLimit,_that.question,_that.outcomes,_that.allowsFreeAnswer,_that.freeAnswerMaxLength);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ReadingInteraction implements ReadingInteraction {
  const _ReadingInteraction({required this.id, this.type = '', this.kind, this.prompt, this.instruction, this.targetAge, this.maxChoices = 1, this.graded = true, this.maxVoiceRetries, this.characterName, this.characterImageUrl, this.modelSentence, this.modelAudioUrl, this.maskedSentence, this.hint, this.waitFeedback, this.revealSceneIndex,  Map<String, String> audioUrls = const <String, String>{},  Map<String, String> audioWordTimings = const <String, String>{},  List<InteractionOption> options = const <InteractionOption>[], this.maskedName,  List<String?>? nameUnits,  List<InteractionLetterOption>? letterOptions, this.speakerLine,  List<InteractionSpeaker>? speakers, this.searchImageUrl, this.searchTarget,  List<InteractionCard>? statements,  List<InteractionActionItem>? actionItems, this.actionTarget,  List<InteractionCard>? wordCards, this.slotCount,  List<String>? characters,  List<InteractionLine>? lines, this.passage,  List<InteractionCard>? effects,  List<InteractionCard>? causes, this.sceneImageUrl, this.situation,  List<InteractionVerdict>? verdicts,  List<InteractionOption>? reasons,  List<InteractionRetoldSentence>? retoldSentences,  List<InteractionActionItem>? nodes,  List<InteractionMapEdge>? edges,  List<InteractionOption>? cards,  List<InteractionOption>? editSentences, this.keepLimit, this.question,  List<InteractionOption>? outcomes, this.allowsFreeAnswer = false, this.freeAnswerMaxLength}): _audioUrls = audioUrls,_audioWordTimings = audioWordTimings,_options = options,_nameUnits = nameUnits,_letterOptions = letterOptions,_speakers = speakers,_statements = statements,_actionItems = actionItems,_wordCards = wordCards,_characters = characters,_lines = lines,_effects = effects,_causes = causes,_verdicts = verdicts,_reasons = reasons,_retoldSentences = retoldSentences,_nodes = nodes,_edges = edges,_cards = cards,_editSentences = editSentences,_outcomes = outcomes;
  factory _ReadingInteraction.fromJson(Map<String, dynamic> json) => _$ReadingInteractionFromJson(json);

@override final  int id;
@override@JsonKey() final  String type;
@override final  String? kind;
@override final  String? prompt;
@override final  String? instruction;
@override final  int? targetAge;
@override@JsonKey() final  int maxChoices;
@override@JsonKey() final  bool graded;
@override final  int? maxVoiceRetries;
@override final  String? characterName;
@override final  String? characterImageUrl;
@override final  String? modelSentence;
@override final  String? modelAudioUrl;
@override final  String? maskedSentence;
@override final  String? hint;
@override final  String? waitFeedback;
@override final  int? revealSceneIndex;
 final  Map<String, String> _audioUrls;
@override@JsonKey() Map<String, String> get audioUrls {
  if (_audioUrls is EqualUnmodifiableMapView) return _audioUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_audioUrls);
}

 final  Map<String, String> _audioWordTimings;
@override@JsonKey() Map<String, String> get audioWordTimings {
  if (_audioWordTimings is EqualUnmodifiableMapView) return _audioWordTimings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_audioWordTimings);
}

 final  List<InteractionOption> _options;
@override@JsonKey() List<InteractionOption> get options {
  if (_options is EqualUnmodifiableListView) return _options;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_options);
}

@override final  String? maskedName;
 final  List<String?>? _nameUnits;
@override List<String?>? get nameUnits {
  final value = _nameUnits;
  if (value == null) return null;
  if (_nameUnits is EqualUnmodifiableListView) return _nameUnits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<InteractionLetterOption>? _letterOptions;
@override List<InteractionLetterOption>? get letterOptions {
  final value = _letterOptions;
  if (value == null) return null;
  if (_letterOptions is EqualUnmodifiableListView) return _letterOptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? speakerLine;
 final  List<InteractionSpeaker>? _speakers;
@override List<InteractionSpeaker>? get speakers {
  final value = _speakers;
  if (value == null) return null;
  if (_speakers is EqualUnmodifiableListView) return _speakers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? searchImageUrl;
@override final  String? searchTarget;
 final  List<InteractionCard>? _statements;
@override List<InteractionCard>? get statements {
  final value = _statements;
  if (value == null) return null;
  if (_statements is EqualUnmodifiableListView) return _statements;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<InteractionActionItem>? _actionItems;
@override List<InteractionActionItem>? get actionItems {
  final value = _actionItems;
  if (value == null) return null;
  if (_actionItems is EqualUnmodifiableListView) return _actionItems;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  InteractionActionItem? actionTarget;
 final  List<InteractionCard>? _wordCards;
@override List<InteractionCard>? get wordCards {
  final value = _wordCards;
  if (value == null) return null;
  if (_wordCards is EqualUnmodifiableListView) return _wordCards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? slotCount;
 final  List<String>? _characters;
@override List<String>? get characters {
  final value = _characters;
  if (value == null) return null;
  if (_characters is EqualUnmodifiableListView) return _characters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<InteractionLine>? _lines;
@override List<InteractionLine>? get lines {
  final value = _lines;
  if (value == null) return null;
  if (_lines is EqualUnmodifiableListView) return _lines;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? passage;
 final  List<InteractionCard>? _effects;
@override List<InteractionCard>? get effects {
  final value = _effects;
  if (value == null) return null;
  if (_effects is EqualUnmodifiableListView) return _effects;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<InteractionCard>? _causes;
@override List<InteractionCard>? get causes {
  final value = _causes;
  if (value == null) return null;
  if (_causes is EqualUnmodifiableListView) return _causes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? sceneImageUrl;
@override final  String? situation;
 final  List<InteractionVerdict>? _verdicts;
@override List<InteractionVerdict>? get verdicts {
  final value = _verdicts;
  if (value == null) return null;
  if (_verdicts is EqualUnmodifiableListView) return _verdicts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<InteractionOption>? _reasons;
@override List<InteractionOption>? get reasons {
  final value = _reasons;
  if (value == null) return null;
  if (_reasons is EqualUnmodifiableListView) return _reasons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<InteractionRetoldSentence>? _retoldSentences;
@override List<InteractionRetoldSentence>? get retoldSentences {
  final value = _retoldSentences;
  if (value == null) return null;
  if (_retoldSentences is EqualUnmodifiableListView) return _retoldSentences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<InteractionActionItem>? _nodes;
@override List<InteractionActionItem>? get nodes {
  final value = _nodes;
  if (value == null) return null;
  if (_nodes is EqualUnmodifiableListView) return _nodes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<InteractionMapEdge>? _edges;
@override List<InteractionMapEdge>? get edges {
  final value = _edges;
  if (value == null) return null;
  if (_edges is EqualUnmodifiableListView) return _edges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<InteractionOption>? _cards;
@override List<InteractionOption>? get cards {
  final value = _cards;
  if (value == null) return null;
  if (_cards is EqualUnmodifiableListView) return _cards;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<InteractionOption>? _editSentences;
@override List<InteractionOption>? get editSentences {
  final value = _editSentences;
  if (value == null) return null;
  if (_editSentences is EqualUnmodifiableListView) return _editSentences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  int? keepLimit;
@override final  String? question;
 final  List<InteractionOption>? _outcomes;
@override List<InteractionOption>? get outcomes {
  final value = _outcomes;
  if (value == null) return null;
  if (_outcomes is EqualUnmodifiableListView) return _outcomes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override@JsonKey() final  bool allowsFreeAnswer;
@override final  int? freeAnswerMaxLength;

/// Create a copy of ReadingInteraction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ReadingInteractionCopyWith<_ReadingInteraction> get copyWith => __$ReadingInteractionCopyWithImpl<_ReadingInteraction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ReadingInteractionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ReadingInteraction&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.kind, kind) || other.kind == kind)&&(identical(other.prompt, prompt) || other.prompt == prompt)&&(identical(other.instruction, instruction) || other.instruction == instruction)&&(identical(other.targetAge, targetAge) || other.targetAge == targetAge)&&(identical(other.maxChoices, maxChoices) || other.maxChoices == maxChoices)&&(identical(other.graded, graded) || other.graded == graded)&&(identical(other.maxVoiceRetries, maxVoiceRetries) || other.maxVoiceRetries == maxVoiceRetries)&&(identical(other.characterName, characterName) || other.characterName == characterName)&&(identical(other.characterImageUrl, characterImageUrl) || other.characterImageUrl == characterImageUrl)&&(identical(other.modelSentence, modelSentence) || other.modelSentence == modelSentence)&&(identical(other.modelAudioUrl, modelAudioUrl) || other.modelAudioUrl == modelAudioUrl)&&(identical(other.maskedSentence, maskedSentence) || other.maskedSentence == maskedSentence)&&(identical(other.hint, hint) || other.hint == hint)&&(identical(other.waitFeedback, waitFeedback) || other.waitFeedback == waitFeedback)&&(identical(other.revealSceneIndex, revealSceneIndex) || other.revealSceneIndex == revealSceneIndex)&&const DeepCollectionEquality().equals(other.audioUrls, _audioUrls)&&const DeepCollectionEquality().equals(other.audioWordTimings, _audioWordTimings)&&const DeepCollectionEquality().equals(other.options, _options)&&(identical(other.maskedName, maskedName) || other.maskedName == maskedName)&&const DeepCollectionEquality().equals(other.nameUnits, _nameUnits)&&const DeepCollectionEquality().equals(other.letterOptions, _letterOptions)&&(identical(other.speakerLine, speakerLine) || other.speakerLine == speakerLine)&&const DeepCollectionEquality().equals(other.speakers, _speakers)&&(identical(other.searchImageUrl, searchImageUrl) || other.searchImageUrl == searchImageUrl)&&(identical(other.searchTarget, searchTarget) || other.searchTarget == searchTarget)&&const DeepCollectionEquality().equals(other.statements, _statements)&&const DeepCollectionEquality().equals(other.actionItems, _actionItems)&&(identical(other.actionTarget, actionTarget) || other.actionTarget == actionTarget)&&const DeepCollectionEquality().equals(other.wordCards, _wordCards)&&(identical(other.slotCount, slotCount) || other.slotCount == slotCount)&&const DeepCollectionEquality().equals(other.characters, _characters)&&const DeepCollectionEquality().equals(other.lines, _lines)&&(identical(other.passage, passage) || other.passage == passage)&&const DeepCollectionEquality().equals(other.effects, _effects)&&const DeepCollectionEquality().equals(other.causes, _causes)&&(identical(other.sceneImageUrl, sceneImageUrl) || other.sceneImageUrl == sceneImageUrl)&&(identical(other.situation, situation) || other.situation == situation)&&const DeepCollectionEquality().equals(other.verdicts, _verdicts)&&const DeepCollectionEquality().equals(other.reasons, _reasons)&&const DeepCollectionEquality().equals(other.retoldSentences, _retoldSentences)&&const DeepCollectionEquality().equals(other.nodes, _nodes)&&const DeepCollectionEquality().equals(other.edges, _edges)&&const DeepCollectionEquality().equals(other.cards, _cards)&&const DeepCollectionEquality().equals(other.editSentences, _editSentences)&&(identical(other.keepLimit, keepLimit) || other.keepLimit == keepLimit)&&(identical(other.question, question) || other.question == question)&&const DeepCollectionEquality().equals(other.outcomes, _outcomes)&&(identical(other.allowsFreeAnswer, allowsFreeAnswer) || other.allowsFreeAnswer == allowsFreeAnswer)&&(identical(other.freeAnswerMaxLength, freeAnswerMaxLength) || other.freeAnswerMaxLength == freeAnswerMaxLength));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,type,kind,prompt,instruction,targetAge,maxChoices,graded,maxVoiceRetries,characterName,characterImageUrl,modelSentence,modelAudioUrl,maskedSentence,hint,waitFeedback,revealSceneIndex,const DeepCollectionEquality().hash(_audioUrls),const DeepCollectionEquality().hash(_audioWordTimings),const DeepCollectionEquality().hash(_options),maskedName,const DeepCollectionEquality().hash(_nameUnits),const DeepCollectionEquality().hash(_letterOptions),speakerLine,const DeepCollectionEquality().hash(_speakers),searchImageUrl,searchTarget,const DeepCollectionEquality().hash(_statements),const DeepCollectionEquality().hash(_actionItems),actionTarget,const DeepCollectionEquality().hash(_wordCards),slotCount,const DeepCollectionEquality().hash(_characters),const DeepCollectionEquality().hash(_lines),passage,const DeepCollectionEquality().hash(_effects),const DeepCollectionEquality().hash(_causes),sceneImageUrl,situation,const DeepCollectionEquality().hash(_verdicts),const DeepCollectionEquality().hash(_reasons),const DeepCollectionEquality().hash(_retoldSentences),const DeepCollectionEquality().hash(_nodes),const DeepCollectionEquality().hash(_edges),const DeepCollectionEquality().hash(_cards),const DeepCollectionEquality().hash(_editSentences),keepLimit,question,const DeepCollectionEquality().hash(_outcomes),allowsFreeAnswer,freeAnswerMaxLength]);
}

@override
String toString() {
    return 'ReadingInteraction(id: $id, type: $type, kind: $kind, prompt: $prompt, instruction: $instruction, targetAge: $targetAge, maxChoices: $maxChoices, graded: $graded, maxVoiceRetries: $maxVoiceRetries, characterName: $characterName, characterImageUrl: $characterImageUrl, modelSentence: $modelSentence, modelAudioUrl: $modelAudioUrl, maskedSentence: $maskedSentence, hint: $hint, waitFeedback: $waitFeedback, revealSceneIndex: $revealSceneIndex, audioUrls: $audioUrls, audioWordTimings: $audioWordTimings, options: $options, maskedName: $maskedName, nameUnits: $nameUnits, letterOptions: $letterOptions, speakerLine: $speakerLine, speakers: $speakers, searchImageUrl: $searchImageUrl, searchTarget: $searchTarget, statements: $statements, actionItems: $actionItems, actionTarget: $actionTarget, wordCards: $wordCards, slotCount: $slotCount, characters: $characters, lines: $lines, passage: $passage, effects: $effects, causes: $causes, sceneImageUrl: $sceneImageUrl, situation: $situation, verdicts: $verdicts, reasons: $reasons, retoldSentences: $retoldSentences, nodes: $nodes, edges: $edges, cards: $cards, editSentences: $editSentences, keepLimit: $keepLimit, question: $question, outcomes: $outcomes, allowsFreeAnswer: $allowsFreeAnswer, freeAnswerMaxLength: $freeAnswerMaxLength)';
}


}

/// @nodoc
abstract mixin class _$ReadingInteractionCopyWith<$Res> implements $ReadingInteractionCopyWith<$Res> {
  factory _$ReadingInteractionCopyWith(_ReadingInteraction value, $Res Function(_ReadingInteraction) _then) = __$ReadingInteractionCopyWithImpl;
@override @useResult
$Res call({
 int id, String type, String? kind, String? prompt, String? instruction, int? targetAge, int maxChoices, bool graded, int? maxVoiceRetries, String? characterName, String? characterImageUrl, String? modelSentence, String? modelAudioUrl, String? maskedSentence, String? hint, String? waitFeedback, int? revealSceneIndex, Map<String, String> audioUrls, Map<String, String> audioWordTimings, List<InteractionOption> options, String? maskedName, List<String?>? nameUnits, List<InteractionLetterOption>? letterOptions, String? speakerLine, List<InteractionSpeaker>? speakers, String? searchImageUrl, String? searchTarget, List<InteractionCard>? statements, List<InteractionActionItem>? actionItems, InteractionActionItem? actionTarget, List<InteractionCard>? wordCards, int? slotCount, List<String>? characters, List<InteractionLine>? lines, String? passage, List<InteractionCard>? effects, List<InteractionCard>? causes, String? sceneImageUrl, String? situation, List<InteractionVerdict>? verdicts, List<InteractionOption>? reasons, List<InteractionRetoldSentence>? retoldSentences, List<InteractionActionItem>? nodes, List<InteractionMapEdge>? edges, List<InteractionOption>? cards, List<InteractionOption>? editSentences, int? keepLimit, String? question, List<InteractionOption>? outcomes, bool allowsFreeAnswer, int? freeAnswerMaxLength
});


@override $InteractionActionItemCopyWith<$Res>? get actionTarget;

}
/// @nodoc
class __$ReadingInteractionCopyWithImpl<$Res>
    implements _$ReadingInteractionCopyWith<$Res> {
  __$ReadingInteractionCopyWithImpl(this._self, this._then);

  final _ReadingInteraction _self;
  final $Res Function(_ReadingInteraction) _then;

/// Create a copy of ReadingInteraction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? kind = freezed,Object? prompt = freezed,Object? instruction = freezed,Object? targetAge = freezed,Object? maxChoices = null,Object? graded = null,Object? maxVoiceRetries = freezed,Object? characterName = freezed,Object? characterImageUrl = freezed,Object? modelSentence = freezed,Object? modelAudioUrl = freezed,Object? maskedSentence = freezed,Object? hint = freezed,Object? waitFeedback = freezed,Object? revealSceneIndex = freezed,Object? audioUrls = null,Object? audioWordTimings = null,Object? options = null,Object? maskedName = freezed,Object? nameUnits = freezed,Object? letterOptions = freezed,Object? speakerLine = freezed,Object? speakers = freezed,Object? searchImageUrl = freezed,Object? searchTarget = freezed,Object? statements = freezed,Object? actionItems = freezed,Object? actionTarget = freezed,Object? wordCards = freezed,Object? slotCount = freezed,Object? characters = freezed,Object? lines = freezed,Object? passage = freezed,Object? effects = freezed,Object? causes = freezed,Object? sceneImageUrl = freezed,Object? situation = freezed,Object? verdicts = freezed,Object? reasons = freezed,Object? retoldSentences = freezed,Object? nodes = freezed,Object? edges = freezed,Object? cards = freezed,Object? editSentences = freezed,Object? keepLimit = freezed,Object? question = freezed,Object? outcomes = freezed,Object? allowsFreeAnswer = null,Object? freeAnswerMaxLength = freezed,}) {
  return _then(_ReadingInteraction(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,kind: freezed == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as String?,prompt: freezed == prompt ? _self.prompt : prompt // ignore: cast_nullable_to_non_nullable
as String?,instruction: freezed == instruction ? _self.instruction : instruction // ignore: cast_nullable_to_non_nullable
as String?,targetAge: freezed == targetAge ? _self.targetAge : targetAge // ignore: cast_nullable_to_non_nullable
as int?,maxChoices: null == maxChoices ? _self.maxChoices : maxChoices // ignore: cast_nullable_to_non_nullable
as int,graded: null == graded ? _self.graded : graded // ignore: cast_nullable_to_non_nullable
as bool,maxVoiceRetries: freezed == maxVoiceRetries ? _self.maxVoiceRetries : maxVoiceRetries // ignore: cast_nullable_to_non_nullable
as int?,characterName: freezed == characterName ? _self.characterName : characterName // ignore: cast_nullable_to_non_nullable
as String?,characterImageUrl: freezed == characterImageUrl ? _self.characterImageUrl : characterImageUrl // ignore: cast_nullable_to_non_nullable
as String?,modelSentence: freezed == modelSentence ? _self.modelSentence : modelSentence // ignore: cast_nullable_to_non_nullable
as String?,modelAudioUrl: freezed == modelAudioUrl ? _self.modelAudioUrl : modelAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,maskedSentence: freezed == maskedSentence ? _self.maskedSentence : maskedSentence // ignore: cast_nullable_to_non_nullable
as String?,hint: freezed == hint ? _self.hint : hint // ignore: cast_nullable_to_non_nullable
as String?,waitFeedback: freezed == waitFeedback ? _self.waitFeedback : waitFeedback // ignore: cast_nullable_to_non_nullable
as String?,revealSceneIndex: freezed == revealSceneIndex ? _self.revealSceneIndex : revealSceneIndex // ignore: cast_nullable_to_non_nullable
as int?,audioUrls: null == audioUrls ? _self._audioUrls : audioUrls // ignore: cast_nullable_to_non_nullable
as Map<String, String>,audioWordTimings: null == audioWordTimings ? _self._audioWordTimings : audioWordTimings // ignore: cast_nullable_to_non_nullable
as Map<String, String>,options: null == options ? _self._options : options // ignore: cast_nullable_to_non_nullable
as List<InteractionOption>,maskedName: freezed == maskedName ? _self.maskedName : maskedName // ignore: cast_nullable_to_non_nullable
as String?,nameUnits: freezed == nameUnits ? _self._nameUnits : nameUnits // ignore: cast_nullable_to_non_nullable
as List<String?>?,letterOptions: freezed == letterOptions ? _self._letterOptions : letterOptions // ignore: cast_nullable_to_non_nullable
as List<InteractionLetterOption>?,speakerLine: freezed == speakerLine ? _self.speakerLine : speakerLine // ignore: cast_nullable_to_non_nullable
as String?,speakers: freezed == speakers ? _self._speakers : speakers // ignore: cast_nullable_to_non_nullable
as List<InteractionSpeaker>?,searchImageUrl: freezed == searchImageUrl ? _self.searchImageUrl : searchImageUrl // ignore: cast_nullable_to_non_nullable
as String?,searchTarget: freezed == searchTarget ? _self.searchTarget : searchTarget // ignore: cast_nullable_to_non_nullable
as String?,statements: freezed == statements ? _self._statements : statements // ignore: cast_nullable_to_non_nullable
as List<InteractionCard>?,actionItems: freezed == actionItems ? _self._actionItems : actionItems // ignore: cast_nullable_to_non_nullable
as List<InteractionActionItem>?,actionTarget: freezed == actionTarget ? _self.actionTarget : actionTarget // ignore: cast_nullable_to_non_nullable
as InteractionActionItem?,wordCards: freezed == wordCards ? _self._wordCards : wordCards // ignore: cast_nullable_to_non_nullable
as List<InteractionCard>?,slotCount: freezed == slotCount ? _self.slotCount : slotCount // ignore: cast_nullable_to_non_nullable
as int?,characters: freezed == characters ? _self._characters : characters // ignore: cast_nullable_to_non_nullable
as List<String>?,lines: freezed == lines ? _self._lines : lines // ignore: cast_nullable_to_non_nullable
as List<InteractionLine>?,passage: freezed == passage ? _self.passage : passage // ignore: cast_nullable_to_non_nullable
as String?,effects: freezed == effects ? _self._effects : effects // ignore: cast_nullable_to_non_nullable
as List<InteractionCard>?,causes: freezed == causes ? _self._causes : causes // ignore: cast_nullable_to_non_nullable
as List<InteractionCard>?,sceneImageUrl: freezed == sceneImageUrl ? _self.sceneImageUrl : sceneImageUrl // ignore: cast_nullable_to_non_nullable
as String?,situation: freezed == situation ? _self.situation : situation // ignore: cast_nullable_to_non_nullable
as String?,verdicts: freezed == verdicts ? _self._verdicts : verdicts // ignore: cast_nullable_to_non_nullable
as List<InteractionVerdict>?,reasons: freezed == reasons ? _self._reasons : reasons // ignore: cast_nullable_to_non_nullable
as List<InteractionOption>?,retoldSentences: freezed == retoldSentences ? _self._retoldSentences : retoldSentences // ignore: cast_nullable_to_non_nullable
as List<InteractionRetoldSentence>?,nodes: freezed == nodes ? _self._nodes : nodes // ignore: cast_nullable_to_non_nullable
as List<InteractionActionItem>?,edges: freezed == edges ? _self._edges : edges // ignore: cast_nullable_to_non_nullable
as List<InteractionMapEdge>?,cards: freezed == cards ? _self._cards : cards // ignore: cast_nullable_to_non_nullable
as List<InteractionOption>?,editSentences: freezed == editSentences ? _self._editSentences : editSentences // ignore: cast_nullable_to_non_nullable
as List<InteractionOption>?,keepLimit: freezed == keepLimit ? _self.keepLimit : keepLimit // ignore: cast_nullable_to_non_nullable
as int?,question: freezed == question ? _self.question : question // ignore: cast_nullable_to_non_nullable
as String?,outcomes: freezed == outcomes ? _self._outcomes : outcomes // ignore: cast_nullable_to_non_nullable
as List<InteractionOption>?,allowsFreeAnswer: null == allowsFreeAnswer ? _self.allowsFreeAnswer : allowsFreeAnswer // ignore: cast_nullable_to_non_nullable
as bool,freeAnswerMaxLength: freezed == freeAnswerMaxLength ? _self.freeAnswerMaxLength : freeAnswerMaxLength // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ReadingInteraction
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$InteractionActionItemCopyWith<$Res>? get actionTarget {
    if (_self.actionTarget == null) {
    return null;
  }

  return $InteractionActionItemCopyWith<$Res>(_self.actionTarget!, (value) {
    return _then(_self.copyWith(actionTarget: value));
  });
}
}


/// @nodoc
mixin _$ListeningHotspot {

 double get x; double get y; double get w; double get h;
/// Create a copy of ListeningHotspot
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningHotspotCopyWith<ListeningHotspot> get copyWith => _$ListeningHotspotCopyWithImpl<ListeningHotspot>(this as ListeningHotspot, _$identity);

  /// Serializes this ListeningHotspot to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningHotspot;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningHotspot&&(identical(other.x, _this.x) || other.x == _this.x)&&(identical(other.y, _this.y) || other.y == _this.y)&&(identical(other.w, _this.w) || other.w == _this.w)&&(identical(other.h, _this.h) || other.h == _this.h));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningHotspot;
  return Object.hash(runtimeType,_this.x,_this.y,_this.w,_this.h);
}

@override
String toString() {
  final _this = this as ListeningHotspot;
  return 'ListeningHotspot(x: ${_this.x}, y: ${_this.y}, w: ${_this.w}, h: ${_this.h})';
}


}

/// @nodoc
abstract mixin class $ListeningHotspotCopyWith<$Res>  {
  factory $ListeningHotspotCopyWith(ListeningHotspot value, $Res Function(ListeningHotspot) _then) = _$ListeningHotspotCopyWithImpl;
@useResult
$Res call({
 double x, double y, double w, double h
});




}
/// @nodoc
class _$ListeningHotspotCopyWithImpl<$Res>
    implements $ListeningHotspotCopyWith<$Res> {
  _$ListeningHotspotCopyWithImpl(this._self, this._then);

  final ListeningHotspot _self;
  final $Res Function(ListeningHotspot) _then;

/// Create a copy of ListeningHotspot
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? x = null,Object? y = null,Object? w = null,Object? h = null,}) {
  return _then(ListeningHotspot(
x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as double,w: null == w ? _self.w : w // ignore: cast_nullable_to_non_nullable
as double,h: null == h ? _self.h : h // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningHotspot].
extension ListeningHotspotPatterns on ListeningHotspot {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningHotspot value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningHotspot() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningHotspot value)  $default,){
final _that = this;
switch (_that) {
case _ListeningHotspot():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningHotspot value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningHotspot() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double x,  double y,  double w,  double h)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningHotspot() when $default != null:
return $default(_that.x,_that.y,_that.w,_that.h);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double x,  double y,  double w,  double h)  $default,) {final _that = this;
switch (_that) {
case _ListeningHotspot():
return $default(_that.x,_that.y,_that.w,_that.h);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double x,  double y,  double w,  double h)?  $default,) {final _that = this;
switch (_that) {
case _ListeningHotspot() when $default != null:
return $default(_that.x,_that.y,_that.w,_that.h);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningHotspot implements ListeningHotspot {
  const _ListeningHotspot({this.x = 0, this.y = 0, this.w = 0, this.h = 0});
  factory _ListeningHotspot.fromJson(Map<String, dynamic> json) => _$ListeningHotspotFromJson(json);

@override@JsonKey() final  double x;
@override@JsonKey() final  double y;
@override@JsonKey() final  double w;
@override@JsonKey() final  double h;

/// Create a copy of ListeningHotspot
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningHotspotCopyWith<_ListeningHotspot> get copyWith => __$ListeningHotspotCopyWithImpl<_ListeningHotspot>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningHotspotToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningHotspot&&(identical(other.x, x) || other.x == x)&&(identical(other.y, y) || other.y == y)&&(identical(other.w, w) || other.w == w)&&(identical(other.h, h) || other.h == h));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,x,y,w,h);
}

@override
String toString() {
    return 'ListeningHotspot(x: $x, y: $y, w: $w, h: $h)';
}


}

/// @nodoc
abstract mixin class _$ListeningHotspotCopyWith<$Res> implements $ListeningHotspotCopyWith<$Res> {
  factory _$ListeningHotspotCopyWith(_ListeningHotspot value, $Res Function(_ListeningHotspot) _then) = __$ListeningHotspotCopyWithImpl;
@override @useResult
$Res call({
 double x, double y, double w, double h
});




}
/// @nodoc
class __$ListeningHotspotCopyWithImpl<$Res>
    implements _$ListeningHotspotCopyWith<$Res> {
  __$ListeningHotspotCopyWithImpl(this._self, this._then);

  final _ListeningHotspot _self;
  final $Res Function(_ListeningHotspot) _then;

/// Create a copy of ListeningHotspot
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? x = null,Object? y = null,Object? w = null,Object? h = null,}) {
  return _then(_ListeningHotspot(
x: null == x ? _self.x : x // ignore: cast_nullable_to_non_nullable
as double,y: null == y ? _self.y : y // ignore: cast_nullable_to_non_nullable
as double,w: null == w ? _self.w : w // ignore: cast_nullable_to_non_nullable
as double,h: null == h ? _self.h : h // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}


/// @nodoc
mixin _$ListeningClueSpan {

 int get start; int get end;
/// Create a copy of ListeningClueSpan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningClueSpanCopyWith<ListeningClueSpan> get copyWith => _$ListeningClueSpanCopyWithImpl<ListeningClueSpan>(this as ListeningClueSpan, _$identity);

  /// Serializes this ListeningClueSpan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningClueSpan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningClueSpan&&(identical(other.start, _this.start) || other.start == _this.start)&&(identical(other.end, _this.end) || other.end == _this.end));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningClueSpan;
  return Object.hash(runtimeType,_this.start,_this.end);
}

@override
String toString() {
  final _this = this as ListeningClueSpan;
  return 'ListeningClueSpan(start: ${_this.start}, end: ${_this.end})';
}


}

/// @nodoc
abstract mixin class $ListeningClueSpanCopyWith<$Res>  {
  factory $ListeningClueSpanCopyWith(ListeningClueSpan value, $Res Function(ListeningClueSpan) _then) = _$ListeningClueSpanCopyWithImpl;
@useResult
$Res call({
 int start, int end
});




}
/// @nodoc
class _$ListeningClueSpanCopyWithImpl<$Res>
    implements $ListeningClueSpanCopyWith<$Res> {
  _$ListeningClueSpanCopyWithImpl(this._self, this._then);

  final ListeningClueSpan _self;
  final $Res Function(ListeningClueSpan) _then;

/// Create a copy of ListeningClueSpan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? start = null,Object? end = null,}) {
  return _then(ListeningClueSpan(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningClueSpan].
extension ListeningClueSpanPatterns on ListeningClueSpan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningClueSpan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningClueSpan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningClueSpan value)  $default,){
final _that = this;
switch (_that) {
case _ListeningClueSpan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningClueSpan value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningClueSpan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int start,  int end)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningClueSpan() when $default != null:
return $default(_that.start,_that.end);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int start,  int end)  $default,) {final _that = this;
switch (_that) {
case _ListeningClueSpan():
return $default(_that.start,_that.end);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int start,  int end)?  $default,) {final _that = this;
switch (_that) {
case _ListeningClueSpan() when $default != null:
return $default(_that.start,_that.end);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningClueSpan implements ListeningClueSpan {
  const _ListeningClueSpan({this.start = 0, this.end = 0});
  factory _ListeningClueSpan.fromJson(Map<String, dynamic> json) => _$ListeningClueSpanFromJson(json);

@override@JsonKey() final  int start;
@override@JsonKey() final  int end;

/// Create a copy of ListeningClueSpan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningClueSpanCopyWith<_ListeningClueSpan> get copyWith => __$ListeningClueSpanCopyWithImpl<_ListeningClueSpan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningClueSpanToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningClueSpan&&(identical(other.start, start) || other.start == start)&&(identical(other.end, end) || other.end == end));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,start,end);
}

@override
String toString() {
    return 'ListeningClueSpan(start: $start, end: $end)';
}


}

/// @nodoc
abstract mixin class _$ListeningClueSpanCopyWith<$Res> implements $ListeningClueSpanCopyWith<$Res> {
  factory _$ListeningClueSpanCopyWith(_ListeningClueSpan value, $Res Function(_ListeningClueSpan) _then) = __$ListeningClueSpanCopyWithImpl;
@override @useResult
$Res call({
 int start, int end
});




}
/// @nodoc
class __$ListeningClueSpanCopyWithImpl<$Res>
    implements _$ListeningClueSpanCopyWith<$Res> {
  __$ListeningClueSpanCopyWithImpl(this._self, this._then);

  final _ListeningClueSpan _self;
  final $Res Function(_ListeningClueSpan) _then;

/// Create a copy of ListeningClueSpan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? start = null,Object? end = null,}) {
  return _then(_ListeningClueSpan(
start: null == start ? _self.start : start // ignore: cast_nullable_to_non_nullable
as int,end: null == end ? _self.end : end // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}


/// @nodoc
mixin _$ListeningChainSentence {

 int get effectOptionId; String get text; String? get audioUrl;
/// Create a copy of ListeningChainSentence
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningChainSentenceCopyWith<ListeningChainSentence> get copyWith => _$ListeningChainSentenceCopyWithImpl<ListeningChainSentence>(this as ListeningChainSentence, _$identity);

  /// Serializes this ListeningChainSentence to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningChainSentence;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningChainSentence&&(identical(other.effectOptionId, _this.effectOptionId) || other.effectOptionId == _this.effectOptionId)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.audioUrl, _this.audioUrl) || other.audioUrl == _this.audioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningChainSentence;
  return Object.hash(runtimeType,_this.effectOptionId,_this.text,_this.audioUrl);
}

@override
String toString() {
  final _this = this as ListeningChainSentence;
  return 'ListeningChainSentence(effectOptionId: ${_this.effectOptionId}, text: ${_this.text}, audioUrl: ${_this.audioUrl})';
}


}

/// @nodoc
abstract mixin class $ListeningChainSentenceCopyWith<$Res>  {
  factory $ListeningChainSentenceCopyWith(ListeningChainSentence value, $Res Function(ListeningChainSentence) _then) = _$ListeningChainSentenceCopyWithImpl;
@useResult
$Res call({
 int effectOptionId, String text, String? audioUrl
});




}
/// @nodoc
class _$ListeningChainSentenceCopyWithImpl<$Res>
    implements $ListeningChainSentenceCopyWith<$Res> {
  _$ListeningChainSentenceCopyWithImpl(this._self, this._then);

  final ListeningChainSentence _self;
  final $Res Function(ListeningChainSentence) _then;

/// Create a copy of ListeningChainSentence
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? effectOptionId = null,Object? text = null,Object? audioUrl = freezed,}) {
  return _then(ListeningChainSentence(
effectOptionId: null == effectOptionId ? _self.effectOptionId : effectOptionId // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningChainSentence].
extension ListeningChainSentencePatterns on ListeningChainSentence {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningChainSentence value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningChainSentence() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningChainSentence value)  $default,){
final _that = this;
switch (_that) {
case _ListeningChainSentence():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningChainSentence value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningChainSentence() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int effectOptionId,  String text,  String? audioUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningChainSentence() when $default != null:
return $default(_that.effectOptionId,_that.text,_that.audioUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int effectOptionId,  String text,  String? audioUrl)  $default,) {final _that = this;
switch (_that) {
case _ListeningChainSentence():
return $default(_that.effectOptionId,_that.text,_that.audioUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int effectOptionId,  String text,  String? audioUrl)?  $default,) {final _that = this;
switch (_that) {
case _ListeningChainSentence() when $default != null:
return $default(_that.effectOptionId,_that.text,_that.audioUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningChainSentence implements ListeningChainSentence {
  const _ListeningChainSentence({required this.effectOptionId, this.text = '', this.audioUrl});
  factory _ListeningChainSentence.fromJson(Map<String, dynamic> json) => _$ListeningChainSentenceFromJson(json);

@override final  int effectOptionId;
@override@JsonKey() final  String text;
@override final  String? audioUrl;

/// Create a copy of ListeningChainSentence
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningChainSentenceCopyWith<_ListeningChainSentence> get copyWith => __$ListeningChainSentenceCopyWithImpl<_ListeningChainSentence>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningChainSentenceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningChainSentence&&(identical(other.effectOptionId, effectOptionId) || other.effectOptionId == effectOptionId)&&(identical(other.text, text) || other.text == text)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,effectOptionId,text,audioUrl);
}

@override
String toString() {
    return 'ListeningChainSentence(effectOptionId: $effectOptionId, text: $text, audioUrl: $audioUrl)';
}


}

/// @nodoc
abstract mixin class _$ListeningChainSentenceCopyWith<$Res> implements $ListeningChainSentenceCopyWith<$Res> {
  factory _$ListeningChainSentenceCopyWith(_ListeningChainSentence value, $Res Function(_ListeningChainSentence) _then) = __$ListeningChainSentenceCopyWithImpl;
@override @useResult
$Res call({
 int effectOptionId, String text, String? audioUrl
});




}
/// @nodoc
class __$ListeningChainSentenceCopyWithImpl<$Res>
    implements _$ListeningChainSentenceCopyWith<$Res> {
  __$ListeningChainSentenceCopyWithImpl(this._self, this._then);

  final _ListeningChainSentence _self;
  final $Res Function(_ListeningChainSentence) _then;

/// Create a copy of ListeningChainSentence
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? effectOptionId = null,Object? text = null,Object? audioUrl = freezed,}) {
  return _then(_ListeningChainSentence(
effectOptionId: null == effectOptionId ? _self.effectOptionId : effectOptionId // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ListeningEdgeResult {

 int get edgeIndex; bool get matched; String? get explanation; String? get explanationAudioUrl; int? get acceptedCardOptionId;
/// Create a copy of ListeningEdgeResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningEdgeResultCopyWith<ListeningEdgeResult> get copyWith => _$ListeningEdgeResultCopyWithImpl<ListeningEdgeResult>(this as ListeningEdgeResult, _$identity);

  /// Serializes this ListeningEdgeResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningEdgeResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningEdgeResult&&(identical(other.edgeIndex, _this.edgeIndex) || other.edgeIndex == _this.edgeIndex)&&(identical(other.matched, _this.matched) || other.matched == _this.matched)&&(identical(other.explanation, _this.explanation) || other.explanation == _this.explanation)&&(identical(other.explanationAudioUrl, _this.explanationAudioUrl) || other.explanationAudioUrl == _this.explanationAudioUrl)&&(identical(other.acceptedCardOptionId, _this.acceptedCardOptionId) || other.acceptedCardOptionId == _this.acceptedCardOptionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningEdgeResult;
  return Object.hash(runtimeType,_this.edgeIndex,_this.matched,_this.explanation,_this.explanationAudioUrl,_this.acceptedCardOptionId);
}

@override
String toString() {
  final _this = this as ListeningEdgeResult;
  return 'ListeningEdgeResult(edgeIndex: ${_this.edgeIndex}, matched: ${_this.matched}, explanation: ${_this.explanation}, explanationAudioUrl: ${_this.explanationAudioUrl}, acceptedCardOptionId: ${_this.acceptedCardOptionId})';
}


}

/// @nodoc
abstract mixin class $ListeningEdgeResultCopyWith<$Res>  {
  factory $ListeningEdgeResultCopyWith(ListeningEdgeResult value, $Res Function(ListeningEdgeResult) _then) = _$ListeningEdgeResultCopyWithImpl;
@useResult
$Res call({
 int edgeIndex, bool matched, String? explanation, String? explanationAudioUrl, int? acceptedCardOptionId
});




}
/// @nodoc
class _$ListeningEdgeResultCopyWithImpl<$Res>
    implements $ListeningEdgeResultCopyWith<$Res> {
  _$ListeningEdgeResultCopyWithImpl(this._self, this._then);

  final ListeningEdgeResult _self;
  final $Res Function(ListeningEdgeResult) _then;

/// Create a copy of ListeningEdgeResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? edgeIndex = null,Object? matched = null,Object? explanation = freezed,Object? explanationAudioUrl = freezed,Object? acceptedCardOptionId = freezed,}) {
  return _then(ListeningEdgeResult(
edgeIndex: null == edgeIndex ? _self.edgeIndex : edgeIndex // ignore: cast_nullable_to_non_nullable
as int,matched: null == matched ? _self.matched : matched // ignore: cast_nullable_to_non_nullable
as bool,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,explanationAudioUrl: freezed == explanationAudioUrl ? _self.explanationAudioUrl : explanationAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,acceptedCardOptionId: freezed == acceptedCardOptionId ? _self.acceptedCardOptionId : acceptedCardOptionId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningEdgeResult].
extension ListeningEdgeResultPatterns on ListeningEdgeResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningEdgeResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningEdgeResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningEdgeResult value)  $default,){
final _that = this;
switch (_that) {
case _ListeningEdgeResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningEdgeResult value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningEdgeResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int edgeIndex,  bool matched,  String? explanation,  String? explanationAudioUrl,  int? acceptedCardOptionId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningEdgeResult() when $default != null:
return $default(_that.edgeIndex,_that.matched,_that.explanation,_that.explanationAudioUrl,_that.acceptedCardOptionId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int edgeIndex,  bool matched,  String? explanation,  String? explanationAudioUrl,  int? acceptedCardOptionId)  $default,) {final _that = this;
switch (_that) {
case _ListeningEdgeResult():
return $default(_that.edgeIndex,_that.matched,_that.explanation,_that.explanationAudioUrl,_that.acceptedCardOptionId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int edgeIndex,  bool matched,  String? explanation,  String? explanationAudioUrl,  int? acceptedCardOptionId)?  $default,) {final _that = this;
switch (_that) {
case _ListeningEdgeResult() when $default != null:
return $default(_that.edgeIndex,_that.matched,_that.explanation,_that.explanationAudioUrl,_that.acceptedCardOptionId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningEdgeResult implements ListeningEdgeResult {
  const _ListeningEdgeResult({required this.edgeIndex, this.matched = false, this.explanation, this.explanationAudioUrl, this.acceptedCardOptionId});
  factory _ListeningEdgeResult.fromJson(Map<String, dynamic> json) => _$ListeningEdgeResultFromJson(json);

@override final  int edgeIndex;
@override@JsonKey() final  bool matched;
@override final  String? explanation;
@override final  String? explanationAudioUrl;
@override final  int? acceptedCardOptionId;

/// Create a copy of ListeningEdgeResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningEdgeResultCopyWith<_ListeningEdgeResult> get copyWith => __$ListeningEdgeResultCopyWithImpl<_ListeningEdgeResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningEdgeResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningEdgeResult&&(identical(other.edgeIndex, edgeIndex) || other.edgeIndex == edgeIndex)&&(identical(other.matched, matched) || other.matched == matched)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.explanationAudioUrl, explanationAudioUrl) || other.explanationAudioUrl == explanationAudioUrl)&&(identical(other.acceptedCardOptionId, acceptedCardOptionId) || other.acceptedCardOptionId == acceptedCardOptionId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,edgeIndex,matched,explanation,explanationAudioUrl,acceptedCardOptionId);
}

@override
String toString() {
    return 'ListeningEdgeResult(edgeIndex: $edgeIndex, matched: $matched, explanation: $explanation, explanationAudioUrl: $explanationAudioUrl, acceptedCardOptionId: $acceptedCardOptionId)';
}


}

/// @nodoc
abstract mixin class _$ListeningEdgeResultCopyWith<$Res> implements $ListeningEdgeResultCopyWith<$Res> {
  factory _$ListeningEdgeResultCopyWith(_ListeningEdgeResult value, $Res Function(_ListeningEdgeResult) _then) = __$ListeningEdgeResultCopyWithImpl;
@override @useResult
$Res call({
 int edgeIndex, bool matched, String? explanation, String? explanationAudioUrl, int? acceptedCardOptionId
});




}
/// @nodoc
class __$ListeningEdgeResultCopyWithImpl<$Res>
    implements _$ListeningEdgeResultCopyWith<$Res> {
  __$ListeningEdgeResultCopyWithImpl(this._self, this._then);

  final _ListeningEdgeResult _self;
  final $Res Function(_ListeningEdgeResult) _then;

/// Create a copy of ListeningEdgeResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? edgeIndex = null,Object? matched = null,Object? explanation = freezed,Object? explanationAudioUrl = freezed,Object? acceptedCardOptionId = freezed,}) {
  return _then(_ListeningEdgeResult(
edgeIndex: null == edgeIndex ? _self.edgeIndex : edgeIndex // ignore: cast_nullable_to_non_nullable
as int,matched: null == matched ? _self.matched : matched // ignore: cast_nullable_to_non_nullable
as bool,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,explanationAudioUrl: freezed == explanationAudioUrl ? _self.explanationAudioUrl : explanationAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,acceptedCardOptionId: freezed == acceptedCardOptionId ? _self.acceptedCardOptionId : acceptedCardOptionId // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$ListeningEditorExplanation {

 int get optionId; String get text; String? get audioUrl;
/// Create a copy of ListeningEditorExplanation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningEditorExplanationCopyWith<ListeningEditorExplanation> get copyWith => _$ListeningEditorExplanationCopyWithImpl<ListeningEditorExplanation>(this as ListeningEditorExplanation, _$identity);

  /// Serializes this ListeningEditorExplanation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningEditorExplanation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningEditorExplanation&&(identical(other.optionId, _this.optionId) || other.optionId == _this.optionId)&&(identical(other.text, _this.text) || other.text == _this.text)&&(identical(other.audioUrl, _this.audioUrl) || other.audioUrl == _this.audioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningEditorExplanation;
  return Object.hash(runtimeType,_this.optionId,_this.text,_this.audioUrl);
}

@override
String toString() {
  final _this = this as ListeningEditorExplanation;
  return 'ListeningEditorExplanation(optionId: ${_this.optionId}, text: ${_this.text}, audioUrl: ${_this.audioUrl})';
}


}

/// @nodoc
abstract mixin class $ListeningEditorExplanationCopyWith<$Res>  {
  factory $ListeningEditorExplanationCopyWith(ListeningEditorExplanation value, $Res Function(ListeningEditorExplanation) _then) = _$ListeningEditorExplanationCopyWithImpl;
@useResult
$Res call({
 int optionId, String text, String? audioUrl
});




}
/// @nodoc
class _$ListeningEditorExplanationCopyWithImpl<$Res>
    implements $ListeningEditorExplanationCopyWith<$Res> {
  _$ListeningEditorExplanationCopyWithImpl(this._self, this._then);

  final ListeningEditorExplanation _self;
  final $Res Function(ListeningEditorExplanation) _then;

/// Create a copy of ListeningEditorExplanation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? optionId = null,Object? text = null,Object? audioUrl = freezed,}) {
  return _then(ListeningEditorExplanation(
optionId: null == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ListeningEditorExplanation].
extension ListeningEditorExplanationPatterns on ListeningEditorExplanation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningEditorExplanation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningEditorExplanation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningEditorExplanation value)  $default,){
final _that = this;
switch (_that) {
case _ListeningEditorExplanation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningEditorExplanation value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningEditorExplanation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int optionId,  String text,  String? audioUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningEditorExplanation() when $default != null:
return $default(_that.optionId,_that.text,_that.audioUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int optionId,  String text,  String? audioUrl)  $default,) {final _that = this;
switch (_that) {
case _ListeningEditorExplanation():
return $default(_that.optionId,_that.text,_that.audioUrl);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int optionId,  String text,  String? audioUrl)?  $default,) {final _that = this;
switch (_that) {
case _ListeningEditorExplanation() when $default != null:
return $default(_that.optionId,_that.text,_that.audioUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningEditorExplanation implements ListeningEditorExplanation {
  const _ListeningEditorExplanation({required this.optionId, this.text = '', this.audioUrl});
  factory _ListeningEditorExplanation.fromJson(Map<String, dynamic> json) => _$ListeningEditorExplanationFromJson(json);

@override final  int optionId;
@override@JsonKey() final  String text;
@override final  String? audioUrl;

/// Create a copy of ListeningEditorExplanation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningEditorExplanationCopyWith<_ListeningEditorExplanation> get copyWith => __$ListeningEditorExplanationCopyWithImpl<_ListeningEditorExplanation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningEditorExplanationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningEditorExplanation&&(identical(other.optionId, optionId) || other.optionId == optionId)&&(identical(other.text, text) || other.text == text)&&(identical(other.audioUrl, audioUrl) || other.audioUrl == audioUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,optionId,text,audioUrl);
}

@override
String toString() {
    return 'ListeningEditorExplanation(optionId: $optionId, text: $text, audioUrl: $audioUrl)';
}


}

/// @nodoc
abstract mixin class _$ListeningEditorExplanationCopyWith<$Res> implements $ListeningEditorExplanationCopyWith<$Res> {
  factory _$ListeningEditorExplanationCopyWith(_ListeningEditorExplanation value, $Res Function(_ListeningEditorExplanation) _then) = __$ListeningEditorExplanationCopyWithImpl;
@override @useResult
$Res call({
 int optionId, String text, String? audioUrl
});




}
/// @nodoc
class __$ListeningEditorExplanationCopyWithImpl<$Res>
    implements _$ListeningEditorExplanationCopyWith<$Res> {
  __$ListeningEditorExplanationCopyWithImpl(this._self, this._then);

  final _ListeningEditorExplanation _self;
  final $Res Function(_ListeningEditorExplanation) _then;

/// Create a copy of ListeningEditorExplanation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? optionId = null,Object? text = null,Object? audioUrl = freezed,}) {
  return _then(_ListeningEditorExplanation(
optionId: null == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as int,text: null == text ? _self.text : text // ignore: cast_nullable_to_non_nullable
as String,audioUrl: freezed == audioUrl ? _self.audioUrl : audioUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ListeningAttemptResult {

 int get interactionId; String get type; bool? get matched; String? get feedback; String? get feedbackAudioUrl; String? get suggestedAnswer; List<int> get replaySceneIndexes; bool get revealed; List<int>? get correctOrderOptionIds;/// true: chưa đúng và còn được thử lại; false: đã xong.
 bool get canRetry;/// TrueFalse: xong cả 2 câu; CauseEffect: xong cả 3 thẻ; tuổi 7: xong tương tác.
 bool get completed; int? get optionId; int? get correctOptionId; ListeningHotspot? get revealHotspot; String? get revealImageUrl; bool? get correctTruth; String? get sentenceAudioUrl; String? get sentenceWordTimings; String? get speaker; List<ListeningClueSpan>? get clueSpans; String? get explanation; String? get explanationAudioUrl; String? get revealEmotion; int? get matchedCauseOptionId; List<ListeningChainSentence>? get chainSentences; String? get positive; String? get limitation; String? get positiveAudioUrl; String? get limitationAudioUrl; bool? get sentenceCorrect; int? get correctSentenceIndex; ListeningClueSpan? get sourceSpan; bool? get tooLong; List<int>? get missingMainOptionIds; List<int>? get modelKeptOptionIds; List<String>? get modelSentenceAudioUrls; List<ListeningEditorExplanation>? get explanations; List<ListeningEdgeResult>? get edgeResults;
/// Create a copy of ListeningAttemptResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ListeningAttemptResultCopyWith<ListeningAttemptResult> get copyWith => _$ListeningAttemptResultCopyWithImpl<ListeningAttemptResult>(this as ListeningAttemptResult, _$identity);

  /// Serializes this ListeningAttemptResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ListeningAttemptResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ListeningAttemptResult&&(identical(other.interactionId, _this.interactionId) || other.interactionId == _this.interactionId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.matched, _this.matched) || other.matched == _this.matched)&&(identical(other.feedback, _this.feedback) || other.feedback == _this.feedback)&&(identical(other.feedbackAudioUrl, _this.feedbackAudioUrl) || other.feedbackAudioUrl == _this.feedbackAudioUrl)&&(identical(other.suggestedAnswer, _this.suggestedAnswer) || other.suggestedAnswer == _this.suggestedAnswer)&&const DeepCollectionEquality().equals(other.replaySceneIndexes, _this.replaySceneIndexes)&&(identical(other.revealed, _this.revealed) || other.revealed == _this.revealed)&&const DeepCollectionEquality().equals(other.correctOrderOptionIds, _this.correctOrderOptionIds)&&(identical(other.canRetry, _this.canRetry) || other.canRetry == _this.canRetry)&&(identical(other.completed, _this.completed) || other.completed == _this.completed)&&(identical(other.optionId, _this.optionId) || other.optionId == _this.optionId)&&(identical(other.correctOptionId, _this.correctOptionId) || other.correctOptionId == _this.correctOptionId)&&(identical(other.revealHotspot, _this.revealHotspot) || other.revealHotspot == _this.revealHotspot)&&(identical(other.revealImageUrl, _this.revealImageUrl) || other.revealImageUrl == _this.revealImageUrl)&&(identical(other.correctTruth, _this.correctTruth) || other.correctTruth == _this.correctTruth)&&(identical(other.sentenceAudioUrl, _this.sentenceAudioUrl) || other.sentenceAudioUrl == _this.sentenceAudioUrl)&&(identical(other.sentenceWordTimings, _this.sentenceWordTimings) || other.sentenceWordTimings == _this.sentenceWordTimings)&&(identical(other.speaker, _this.speaker) || other.speaker == _this.speaker)&&const DeepCollectionEquality().equals(other.clueSpans, _this.clueSpans)&&(identical(other.explanation, _this.explanation) || other.explanation == _this.explanation)&&(identical(other.explanationAudioUrl, _this.explanationAudioUrl) || other.explanationAudioUrl == _this.explanationAudioUrl)&&(identical(other.revealEmotion, _this.revealEmotion) || other.revealEmotion == _this.revealEmotion)&&(identical(other.matchedCauseOptionId, _this.matchedCauseOptionId) || other.matchedCauseOptionId == _this.matchedCauseOptionId)&&const DeepCollectionEquality().equals(other.chainSentences, _this.chainSentences)&&(identical(other.positive, _this.positive) || other.positive == _this.positive)&&(identical(other.limitation, _this.limitation) || other.limitation == _this.limitation)&&(identical(other.positiveAudioUrl, _this.positiveAudioUrl) || other.positiveAudioUrl == _this.positiveAudioUrl)&&(identical(other.limitationAudioUrl, _this.limitationAudioUrl) || other.limitationAudioUrl == _this.limitationAudioUrl)&&(identical(other.sentenceCorrect, _this.sentenceCorrect) || other.sentenceCorrect == _this.sentenceCorrect)&&(identical(other.correctSentenceIndex, _this.correctSentenceIndex) || other.correctSentenceIndex == _this.correctSentenceIndex)&&(identical(other.sourceSpan, _this.sourceSpan) || other.sourceSpan == _this.sourceSpan)&&(identical(other.tooLong, _this.tooLong) || other.tooLong == _this.tooLong)&&const DeepCollectionEquality().equals(other.missingMainOptionIds, _this.missingMainOptionIds)&&const DeepCollectionEquality().equals(other.modelKeptOptionIds, _this.modelKeptOptionIds)&&const DeepCollectionEquality().equals(other.modelSentenceAudioUrls, _this.modelSentenceAudioUrls)&&const DeepCollectionEquality().equals(other.explanations, _this.explanations)&&const DeepCollectionEquality().equals(other.edgeResults, _this.edgeResults));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ListeningAttemptResult;
  return Object.hashAll([runtimeType,_this.interactionId,_this.type,_this.matched,_this.feedback,_this.feedbackAudioUrl,_this.suggestedAnswer,const DeepCollectionEquality().hash(_this.replaySceneIndexes),_this.revealed,const DeepCollectionEquality().hash(_this.correctOrderOptionIds),_this.canRetry,_this.completed,_this.optionId,_this.correctOptionId,_this.revealHotspot,_this.revealImageUrl,_this.correctTruth,_this.sentenceAudioUrl,_this.sentenceWordTimings,_this.speaker,const DeepCollectionEquality().hash(_this.clueSpans),_this.explanation,_this.explanationAudioUrl,_this.revealEmotion,_this.matchedCauseOptionId,const DeepCollectionEquality().hash(_this.chainSentences),_this.positive,_this.limitation,_this.positiveAudioUrl,_this.limitationAudioUrl,_this.sentenceCorrect,_this.correctSentenceIndex,_this.sourceSpan,_this.tooLong,const DeepCollectionEquality().hash(_this.missingMainOptionIds),const DeepCollectionEquality().hash(_this.modelKeptOptionIds),const DeepCollectionEquality().hash(_this.modelSentenceAudioUrls),const DeepCollectionEquality().hash(_this.explanations),const DeepCollectionEquality().hash(_this.edgeResults)]);
}

@override
String toString() {
  final _this = this as ListeningAttemptResult;
  return 'ListeningAttemptResult(interactionId: ${_this.interactionId}, type: ${_this.type}, matched: ${_this.matched}, feedback: ${_this.feedback}, feedbackAudioUrl: ${_this.feedbackAudioUrl}, suggestedAnswer: ${_this.suggestedAnswer}, replaySceneIndexes: ${_this.replaySceneIndexes}, revealed: ${_this.revealed}, correctOrderOptionIds: ${_this.correctOrderOptionIds}, canRetry: ${_this.canRetry}, completed: ${_this.completed}, optionId: ${_this.optionId}, correctOptionId: ${_this.correctOptionId}, revealHotspot: ${_this.revealHotspot}, revealImageUrl: ${_this.revealImageUrl}, correctTruth: ${_this.correctTruth}, sentenceAudioUrl: ${_this.sentenceAudioUrl}, sentenceWordTimings: ${_this.sentenceWordTimings}, speaker: ${_this.speaker}, clueSpans: ${_this.clueSpans}, explanation: ${_this.explanation}, explanationAudioUrl: ${_this.explanationAudioUrl}, revealEmotion: ${_this.revealEmotion}, matchedCauseOptionId: ${_this.matchedCauseOptionId}, chainSentences: ${_this.chainSentences}, positive: ${_this.positive}, limitation: ${_this.limitation}, positiveAudioUrl: ${_this.positiveAudioUrl}, limitationAudioUrl: ${_this.limitationAudioUrl}, sentenceCorrect: ${_this.sentenceCorrect}, correctSentenceIndex: ${_this.correctSentenceIndex}, sourceSpan: ${_this.sourceSpan}, tooLong: ${_this.tooLong}, missingMainOptionIds: ${_this.missingMainOptionIds}, modelKeptOptionIds: ${_this.modelKeptOptionIds}, modelSentenceAudioUrls: ${_this.modelSentenceAudioUrls}, explanations: ${_this.explanations}, edgeResults: ${_this.edgeResults})';
}


}

/// @nodoc
abstract mixin class $ListeningAttemptResultCopyWith<$Res>  {
  factory $ListeningAttemptResultCopyWith(ListeningAttemptResult value, $Res Function(ListeningAttemptResult) _then) = _$ListeningAttemptResultCopyWithImpl;
@useResult
$Res call({
 int interactionId, String type, bool? matched, String? feedback, String? feedbackAudioUrl, String? suggestedAnswer, List<int> replaySceneIndexes, bool revealed, List<int>? correctOrderOptionIds, bool canRetry, bool completed, int? optionId, int? correctOptionId, ListeningHotspot? revealHotspot, String? revealImageUrl, bool? correctTruth, String? sentenceAudioUrl, String? sentenceWordTimings, String? speaker, List<ListeningClueSpan>? clueSpans, String? explanation, String? explanationAudioUrl, String? revealEmotion, int? matchedCauseOptionId, List<ListeningChainSentence>? chainSentences, String? positive, String? limitation, String? positiveAudioUrl, String? limitationAudioUrl, bool? sentenceCorrect, int? correctSentenceIndex, ListeningClueSpan? sourceSpan, bool? tooLong, List<int>? missingMainOptionIds, List<int>? modelKeptOptionIds, List<String>? modelSentenceAudioUrls, List<ListeningEditorExplanation>? explanations, List<ListeningEdgeResult>? edgeResults
});


$ListeningHotspotCopyWith<$Res>? get revealHotspot;$ListeningClueSpanCopyWith<$Res>? get sourceSpan;

}
/// @nodoc
class _$ListeningAttemptResultCopyWithImpl<$Res>
    implements $ListeningAttemptResultCopyWith<$Res> {
  _$ListeningAttemptResultCopyWithImpl(this._self, this._then);

  final ListeningAttemptResult _self;
  final $Res Function(ListeningAttemptResult) _then;

/// Create a copy of ListeningAttemptResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? interactionId = null,Object? type = null,Object? matched = freezed,Object? feedback = freezed,Object? feedbackAudioUrl = freezed,Object? suggestedAnswer = freezed,Object? replaySceneIndexes = null,Object? revealed = null,Object? correctOrderOptionIds = freezed,Object? canRetry = null,Object? completed = null,Object? optionId = freezed,Object? correctOptionId = freezed,Object? revealHotspot = freezed,Object? revealImageUrl = freezed,Object? correctTruth = freezed,Object? sentenceAudioUrl = freezed,Object? sentenceWordTimings = freezed,Object? speaker = freezed,Object? clueSpans = freezed,Object? explanation = freezed,Object? explanationAudioUrl = freezed,Object? revealEmotion = freezed,Object? matchedCauseOptionId = freezed,Object? chainSentences = freezed,Object? positive = freezed,Object? limitation = freezed,Object? positiveAudioUrl = freezed,Object? limitationAudioUrl = freezed,Object? sentenceCorrect = freezed,Object? correctSentenceIndex = freezed,Object? sourceSpan = freezed,Object? tooLong = freezed,Object? missingMainOptionIds = freezed,Object? modelKeptOptionIds = freezed,Object? modelSentenceAudioUrls = freezed,Object? explanations = freezed,Object? edgeResults = freezed,}) {
  return _then(ListeningAttemptResult(
interactionId: null == interactionId ? _self.interactionId : interactionId // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,matched: freezed == matched ? _self.matched : matched // ignore: cast_nullable_to_non_nullable
as bool?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,feedbackAudioUrl: freezed == feedbackAudioUrl ? _self.feedbackAudioUrl : feedbackAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,suggestedAnswer: freezed == suggestedAnswer ? _self.suggestedAnswer : suggestedAnswer // ignore: cast_nullable_to_non_nullable
as String?,replaySceneIndexes: null == replaySceneIndexes ? _self.replaySceneIndexes : replaySceneIndexes // ignore: cast_nullable_to_non_nullable
as List<int>,revealed: null == revealed ? _self.revealed : revealed // ignore: cast_nullable_to_non_nullable
as bool,correctOrderOptionIds: freezed == correctOrderOptionIds ? _self.correctOrderOptionIds : correctOrderOptionIds // ignore: cast_nullable_to_non_nullable
as List<int>?,canRetry: null == canRetry ? _self.canRetry : canRetry // ignore: cast_nullable_to_non_nullable
as bool,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,optionId: freezed == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as int?,correctOptionId: freezed == correctOptionId ? _self.correctOptionId : correctOptionId // ignore: cast_nullable_to_non_nullable
as int?,revealHotspot: freezed == revealHotspot ? _self.revealHotspot : revealHotspot // ignore: cast_nullable_to_non_nullable
as ListeningHotspot?,revealImageUrl: freezed == revealImageUrl ? _self.revealImageUrl : revealImageUrl // ignore: cast_nullable_to_non_nullable
as String?,correctTruth: freezed == correctTruth ? _self.correctTruth : correctTruth // ignore: cast_nullable_to_non_nullable
as bool?,sentenceAudioUrl: freezed == sentenceAudioUrl ? _self.sentenceAudioUrl : sentenceAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,sentenceWordTimings: freezed == sentenceWordTimings ? _self.sentenceWordTimings : sentenceWordTimings // ignore: cast_nullable_to_non_nullable
as String?,speaker: freezed == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String?,clueSpans: freezed == clueSpans ? _self.clueSpans : clueSpans // ignore: cast_nullable_to_non_nullable
as List<ListeningClueSpan>?,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,explanationAudioUrl: freezed == explanationAudioUrl ? _self.explanationAudioUrl : explanationAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,revealEmotion: freezed == revealEmotion ? _self.revealEmotion : revealEmotion // ignore: cast_nullable_to_non_nullable
as String?,matchedCauseOptionId: freezed == matchedCauseOptionId ? _self.matchedCauseOptionId : matchedCauseOptionId // ignore: cast_nullable_to_non_nullable
as int?,chainSentences: freezed == chainSentences ? _self.chainSentences : chainSentences // ignore: cast_nullable_to_non_nullable
as List<ListeningChainSentence>?,positive: freezed == positive ? _self.positive : positive // ignore: cast_nullable_to_non_nullable
as String?,limitation: freezed == limitation ? _self.limitation : limitation // ignore: cast_nullable_to_non_nullable
as String?,positiveAudioUrl: freezed == positiveAudioUrl ? _self.positiveAudioUrl : positiveAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,limitationAudioUrl: freezed == limitationAudioUrl ? _self.limitationAudioUrl : limitationAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,sentenceCorrect: freezed == sentenceCorrect ? _self.sentenceCorrect : sentenceCorrect // ignore: cast_nullable_to_non_nullable
as bool?,correctSentenceIndex: freezed == correctSentenceIndex ? _self.correctSentenceIndex : correctSentenceIndex // ignore: cast_nullable_to_non_nullable
as int?,sourceSpan: freezed == sourceSpan ? _self.sourceSpan : sourceSpan // ignore: cast_nullable_to_non_nullable
as ListeningClueSpan?,tooLong: freezed == tooLong ? _self.tooLong : tooLong // ignore: cast_nullable_to_non_nullable
as bool?,missingMainOptionIds: freezed == missingMainOptionIds ? _self.missingMainOptionIds : missingMainOptionIds // ignore: cast_nullable_to_non_nullable
as List<int>?,modelKeptOptionIds: freezed == modelKeptOptionIds ? _self.modelKeptOptionIds : modelKeptOptionIds // ignore: cast_nullable_to_non_nullable
as List<int>?,modelSentenceAudioUrls: freezed == modelSentenceAudioUrls ? _self.modelSentenceAudioUrls : modelSentenceAudioUrls // ignore: cast_nullable_to_non_nullable
as List<String>?,explanations: freezed == explanations ? _self.explanations : explanations // ignore: cast_nullable_to_non_nullable
as List<ListeningEditorExplanation>?,edgeResults: freezed == edgeResults ? _self.edgeResults : edgeResults // ignore: cast_nullable_to_non_nullable
as List<ListeningEdgeResult>?,
  ));
}
/// Create a copy of ListeningAttemptResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListeningHotspotCopyWith<$Res>? get revealHotspot {
    if (_self.revealHotspot == null) {
    return null;
  }

  return $ListeningHotspotCopyWith<$Res>(_self.revealHotspot!, (value) {
    return _then(_self.copyWith(revealHotspot: value));
  });
}/// Create a copy of ListeningAttemptResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListeningClueSpanCopyWith<$Res>? get sourceSpan {
    if (_self.sourceSpan == null) {
    return null;
  }

  return $ListeningClueSpanCopyWith<$Res>(_self.sourceSpan!, (value) {
    return _then(_self.copyWith(sourceSpan: value));
  });
}
}


/// Adds pattern-matching-related methods to [ListeningAttemptResult].
extension ListeningAttemptResultPatterns on ListeningAttemptResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ListeningAttemptResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ListeningAttemptResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ListeningAttemptResult value)  $default,){
final _that = this;
switch (_that) {
case _ListeningAttemptResult():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ListeningAttemptResult value)?  $default,){
final _that = this;
switch (_that) {
case _ListeningAttemptResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int interactionId,  String type,  bool? matched,  String? feedback,  String? feedbackAudioUrl,  String? suggestedAnswer,  List<int> replaySceneIndexes,  bool revealed,  List<int>? correctOrderOptionIds,  bool canRetry,  bool completed,  int? optionId,  int? correctOptionId,  ListeningHotspot? revealHotspot,  String? revealImageUrl,  bool? correctTruth,  String? sentenceAudioUrl,  String? sentenceWordTimings,  String? speaker,  List<ListeningClueSpan>? clueSpans,  String? explanation,  String? explanationAudioUrl,  String? revealEmotion,  int? matchedCauseOptionId,  List<ListeningChainSentence>? chainSentences,  String? positive,  String? limitation,  String? positiveAudioUrl,  String? limitationAudioUrl,  bool? sentenceCorrect,  int? correctSentenceIndex,  ListeningClueSpan? sourceSpan,  bool? tooLong,  List<int>? missingMainOptionIds,  List<int>? modelKeptOptionIds,  List<String>? modelSentenceAudioUrls,  List<ListeningEditorExplanation>? explanations,  List<ListeningEdgeResult>? edgeResults)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ListeningAttemptResult() when $default != null:
return $default(_that.interactionId,_that.type,_that.matched,_that.feedback,_that.feedbackAudioUrl,_that.suggestedAnswer,_that.replaySceneIndexes,_that.revealed,_that.correctOrderOptionIds,_that.canRetry,_that.completed,_that.optionId,_that.correctOptionId,_that.revealHotspot,_that.revealImageUrl,_that.correctTruth,_that.sentenceAudioUrl,_that.sentenceWordTimings,_that.speaker,_that.clueSpans,_that.explanation,_that.explanationAudioUrl,_that.revealEmotion,_that.matchedCauseOptionId,_that.chainSentences,_that.positive,_that.limitation,_that.positiveAudioUrl,_that.limitationAudioUrl,_that.sentenceCorrect,_that.correctSentenceIndex,_that.sourceSpan,_that.tooLong,_that.missingMainOptionIds,_that.modelKeptOptionIds,_that.modelSentenceAudioUrls,_that.explanations,_that.edgeResults);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int interactionId,  String type,  bool? matched,  String? feedback,  String? feedbackAudioUrl,  String? suggestedAnswer,  List<int> replaySceneIndexes,  bool revealed,  List<int>? correctOrderOptionIds,  bool canRetry,  bool completed,  int? optionId,  int? correctOptionId,  ListeningHotspot? revealHotspot,  String? revealImageUrl,  bool? correctTruth,  String? sentenceAudioUrl,  String? sentenceWordTimings,  String? speaker,  List<ListeningClueSpan>? clueSpans,  String? explanation,  String? explanationAudioUrl,  String? revealEmotion,  int? matchedCauseOptionId,  List<ListeningChainSentence>? chainSentences,  String? positive,  String? limitation,  String? positiveAudioUrl,  String? limitationAudioUrl,  bool? sentenceCorrect,  int? correctSentenceIndex,  ListeningClueSpan? sourceSpan,  bool? tooLong,  List<int>? missingMainOptionIds,  List<int>? modelKeptOptionIds,  List<String>? modelSentenceAudioUrls,  List<ListeningEditorExplanation>? explanations,  List<ListeningEdgeResult>? edgeResults)  $default,) {final _that = this;
switch (_that) {
case _ListeningAttemptResult():
return $default(_that.interactionId,_that.type,_that.matched,_that.feedback,_that.feedbackAudioUrl,_that.suggestedAnswer,_that.replaySceneIndexes,_that.revealed,_that.correctOrderOptionIds,_that.canRetry,_that.completed,_that.optionId,_that.correctOptionId,_that.revealHotspot,_that.revealImageUrl,_that.correctTruth,_that.sentenceAudioUrl,_that.sentenceWordTimings,_that.speaker,_that.clueSpans,_that.explanation,_that.explanationAudioUrl,_that.revealEmotion,_that.matchedCauseOptionId,_that.chainSentences,_that.positive,_that.limitation,_that.positiveAudioUrl,_that.limitationAudioUrl,_that.sentenceCorrect,_that.correctSentenceIndex,_that.sourceSpan,_that.tooLong,_that.missingMainOptionIds,_that.modelKeptOptionIds,_that.modelSentenceAudioUrls,_that.explanations,_that.edgeResults);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int interactionId,  String type,  bool? matched,  String? feedback,  String? feedbackAudioUrl,  String? suggestedAnswer,  List<int> replaySceneIndexes,  bool revealed,  List<int>? correctOrderOptionIds,  bool canRetry,  bool completed,  int? optionId,  int? correctOptionId,  ListeningHotspot? revealHotspot,  String? revealImageUrl,  bool? correctTruth,  String? sentenceAudioUrl,  String? sentenceWordTimings,  String? speaker,  List<ListeningClueSpan>? clueSpans,  String? explanation,  String? explanationAudioUrl,  String? revealEmotion,  int? matchedCauseOptionId,  List<ListeningChainSentence>? chainSentences,  String? positive,  String? limitation,  String? positiveAudioUrl,  String? limitationAudioUrl,  bool? sentenceCorrect,  int? correctSentenceIndex,  ListeningClueSpan? sourceSpan,  bool? tooLong,  List<int>? missingMainOptionIds,  List<int>? modelKeptOptionIds,  List<String>? modelSentenceAudioUrls,  List<ListeningEditorExplanation>? explanations,  List<ListeningEdgeResult>? edgeResults)?  $default,) {final _that = this;
switch (_that) {
case _ListeningAttemptResult() when $default != null:
return $default(_that.interactionId,_that.type,_that.matched,_that.feedback,_that.feedbackAudioUrl,_that.suggestedAnswer,_that.replaySceneIndexes,_that.revealed,_that.correctOrderOptionIds,_that.canRetry,_that.completed,_that.optionId,_that.correctOptionId,_that.revealHotspot,_that.revealImageUrl,_that.correctTruth,_that.sentenceAudioUrl,_that.sentenceWordTimings,_that.speaker,_that.clueSpans,_that.explanation,_that.explanationAudioUrl,_that.revealEmotion,_that.matchedCauseOptionId,_that.chainSentences,_that.positive,_that.limitation,_that.positiveAudioUrl,_that.limitationAudioUrl,_that.sentenceCorrect,_that.correctSentenceIndex,_that.sourceSpan,_that.tooLong,_that.missingMainOptionIds,_that.modelKeptOptionIds,_that.modelSentenceAudioUrls,_that.explanations,_that.edgeResults);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ListeningAttemptResult implements ListeningAttemptResult {
  const _ListeningAttemptResult({required this.interactionId, this.type = '', this.matched, this.feedback, this.feedbackAudioUrl, this.suggestedAnswer,  List<int> replaySceneIndexes = const <int>[], this.revealed = false,  List<int>? correctOrderOptionIds, this.canRetry = false, this.completed = false, this.optionId, this.correctOptionId, this.revealHotspot, this.revealImageUrl, this.correctTruth, this.sentenceAudioUrl, this.sentenceWordTimings, this.speaker,  List<ListeningClueSpan>? clueSpans, this.explanation, this.explanationAudioUrl, this.revealEmotion, this.matchedCauseOptionId,  List<ListeningChainSentence>? chainSentences, this.positive, this.limitation, this.positiveAudioUrl, this.limitationAudioUrl, this.sentenceCorrect, this.correctSentenceIndex, this.sourceSpan, this.tooLong,  List<int>? missingMainOptionIds,  List<int>? modelKeptOptionIds,  List<String>? modelSentenceAudioUrls,  List<ListeningEditorExplanation>? explanations,  List<ListeningEdgeResult>? edgeResults}): _replaySceneIndexes = replaySceneIndexes,_correctOrderOptionIds = correctOrderOptionIds,_clueSpans = clueSpans,_chainSentences = chainSentences,_missingMainOptionIds = missingMainOptionIds,_modelKeptOptionIds = modelKeptOptionIds,_modelSentenceAudioUrls = modelSentenceAudioUrls,_explanations = explanations,_edgeResults = edgeResults;
  factory _ListeningAttemptResult.fromJson(Map<String, dynamic> json) => _$ListeningAttemptResultFromJson(json);

@override final  int interactionId;
@override@JsonKey() final  String type;
@override final  bool? matched;
@override final  String? feedback;
@override final  String? feedbackAudioUrl;
@override final  String? suggestedAnswer;
 final  List<int> _replaySceneIndexes;
@override@JsonKey() List<int> get replaySceneIndexes {
  if (_replaySceneIndexes is EqualUnmodifiableListView) return _replaySceneIndexes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_replaySceneIndexes);
}

@override@JsonKey() final  bool revealed;
 final  List<int>? _correctOrderOptionIds;
@override List<int>? get correctOrderOptionIds {
  final value = _correctOrderOptionIds;
  if (value == null) return null;
  if (_correctOrderOptionIds is EqualUnmodifiableListView) return _correctOrderOptionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// true: chưa đúng và còn được thử lại; false: đã xong.
@override@JsonKey() final  bool canRetry;
/// TrueFalse: xong cả 2 câu; CauseEffect: xong cả 3 thẻ; tuổi 7: xong tương tác.
@override@JsonKey() final  bool completed;
@override final  int? optionId;
@override final  int? correctOptionId;
@override final  ListeningHotspot? revealHotspot;
@override final  String? revealImageUrl;
@override final  bool? correctTruth;
@override final  String? sentenceAudioUrl;
@override final  String? sentenceWordTimings;
@override final  String? speaker;
 final  List<ListeningClueSpan>? _clueSpans;
@override List<ListeningClueSpan>? get clueSpans {
  final value = _clueSpans;
  if (value == null) return null;
  if (_clueSpans is EqualUnmodifiableListView) return _clueSpans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? explanation;
@override final  String? explanationAudioUrl;
@override final  String? revealEmotion;
@override final  int? matchedCauseOptionId;
 final  List<ListeningChainSentence>? _chainSentences;
@override List<ListeningChainSentence>? get chainSentences {
  final value = _chainSentences;
  if (value == null) return null;
  if (_chainSentences is EqualUnmodifiableListView) return _chainSentences;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? positive;
@override final  String? limitation;
@override final  String? positiveAudioUrl;
@override final  String? limitationAudioUrl;
@override final  bool? sentenceCorrect;
@override final  int? correctSentenceIndex;
@override final  ListeningClueSpan? sourceSpan;
@override final  bool? tooLong;
 final  List<int>? _missingMainOptionIds;
@override List<int>? get missingMainOptionIds {
  final value = _missingMainOptionIds;
  if (value == null) return null;
  if (_missingMainOptionIds is EqualUnmodifiableListView) return _missingMainOptionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<int>? _modelKeptOptionIds;
@override List<int>? get modelKeptOptionIds {
  final value = _modelKeptOptionIds;
  if (value == null) return null;
  if (_modelKeptOptionIds is EqualUnmodifiableListView) return _modelKeptOptionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _modelSentenceAudioUrls;
@override List<String>? get modelSentenceAudioUrls {
  final value = _modelSentenceAudioUrls;
  if (value == null) return null;
  if (_modelSentenceAudioUrls is EqualUnmodifiableListView) return _modelSentenceAudioUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<ListeningEditorExplanation>? _explanations;
@override List<ListeningEditorExplanation>? get explanations {
  final value = _explanations;
  if (value == null) return null;
  if (_explanations is EqualUnmodifiableListView) return _explanations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<ListeningEdgeResult>? _edgeResults;
@override List<ListeningEdgeResult>? get edgeResults {
  final value = _edgeResults;
  if (value == null) return null;
  if (_edgeResults is EqualUnmodifiableListView) return _edgeResults;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of ListeningAttemptResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ListeningAttemptResultCopyWith<_ListeningAttemptResult> get copyWith => __$ListeningAttemptResultCopyWithImpl<_ListeningAttemptResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ListeningAttemptResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ListeningAttemptResult&&(identical(other.interactionId, interactionId) || other.interactionId == interactionId)&&(identical(other.type, type) || other.type == type)&&(identical(other.matched, matched) || other.matched == matched)&&(identical(other.feedback, feedback) || other.feedback == feedback)&&(identical(other.feedbackAudioUrl, feedbackAudioUrl) || other.feedbackAudioUrl == feedbackAudioUrl)&&(identical(other.suggestedAnswer, suggestedAnswer) || other.suggestedAnswer == suggestedAnswer)&&const DeepCollectionEquality().equals(other.replaySceneIndexes, _replaySceneIndexes)&&(identical(other.revealed, revealed) || other.revealed == revealed)&&const DeepCollectionEquality().equals(other.correctOrderOptionIds, _correctOrderOptionIds)&&(identical(other.canRetry, canRetry) || other.canRetry == canRetry)&&(identical(other.completed, completed) || other.completed == completed)&&(identical(other.optionId, optionId) || other.optionId == optionId)&&(identical(other.correctOptionId, correctOptionId) || other.correctOptionId == correctOptionId)&&(identical(other.revealHotspot, revealHotspot) || other.revealHotspot == revealHotspot)&&(identical(other.revealImageUrl, revealImageUrl) || other.revealImageUrl == revealImageUrl)&&(identical(other.correctTruth, correctTruth) || other.correctTruth == correctTruth)&&(identical(other.sentenceAudioUrl, sentenceAudioUrl) || other.sentenceAudioUrl == sentenceAudioUrl)&&(identical(other.sentenceWordTimings, sentenceWordTimings) || other.sentenceWordTimings == sentenceWordTimings)&&(identical(other.speaker, speaker) || other.speaker == speaker)&&const DeepCollectionEquality().equals(other.clueSpans, _clueSpans)&&(identical(other.explanation, explanation) || other.explanation == explanation)&&(identical(other.explanationAudioUrl, explanationAudioUrl) || other.explanationAudioUrl == explanationAudioUrl)&&(identical(other.revealEmotion, revealEmotion) || other.revealEmotion == revealEmotion)&&(identical(other.matchedCauseOptionId, matchedCauseOptionId) || other.matchedCauseOptionId == matchedCauseOptionId)&&const DeepCollectionEquality().equals(other.chainSentences, _chainSentences)&&(identical(other.positive, positive) || other.positive == positive)&&(identical(other.limitation, limitation) || other.limitation == limitation)&&(identical(other.positiveAudioUrl, positiveAudioUrl) || other.positiveAudioUrl == positiveAudioUrl)&&(identical(other.limitationAudioUrl, limitationAudioUrl) || other.limitationAudioUrl == limitationAudioUrl)&&(identical(other.sentenceCorrect, sentenceCorrect) || other.sentenceCorrect == sentenceCorrect)&&(identical(other.correctSentenceIndex, correctSentenceIndex) || other.correctSentenceIndex == correctSentenceIndex)&&(identical(other.sourceSpan, sourceSpan) || other.sourceSpan == sourceSpan)&&(identical(other.tooLong, tooLong) || other.tooLong == tooLong)&&const DeepCollectionEquality().equals(other.missingMainOptionIds, _missingMainOptionIds)&&const DeepCollectionEquality().equals(other.modelKeptOptionIds, _modelKeptOptionIds)&&const DeepCollectionEquality().equals(other.modelSentenceAudioUrls, _modelSentenceAudioUrls)&&const DeepCollectionEquality().equals(other.explanations, _explanations)&&const DeepCollectionEquality().equals(other.edgeResults, _edgeResults));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,interactionId,type,matched,feedback,feedbackAudioUrl,suggestedAnswer,const DeepCollectionEquality().hash(_replaySceneIndexes),revealed,const DeepCollectionEquality().hash(_correctOrderOptionIds),canRetry,completed,optionId,correctOptionId,revealHotspot,revealImageUrl,correctTruth,sentenceAudioUrl,sentenceWordTimings,speaker,const DeepCollectionEquality().hash(_clueSpans),explanation,explanationAudioUrl,revealEmotion,matchedCauseOptionId,const DeepCollectionEquality().hash(_chainSentences),positive,limitation,positiveAudioUrl,limitationAudioUrl,sentenceCorrect,correctSentenceIndex,sourceSpan,tooLong,const DeepCollectionEquality().hash(_missingMainOptionIds),const DeepCollectionEquality().hash(_modelKeptOptionIds),const DeepCollectionEquality().hash(_modelSentenceAudioUrls),const DeepCollectionEquality().hash(_explanations),const DeepCollectionEquality().hash(_edgeResults)]);
}

@override
String toString() {
    return 'ListeningAttemptResult(interactionId: $interactionId, type: $type, matched: $matched, feedback: $feedback, feedbackAudioUrl: $feedbackAudioUrl, suggestedAnswer: $suggestedAnswer, replaySceneIndexes: $replaySceneIndexes, revealed: $revealed, correctOrderOptionIds: $correctOrderOptionIds, canRetry: $canRetry, completed: $completed, optionId: $optionId, correctOptionId: $correctOptionId, revealHotspot: $revealHotspot, revealImageUrl: $revealImageUrl, correctTruth: $correctTruth, sentenceAudioUrl: $sentenceAudioUrl, sentenceWordTimings: $sentenceWordTimings, speaker: $speaker, clueSpans: $clueSpans, explanation: $explanation, explanationAudioUrl: $explanationAudioUrl, revealEmotion: $revealEmotion, matchedCauseOptionId: $matchedCauseOptionId, chainSentences: $chainSentences, positive: $positive, limitation: $limitation, positiveAudioUrl: $positiveAudioUrl, limitationAudioUrl: $limitationAudioUrl, sentenceCorrect: $sentenceCorrect, correctSentenceIndex: $correctSentenceIndex, sourceSpan: $sourceSpan, tooLong: $tooLong, missingMainOptionIds: $missingMainOptionIds, modelKeptOptionIds: $modelKeptOptionIds, modelSentenceAudioUrls: $modelSentenceAudioUrls, explanations: $explanations, edgeResults: $edgeResults)';
}


}

/// @nodoc
abstract mixin class _$ListeningAttemptResultCopyWith<$Res> implements $ListeningAttemptResultCopyWith<$Res> {
  factory _$ListeningAttemptResultCopyWith(_ListeningAttemptResult value, $Res Function(_ListeningAttemptResult) _then) = __$ListeningAttemptResultCopyWithImpl;
@override @useResult
$Res call({
 int interactionId, String type, bool? matched, String? feedback, String? feedbackAudioUrl, String? suggestedAnswer, List<int> replaySceneIndexes, bool revealed, List<int>? correctOrderOptionIds, bool canRetry, bool completed, int? optionId, int? correctOptionId, ListeningHotspot? revealHotspot, String? revealImageUrl, bool? correctTruth, String? sentenceAudioUrl, String? sentenceWordTimings, String? speaker, List<ListeningClueSpan>? clueSpans, String? explanation, String? explanationAudioUrl, String? revealEmotion, int? matchedCauseOptionId, List<ListeningChainSentence>? chainSentences, String? positive, String? limitation, String? positiveAudioUrl, String? limitationAudioUrl, bool? sentenceCorrect, int? correctSentenceIndex, ListeningClueSpan? sourceSpan, bool? tooLong, List<int>? missingMainOptionIds, List<int>? modelKeptOptionIds, List<String>? modelSentenceAudioUrls, List<ListeningEditorExplanation>? explanations, List<ListeningEdgeResult>? edgeResults
});


@override $ListeningHotspotCopyWith<$Res>? get revealHotspot;@override $ListeningClueSpanCopyWith<$Res>? get sourceSpan;

}
/// @nodoc
class __$ListeningAttemptResultCopyWithImpl<$Res>
    implements _$ListeningAttemptResultCopyWith<$Res> {
  __$ListeningAttemptResultCopyWithImpl(this._self, this._then);

  final _ListeningAttemptResult _self;
  final $Res Function(_ListeningAttemptResult) _then;

/// Create a copy of ListeningAttemptResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? interactionId = null,Object? type = null,Object? matched = freezed,Object? feedback = freezed,Object? feedbackAudioUrl = freezed,Object? suggestedAnswer = freezed,Object? replaySceneIndexes = null,Object? revealed = null,Object? correctOrderOptionIds = freezed,Object? canRetry = null,Object? completed = null,Object? optionId = freezed,Object? correctOptionId = freezed,Object? revealHotspot = freezed,Object? revealImageUrl = freezed,Object? correctTruth = freezed,Object? sentenceAudioUrl = freezed,Object? sentenceWordTimings = freezed,Object? speaker = freezed,Object? clueSpans = freezed,Object? explanation = freezed,Object? explanationAudioUrl = freezed,Object? revealEmotion = freezed,Object? matchedCauseOptionId = freezed,Object? chainSentences = freezed,Object? positive = freezed,Object? limitation = freezed,Object? positiveAudioUrl = freezed,Object? limitationAudioUrl = freezed,Object? sentenceCorrect = freezed,Object? correctSentenceIndex = freezed,Object? sourceSpan = freezed,Object? tooLong = freezed,Object? missingMainOptionIds = freezed,Object? modelKeptOptionIds = freezed,Object? modelSentenceAudioUrls = freezed,Object? explanations = freezed,Object? edgeResults = freezed,}) {
  return _then(_ListeningAttemptResult(
interactionId: null == interactionId ? _self.interactionId : interactionId // ignore: cast_nullable_to_non_nullable
as int,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String,matched: freezed == matched ? _self.matched : matched // ignore: cast_nullable_to_non_nullable
as bool?,feedback: freezed == feedback ? _self.feedback : feedback // ignore: cast_nullable_to_non_nullable
as String?,feedbackAudioUrl: freezed == feedbackAudioUrl ? _self.feedbackAudioUrl : feedbackAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,suggestedAnswer: freezed == suggestedAnswer ? _self.suggestedAnswer : suggestedAnswer // ignore: cast_nullable_to_non_nullable
as String?,replaySceneIndexes: null == replaySceneIndexes ? _self._replaySceneIndexes : replaySceneIndexes // ignore: cast_nullable_to_non_nullable
as List<int>,revealed: null == revealed ? _self.revealed : revealed // ignore: cast_nullable_to_non_nullable
as bool,correctOrderOptionIds: freezed == correctOrderOptionIds ? _self._correctOrderOptionIds : correctOrderOptionIds // ignore: cast_nullable_to_non_nullable
as List<int>?,canRetry: null == canRetry ? _self.canRetry : canRetry // ignore: cast_nullable_to_non_nullable
as bool,completed: null == completed ? _self.completed : completed // ignore: cast_nullable_to_non_nullable
as bool,optionId: freezed == optionId ? _self.optionId : optionId // ignore: cast_nullable_to_non_nullable
as int?,correctOptionId: freezed == correctOptionId ? _self.correctOptionId : correctOptionId // ignore: cast_nullable_to_non_nullable
as int?,revealHotspot: freezed == revealHotspot ? _self.revealHotspot : revealHotspot // ignore: cast_nullable_to_non_nullable
as ListeningHotspot?,revealImageUrl: freezed == revealImageUrl ? _self.revealImageUrl : revealImageUrl // ignore: cast_nullable_to_non_nullable
as String?,correctTruth: freezed == correctTruth ? _self.correctTruth : correctTruth // ignore: cast_nullable_to_non_nullable
as bool?,sentenceAudioUrl: freezed == sentenceAudioUrl ? _self.sentenceAudioUrl : sentenceAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,sentenceWordTimings: freezed == sentenceWordTimings ? _self.sentenceWordTimings : sentenceWordTimings // ignore: cast_nullable_to_non_nullable
as String?,speaker: freezed == speaker ? _self.speaker : speaker // ignore: cast_nullable_to_non_nullable
as String?,clueSpans: freezed == clueSpans ? _self._clueSpans : clueSpans // ignore: cast_nullable_to_non_nullable
as List<ListeningClueSpan>?,explanation: freezed == explanation ? _self.explanation : explanation // ignore: cast_nullable_to_non_nullable
as String?,explanationAudioUrl: freezed == explanationAudioUrl ? _self.explanationAudioUrl : explanationAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,revealEmotion: freezed == revealEmotion ? _self.revealEmotion : revealEmotion // ignore: cast_nullable_to_non_nullable
as String?,matchedCauseOptionId: freezed == matchedCauseOptionId ? _self.matchedCauseOptionId : matchedCauseOptionId // ignore: cast_nullable_to_non_nullable
as int?,chainSentences: freezed == chainSentences ? _self._chainSentences : chainSentences // ignore: cast_nullable_to_non_nullable
as List<ListeningChainSentence>?,positive: freezed == positive ? _self.positive : positive // ignore: cast_nullable_to_non_nullable
as String?,limitation: freezed == limitation ? _self.limitation : limitation // ignore: cast_nullable_to_non_nullable
as String?,positiveAudioUrl: freezed == positiveAudioUrl ? _self.positiveAudioUrl : positiveAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,limitationAudioUrl: freezed == limitationAudioUrl ? _self.limitationAudioUrl : limitationAudioUrl // ignore: cast_nullable_to_non_nullable
as String?,sentenceCorrect: freezed == sentenceCorrect ? _self.sentenceCorrect : sentenceCorrect // ignore: cast_nullable_to_non_nullable
as bool?,correctSentenceIndex: freezed == correctSentenceIndex ? _self.correctSentenceIndex : correctSentenceIndex // ignore: cast_nullable_to_non_nullable
as int?,sourceSpan: freezed == sourceSpan ? _self.sourceSpan : sourceSpan // ignore: cast_nullable_to_non_nullable
as ListeningClueSpan?,tooLong: freezed == tooLong ? _self.tooLong : tooLong // ignore: cast_nullable_to_non_nullable
as bool?,missingMainOptionIds: freezed == missingMainOptionIds ? _self._missingMainOptionIds : missingMainOptionIds // ignore: cast_nullable_to_non_nullable
as List<int>?,modelKeptOptionIds: freezed == modelKeptOptionIds ? _self._modelKeptOptionIds : modelKeptOptionIds // ignore: cast_nullable_to_non_nullable
as List<int>?,modelSentenceAudioUrls: freezed == modelSentenceAudioUrls ? _self._modelSentenceAudioUrls : modelSentenceAudioUrls // ignore: cast_nullable_to_non_nullable
as List<String>?,explanations: freezed == explanations ? _self._explanations : explanations // ignore: cast_nullable_to_non_nullable
as List<ListeningEditorExplanation>?,edgeResults: freezed == edgeResults ? _self._edgeResults : edgeResults // ignore: cast_nullable_to_non_nullable
as List<ListeningEdgeResult>?,
  ));
}

/// Create a copy of ListeningAttemptResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListeningHotspotCopyWith<$Res>? get revealHotspot {
    if (_self.revealHotspot == null) {
    return null;
  }

  return $ListeningHotspotCopyWith<$Res>(_self.revealHotspot!, (value) {
    return _then(_self.copyWith(revealHotspot: value));
  });
}/// Create a copy of ListeningAttemptResult
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ListeningClueSpanCopyWith<$Res>? get sourceSpan {
    if (_self.sourceSpan == null) {
    return null;
  }

  return $ListeningClueSpanCopyWith<$Res>(_self.sourceSpan!, (value) {
    return _then(_self.copyWith(sourceSpan: value));
  });
}
}

// dart format on
