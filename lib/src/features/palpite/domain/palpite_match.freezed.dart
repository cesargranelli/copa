// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'palpite_match.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PalpiteMatch {

 int get id; int get round; int get startTimestamp; String get formatedStartDate; String get startTime; String get homeTeam; String get homeSlug; String get homeLogo; int? get homeScore; String get awayTeam; String get awaySlug; String get awayLogo; int? get awayScore; bool get saved; String? get update;
/// Create a copy of PalpiteMatch
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PalpiteMatchCopyWith<PalpiteMatch> get copyWith => _$PalpiteMatchCopyWithImpl<PalpiteMatch>(this as PalpiteMatch, _$identity);

  /// Serializes this PalpiteMatch to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PalpiteMatch&&(identical(other.id, id) || other.id == id)&&(identical(other.round, round) || other.round == round)&&(identical(other.startTimestamp, startTimestamp) || other.startTimestamp == startTimestamp)&&(identical(other.formatedStartDate, formatedStartDate) || other.formatedStartDate == formatedStartDate)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.homeTeam, homeTeam) || other.homeTeam == homeTeam)&&(identical(other.homeSlug, homeSlug) || other.homeSlug == homeSlug)&&(identical(other.homeLogo, homeLogo) || other.homeLogo == homeLogo)&&(identical(other.homeScore, homeScore) || other.homeScore == homeScore)&&(identical(other.awayTeam, awayTeam) || other.awayTeam == awayTeam)&&(identical(other.awaySlug, awaySlug) || other.awaySlug == awaySlug)&&(identical(other.awayLogo, awayLogo) || other.awayLogo == awayLogo)&&(identical(other.awayScore, awayScore) || other.awayScore == awayScore)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.update, update) || other.update == update));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,round,startTimestamp,formatedStartDate,startTime,homeTeam,homeSlug,homeLogo,homeScore,awayTeam,awaySlug,awayLogo,awayScore,saved,update);

@override
String toString() {
  return 'PalpiteMatch(id: $id, round: $round, startTimestamp: $startTimestamp, formatedStartDate: $formatedStartDate, startTime: $startTime, homeTeam: $homeTeam, homeSlug: $homeSlug, homeLogo: $homeLogo, homeScore: $homeScore, awayTeam: $awayTeam, awaySlug: $awaySlug, awayLogo: $awayLogo, awayScore: $awayScore, saved: $saved, update: $update)';
}


}

