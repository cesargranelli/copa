// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'aposta.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Aposta {

 String get awayLogo; int? get awayScore; String get awaySlug; String get awayTeam; String get formatedStartDate; String get homeLogo; int? get homeScore; String get homeSlug; String get homeTeam; int get id; int get round; String get nickname; bool get saved; String get slug; String get startTime; int get startTimeStamp; String? get update;
/// Create a copy of Aposta
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ApostaCopyWith<Aposta> get copyWith => _$ApostaCopyWithImpl<Aposta>(this as Aposta, _$identity);

  /// Serializes this Aposta to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Aposta&&(identical(other.awayLogo, awayLogo) || other.awayLogo == awayLogo)&&(identical(other.awayScore, awayScore) || other.awayScore == awayScore)&&(identical(other.awaySlug, awaySlug) || other.awaySlug == awaySlug)&&(identical(other.awayTeam, awayTeam) || other.awayTeam == awayTeam)&&(identical(other.formatedStartDate, formatedStartDate) || other.formatedStartDate == formatedStartDate)&&(identical(other.homeLogo, homeLogo) || other.homeLogo == homeLogo)&&(identical(other.homeScore, homeScore) || other.homeScore == homeScore)&&(identical(other.homeSlug, homeSlug) || other.homeSlug == homeSlug)&&(identical(other.homeTeam, homeTeam) || other.homeTeam == homeTeam)&&(identical(other.id, id) || other.id == id)&&(identical(other.round, round) || other.round == round)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.startTimeStamp, startTimeStamp) || other.startTimeStamp == startTimeStamp)&&(identical(other.update, update) || other.update == update));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,awayLogo,awayScore,awaySlug,awayTeam,formatedStartDate,homeLogo,homeScore,homeSlug,homeTeam,id,round,nickname,saved,slug,startTime,startTimeStamp,update);

@override
String toString() {
  return 'Aposta(awayLogo: $awayLogo, awayScore: $awayScore, awaySlug: $awaySlug, awayTeam: $awayTeam, formatedStartDate: $formatedStartDate, homeLogo: $homeLogo, homeScore: $homeScore, homeSlug: $homeSlug, homeTeam: $homeTeam, id: $id, round: $round, nickname: $nickname, saved: $saved, slug: $slug, startTime: $startTime, startTimeStamp: $startTimeStamp, update: $update)';
}


}