/// @nodoc
abstract mixin class $PalpiteMatchCopyWith<$Res>  {
  factory $PalpiteMatchCopyWith(PalpiteMatch value, $Res Function(PalpiteMatch) _then) = _$PalpiteMatchCopyWithImpl;
@useResult
$Res call({
 int id, int round, int startTimestamp, String formatedStartDate, String startTime, String homeTeam, String homeSlug, String homeLogo, int? homeScore, String awayTeam, String awaySlug, String awayLogo, int? awayScore, bool saved, String? update
});




}
/// @nodoc
class _$PalpiteMatchCopyWithImpl<$Res>
    implements $PalpiteMatchCopyWith<$Res> {
  _$PalpiteMatchCopyWithImpl(this._self, this._then);

  final PalpiteMatch _self;
  final $Res Function(PalpiteMatch) _then;

/// Create a copy of PalpiteMatch
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? round = null,Object? startTimestamp = null,Object? formatedStartDate = null,Object? startTime = null,Object? homeTeam = null,Object? homeSlug = null,Object? homeLogo = null,Object? homeScore = freezed,Object? awayTeam = null,Object? awaySlug = null,Object? awayLogo = null,Object? awayScore = freezed,Object? saved = null,Object? update = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as int,startTimestamp: null == startTimestamp ? _self.startTimestamp : startTimestamp // ignore: cast_nullable_to_non_nullable
as int,formatedStartDate: null == formatedStartDate ? _self.formatedStartDate : formatedStartDate // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,homeTeam: null == homeTeam ? _self.homeTeam : homeTeam // ignore: cast_nullable_to_non_nullable
as String,homeSlug: null == homeSlug ? _self.homeSlug : homeSlug // ignore: cast_nullable_to_non_nullable
as String,homeLogo: null == homeLogo ? _self.homeLogo : homeLogo // ignore: cast_nullable_to_non_nullable
as String,homeScore: freezed == homeScore ? _self.homeScore : homeScore // ignore: cast_nullable_to_non_nullable
as int?,awayTeam: null == awayTeam ? _self.awayTeam : awayTeam // ignore: cast_nullable_to_non_nullable
as String,awaySlug: null == awaySlug ? _self.awaySlug : awaySlug // ignore: cast_nullable_to_non_nullable
as String,awayLogo: null == awayLogo ? _self.awayLogo : awayLogo // ignore: cast_nullable_to_non_nullable
as String,awayScore: freezed == awayScore ? _self.awayScore : awayScore // ignore: cast_nullable_to_non_nullable
as int?,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,update: freezed == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PalpiteMatch].
extension PalpiteMatchPatterns on PalpiteMatch {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PalpiteMatch value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PalpiteMatch() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PalpiteMatch value)  $default,){
final _that = this;
switch (_that) {
case _PalpiteMatch():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PalpiteMatch value)?  $default,){
final _that = this;
switch (_that) {
case _PalpiteMatch() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int round,  int startTimestamp,  String formatedStartDate,  String startTime,  String homeTeam,  String homeSlug,  String homeLogo,  int? homeScore,  String awayTeam,  String awaySlug,  String awayLogo,  int? awayScore,  bool saved,  String? update)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PalpiteMatch() when $default != null:
return $default(_that.id,_that.round,_that.startTimestamp,_that.formatedStartDate,_that.startTime,_that.homeTeam,_that.homeSlug,_that.homeLogo,_that.homeScore,_that.awayTeam,_that.awaySlug,_that.awayLogo,_that.awayScore,_that.saved,_that.update);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int round,  int startTimestamp,  String formatedStartDate,  String startTime,  String homeTeam,  String homeSlug,  String homeLogo,  int? homeScore,  String awayTeam,  String awaySlug,  String awayLogo,  int? awayScore,  bool saved,  String? update)  $default,) {final _that = this;
switch (_that) {
case _PalpiteMatch():
return $default(_that.id,_that.round,_that.startTimestamp,_that.formatedStartDate,_that.startTime,_that.homeTeam,_that.homeSlug,_that.homeLogo,_that.homeScore,_that.awayTeam,_that.awaySlug,_that.awayLogo,_that.awayScore,_that.saved,_that.update);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int round,  int startTimestamp,  String formatedStartDate,  String startTime,  String homeTeam,  String homeSlug,  String homeLogo,  int? homeScore,  String awayTeam,  String awaySlug,  String awayLogo,  int? awayScore,  bool saved,  String? update)?  $default,) {final _that = this;
switch (_that) {
case _PalpiteMatch() when $default != null:
return $default(_that.id,_that.round,_that.startTimestamp,_that.formatedStartDate,_that.startTime,_that.homeTeam,_that.homeSlug,_that.homeLogo,_that.homeScore,_that.awayTeam,_that.awaySlug,_that.awayLogo,_that.awayScore,_that.saved,_that.update);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PalpiteMatch implements PalpiteMatch {
  const _PalpiteMatch({this.id = 0, this.round = 0, this.startTimestamp = 0, this.formatedStartDate = '', this.startTime = '', this.homeTeam = '', this.homeSlug = '', this.homeLogo = '', this.homeScore, this.awayTeam = '', this.awaySlug = '', this.awayLogo = '', this.awayScore, this.saved = false, this.update});
  factory _PalpiteMatch.fromJson(Map<String, dynamic> json) => _$PalpiteMatchFromJson(json);

@override@JsonKey() final  int id;
@override@JsonKey() final  int round;
@override@JsonKey() final  int startTimestamp;
@override@JsonKey() final  String formatedStartDate;
@override@JsonKey() final  String startTime;
@override@JsonKey() final  String homeTeam;
@override@JsonKey() final  String homeSlug;
@override@JsonKey() final  String homeLogo;
@override final  int? homeScore;
@override@JsonKey() final  String awayTeam;
@override@JsonKey() final  String awaySlug;
@override@JsonKey() final  String awayLogo;
@override final  int? awayScore;
@override@JsonKey() final  bool saved;
@override final  String? update;

/// Create a copy of PalpiteMatch
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PalpiteMatchCopyWith<_PalpiteMatch> get copyWith => __$PalpiteMatchCopyWithImpl<_PalpiteMatch>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PalpiteMatchToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PalpiteMatch&&(identical(other.id, id) || other.id == id)&&(identical(other.round, round) || other.round == round)&&(identical(other.startTimestamp, startTimestamp) || other.startTimestamp == startTimestamp)&&(identical(other.formatedStartDate, formatedStartDate) || other.formatedStartDate == formatedStartDate)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.homeTeam, homeTeam) || other.homeTeam == homeTeam)&&(identical(other.homeSlug, homeSlug) || other.homeSlug == homeSlug)&&(identical(other.homeLogo, homeLogo) || other.homeLogo == homeLogo)&&(identical(other.homeScore, homeScore) || other.homeScore == homeScore)&&(identical(other.awayTeam, awayTeam) || other.awayTeam == awayTeam)&&(identical(other.awaySlug, awaySlug) || other.awaySlug == awaySlug)&&(identical(other.awayLogo, awayLogo) || other.awayLogo == awayLogo)&&(identical(other.awayScore, awayScore) || other.awayScore == awayScore)&&(identical(other.saved, saved) || other.saved == saved)&&(identical(other.update, update) || other.update == update));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,round,startTimestamp,formatedStartDate,startTime,homeTeam,homeSlug,homeLogo,homeScore,awayTeam,awaySlug,awayLogo,awayScore,saved,update);

@override
String toString() {
  return 'PalpiteMatch(id: $id, round: $round, startTimestamp: $startTimestamp, formatedStartDate: $formatedStartDate, startTime: $startTime, homeTeam: $homeTeam, homeSlug: $homeSlug, homeLogo: $homeLogo, homeScore: $homeScore, awayTeam: $awayTeam, awaySlug: $awaySlug, awayLogo: $awayLogo, awayScore: $awayScore, saved: $saved, update: $update)';
}


}

/// @nodoc
abstract mixin class _$PalpiteMatchCopyWith<$Res> implements $PalpiteMatchCopyWith<$Res> {
  factory _$PalpiteMatchCopyWith(_PalpiteMatch value, $Res Function(_PalpiteMatch) _then) = __$PalpiteMatchCopyWithImpl;
@override @useResult
$Res call({
 int id, int round, int startTimestamp, String formatedStartDate, String startTime, String homeTeam, String homeSlug, String homeLogo, int? homeScore, String awayTeam, String awaySlug, String awayLogo, int? awayScore, bool saved, String? update
});




}
/// @nodoc
class __$PalpiteMatchCopyWithImpl<$Res>
    implements _$PalpiteMatchCopyWith<$Res> {
  __$PalpiteMatchCopyWithImpl(this._self, this._then);

  final _PalpiteMatch _self;
  final $Res Function(_PalpiteMatch) _then;

/// Create a copy of PalpiteMatch
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? round = null,Object? startTimestamp = null,Object? formatedStartDate = null,Object? startTime = null,Object? homeTeam = null,Object? homeSlug = null,Object? homeLogo = null,Object? homeScore = freezed,Object? awayTeam = null,Object? awaySlug = null,Object? awayLogo = null,Object? awayScore = freezed,Object? saved = null,Object? update = freezed,}) {
  return _then(_PalpiteMatch(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as int,startTimestamp: null == startTimestamp ? _self.startTimestamp : startTimestamp // ignore: cast_nullable_to_non_nullable
as int,formatedStartDate: null == formatedStartDate ? _self.formatedStartDate : formatedStartDate // ignore: cast_nullable_to_non_nullable
as String,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,homeTeam: null == homeTeam ? _self.homeTeam : homeTeam // ignore: cast_nullable_to_non_nullable
as String,homeSlug: null == homeSlug ? _self.homeSlug : homeSlug // ignore: cast_nullable_to_non_nullable
as String,homeLogo: null == homeLogo ? _self.homeLogo : homeLogo // ignore: cast_nullable_to_non_nullable
as String,homeScore: freezed == homeScore ? _self.homeScore : homeScore // ignore: cast_nullable_to_non_nullable
as int?,awayTeam: null == awayTeam ? _self.awayTeam : awayTeam // ignore: cast_nullable_to_non_nullable
as String,awaySlug: null == awaySlug ? _self.awaySlug : awaySlug // ignore: cast_nullable_to_non_nullable
as String,awayLogo: null == awayLogo ? _self.awayLogo : awayLogo // ignore: cast_nullable_to_non_nullable
as String,awayScore: freezed == awayScore ? _self.awayScore : awayScore // ignore: cast_nullable_to_non_nullable
as int?,saved: null == saved ? _self.saved : saved // ignore: cast_nullable_to_non_nullable
as bool,update: freezed == update ? _self.update : update // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