/// @nodoc
abstract mixin class $ApostaCopyWith<$Res>  {
  factory $ApostaCopyWith(Aposta value, $Res Function(Aposta) _then) = _$ApostaCopyWithImpl;
@useResult
$Res call({
 String awayLogo, int? awayScore, String awaySlug, String awayTeam, String formatedStartDate, String homeLogo, int? homeScore, String homeSlug, String homeTeam, int id, int round, String nickname, bool saved, String slug, String startTime, int startTimeStamp, String? update
});




}
/// @nodoc
class _$ApostaCopyWithImpl<$Res>
    implements $ApostaCopyWith<$Res> {
  _$ApostaCopyWithImpl(this._self, this._then);

  final Aposta _self;
  final $Res Function(Aposta) _then;

/// Create a copy of Aposta
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? awayLogo = null,Object? awayScore = freezed,Object? awaySlug = null,Object? awayTeam = null,Object? formatedStartDate = null,Object? homeLogo = null,Object? homeScore = freezed,Object? homeSlug = null,Object? homeTeam = null,Object? id = null,Object? round = null,Object? nickname = null,Object? saved = null,Object? slug = null,Object? startTime = null,Object? startTimeStamp = null,Object? update = freezed,}) {
  return _then(_self.copyWith(
awayLogo: null == awayLogo ? _self.awayLogo : awayLogo // ignore: cast_nullable_to_non_nullable
as String,awayScore: freezed == awayScore ? _self.awayScore : awayScore // ignore: cast_nullable_to_non_nullable
as int?,awaySlug: null == awaySlug ? _self.awaySlug : awaySlug // ignore: cast_nullable_to_non_nullable
as String,awayTeam: null == awayTeam ? _self.awayTeam : awayTeam // ignore: cast_nullable_to_non_nullable
as String,formatedStartDate: null == formatedStartDate ? _self.formatedStartDate : formatedStartDate // ignore: cast_nullable_to_non_nullable
as String,homeLogo: null == homeLogo ? _self.homeLogo : homeLogo // ignore: cast_nullable_to_non_nullable
as String,homeScore: freezed == homeScore ? _self.homeScore : homeScore // ignore: cast_nullable_to_non_nullable
as int?,homeSlug: null == homeSlug ? _self.homeSlug : homeSlug // ignore: cast_nullable_to_non_nullable
as String,homeTeam: null == homeTeam ? _self.homeTeam : homeTeam // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,startTimeStamp: null == startTimeStamp ? _self.startTimeStamp : startTimeStamp // ignore: cast_nullable_to_non_nullable
as int,update: freezed == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [Aposta].
extension ApostaPatterns on Aposta {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Aposta value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Aposta() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Aposta value)  $default,){
final _that = this;
switch (_that) {
case _Aposta():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Aposta value)?  $default,){
final _that = this;
switch (_that) {
case _Aposta() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String awayLogo,  int? awayScore,  String awaySlug,  String awayTeam,  String formatedStartDate,  String homeLogo,  int? homeScore,  String homeSlug,  String homeTeam,  int id,  int round,  String nickname,  bool saved,  String slug,  String startTime,  int startTimeStamp,  String? update)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Aposta() when $default != null:
return $default(_that.awayLogo,_that.awayScore,_that.awaySlug,_that.awayTeam,_that.formatedStartDate,_that.homeLogo,_that.homeScore,_that.homeSlug,_that.homeTeam,_that.id,_that.round,_that.nickname,_that.saved,_that.slug,_that.startTime,_that.startTimeStamp,_that.update);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String awayLogo,  int? awayScore,  String awaySlug,  String awayTeam,  String formatedStartDate,  String homeLogo,  int? homeScore,  String homeSlug,  String homeTeam,  int id,  int round,  String nickname,  bool saved,  String slug,  String startTime,  int startTimeStamp,  String? update)  $default,) {final _that = this;
switch (_that) {
case _Aposta():
return $default(_that.awayLogo,_that.awayScore,_that.awaySlug,_that.awayTeam,_that.formatedStartDate,_that.homeLogo,_that.homeScore,_that.homeSlug,_that.homeTeam,_that.id,_that.round,_that.nickname,_that.saved,_that.slug,_that.startTime,_that.startTimeStamp,_that.update);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String awayLogo,  int? awayScore,  String awaySlug,  String awayTeam,  String formatedStartDate,  String homeLogo,  int? homeScore,  String homeSlug,  String homeTeam,  int id,  int round,  String nickname,  bool saved,  String slug,  String startTime,  int startTimeStamp,  String? update)?  $default,) {final _that = this;
switch (_that) {
case _Aposta() when $default != null:
return $default(_that.awayLogo,_that.awayScore,_that.awaySlug,_that.awayTeam,_that.formatedStartDate,_that.homeLogo,_that.homeScore,_that.homeSlug,_that.homeTeam,_that.id,_that.round,_that.nickname,_that.saved,_that.slug,_that.startTime,_that.startTimeStamp,_that.update);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Aposta implements Aposta {
  const _Aposta({this.awayLogo = '', this.awayScore, this.awaySlug = '', this.awayTeam = '', this.formatedStartDate = '', this.homeLogo = '', this.homeScore, this.homeSlug = '', this.homeTeam = '', this.id = 0, this.round = 0, this.nickname = '', this.saved = false, this.slug = '', this.startTime = '', this.startTimeStamp = 0, this.update});
  factory _Aposta.fromJson(Map<String, dynamic> json) => _$ApostaFromJson(json);

@override@JsonKey() final  String awayLogo;
@override final  int? awayScore;
@override@JsonKey() final  String awaySlug;
@override@JsonKey() final  String awayTeam;
@override@JsonKey() final  String formatedStartDate;
@override@JsonKey() final  String homeLogo;
@override final  int? homeScore;
@override@JsonKey() final  String homeSlug;
@override@JsonKey() final  String homeTeam;
@override@JsonKey() final  int id;
@override@JsonKey() final  int round;
@override@JsonKey() final  String nickname;
@override@JsonKey() final  bool saved;
@override@JsonKey() final  String slug;
@override@JsonKey() final  String startTime;
@override@JsonKey() final  int startTimeStamp;
@override final  String? update;

/// Create a copy of Aposta
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ApostaCopyWith<_Aposta> get copyWith => __$ApostaCopyWithImpl<_Aposta>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ApostaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Aposta&&(identical(other.awayLogo, awayLogo) || other.awayLogo == awayLogo)&&(identical(other.awayScore, awayScore) || other.awayScore == awayScore)&&(identical(other.awaySlug, awaySlug) || other.awaySlug == awaySlug)&&(identical(other.awayTeam, awayTeam) || other.awayTeam == awayTeam)&&(identical(other.formatedStartDate, formatedStartDate) || other.formatedStartDate == formatedStartDate)&&(identical(other.homeLogo, homeLogo) || other.homeLogo == homeLogo)&&(identical(other.homeScore, homeScore) || other.homeScore == homeScore)&&(identical(other.homeSlug, homeSlug) || other.homeSlug == homeSlug)&&(identical(other.homeTeam, homeTeam) || other.homeTeam == homeTeam)&&(identical(other.id, id) || other.id == id)&&(identical(other.round, round) || other.round == round)&&(identical(other.nickname, nickname) || other.nickname == nickname)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.slug, slug) || other.slug == slug)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.startTimeStamp, startTimeStamp) || other.startTimeStamp == startTimeStamp)&&(identical(other.update, update) || other.update == update));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,awayLogo,awayScore,awaySlug,awayTeam,formatedStartDate,homeLogo,homeScore,homeSlug,homeTeam,id,round,nickname,saved,slug,startTime,startTimeStamp,update);

@override
String toString() {
  return 'Aposta(awayLogo: $awayLogo, awayScore: $awayScore, awaySlug: $awaySlug, awayTeam: $awayTeam, formatedStartDate: $formatedStartDate, homeLogo: $homeLogo, homeScore: $homeScore, homeSlug: $homeSlug, homeTeam: $homeTeam, id: $id, round: $round, nickname: $nickname, saved: $saved, slug: $slug, startTime: $startTime, startTimeStamp: $startTimeStamp, update: $update)';
}


}

/// @nodoc
abstract mixin class _$ApostaCopyWith<$Res> implements $ApostaCopyWith<$Res> {
  factory _$ApostaCopyWith(_Aposta value, $Res Function(_Aposta) _then) = __$ApostaCopyWithImpl;
@override @useResult
$Res call({
 String awayLogo, int? awayScore, String awaySlug, String awayTeam, String formatedStartDate, String homeLogo, int? homeScore, String homeSlug, String homeTeam, int id, int round, String nickname, bool saved, String slug, String startTime, int startTimeStamp, String? update
});




}
/// @nodoc
class __$ApostaCopyWithImpl<$Res>
    implements _$ApostaCopyWith<$Res> {
  __$ApostaCopyWithImpl(this._self, this._then);

  final _Aposta _self;
  final $Res Function(_Aposta) _then;

/// Create a copy of Aposta
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? awayLogo = null,Object? awayScore = freezed,Object? awaySlug = null,Object? awayTeam = null,Object? formatedStartDate = null,Object? homeLogo = null,Object? homeScore = freezed,Object? homeSlug = null,Object? homeTeam = null,Object? id = null,Object? round = null,Object? nickname = null,Object? saved = null,Object? slug = null,Object? startTime = null,Object? startTimeStamp = null,Object? update = freezed,}) {
  return _then(_Aposta(
awayLogo: null == awayLogo ? _self.awayLogo : awayLogo // ignore: cast_nullable_to_non_nullable
as String,awayScore: freezed == awayScore ? _self.awayScore : awayScore // ignore: cast_nullable_to_non_nullable
as int?,awaySlug: null == awaySlug ? _self.awaySlug : awaySlug // ignore: cast_nullable_to_non_nullable
as String,awayTeam: null == awayTeam ? _self.awayTeam : awayTeam // ignore: cast_nullable_to_non_nullable
as String,formatedStartDate: null == formatedStartDate ? _self.formatedStartDate : formatedStartDate // ignore: cast_nullable_to_non_nullable
as String,homeLogo: null == homeLogo ? _self.homeLogo : homeLogo // ignore: cast_nullable_to_non_nullable
as String,homeScore: freezed == homeScore ? _self.homeScore : homeScore // ignore: cast_nullable_to_non_nullable
as int?,homeSlug: null == homeSlug ? _self.homeSlug : homeSlug // ignore: cast_nullable_to_non_nullable
as String,homeTeam: null == homeTeam ? _self.homeTeam : homeTeam // ignore: cast_nullable_to_non_nullable
as String,id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as int,nickname: null == nickname ? _self.nickname : nickname // ignore: cast_nullable_to_non_nullable
as String,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,slug: null == slug ? _self.slug : slug // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,startTimeStamp: null == startTimeStamp ? _self.startTimeStamp : startTimeStamp // ignore: cast_nullable_to_non_nullable
as int,update: freezed == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
