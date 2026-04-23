// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'partida.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Partida {

 String get awayLogo; int? get awayScore; String get awaySlug; String get awayTeam; String get formatedStartDate; String get homeLogo; int? get homeScore; String get homeSlug; String get homeTeam; int get id; int get round; String get startTime; int get startTimestamp; int get changeTimestamp;
/// Create a copy of Partida
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PartidaCopyWith<Partida> get copyWith => _$PartidaCopyWithImpl<Partida>(this as Partida, _$identity);

  /// Serializes this Partida to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Partida&&(identical(other.awayLogo, awayLogo) || other.awayLogo == awayLogo)&&(identical(other.awayScore, awayScore) || other.awayScore == awayScore)&&(identical(other.awaySlug, awaySlug) || other.awaySlug == awaySlug)&&(identical(other.awayTeam, awayTeam) || other.awayTeam == awayTeam)&&(identical(other.formatedStartDate, formatedStartDate) || other.formatedStartDate == formatedStartDate)&&(identical(other.homeLogo, homeLogo) || other.homeLogo == homeLogo)&&(identical(other.homeScore, homeScore) || other.homeScore == homeScore)&&(identical(other.homeSlug, homeSlug) || other.homeSlug == homeSlug)&&(identical(other.homeTeam, homeTeam) || other.homeTeam == homeTeam)&&(identical(other.id, id) || other.id == id)&&(identical(other.round, round) || other.round == round)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.startTimestamp, startTimestamp) || other.startTimestamp == startTimestamp)&&(identical(other.changeTimestamp, changeTimestamp) || other.changeTimestamp == changeTimestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,awayLogo,awayScore,awaySlug,awayTeam,formatedStartDate,homeLogo,homeScore,homeSlug,homeTeam,id,round,startTime,startTimestamp,changeTimestamp);

@override
String toString() {
  return 'Partida(awayLogo: $awayLogo, awayScore: $awayScore, awaySlug: $awaySlug, awayTeam: $awayTeam, formatedStartDate: $formatedStartDate, homeLogo: $homeLogo, homeScore: $homeScore, homeSlug: $homeSlug, homeTeam: $homeTeam, id: $id, round: $round, startTime: $startTime, startTimestamp: $startTimestamp, changeTimestamp: $changeTimestamp)';
}


}

/// @nodoc
abstract mixin class $PartidaCopyWith<$Res>  {
  factory $PartidaCopyWith(Partida value, $Res Function(Partida) _then) = _$PartidaCopyWithImpl;
@useResult
$Res call({
 String awayLogo, int? awayScore, String awaySlug, String awayTeam, String formatedStartDate, String homeLogo, int? homeScore, String homeSlug, String homeTeam, int id, int round, String startTime, int startTimestamp, int changeTimestamp
});




}
/// @nodoc
class _$PartidaCopyWithImpl<$Res>
    implements $PartidaCopyWith<$Res> {
  _$PartidaCopyWithImpl(this._self, this._then);

  final Partida _self;
  final $Res Function(Partida) _then;

/// Create a copy of Partida
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? awayLogo = null,Object? awayScore = freezed,Object? awaySlug = null,Object? awayTeam = null,Object? formatedStartDate = null,Object? homeLogo = null,Object? homeScore = freezed,Object? homeSlug = null,Object? homeTeam = null,Object? id = null,Object? round = null,Object? startTime = null,Object? startTimestamp = null,Object? changeTimestamp = null,}) {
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
as int,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,startTimestamp: null == startTimestamp ? _self.startTimestamp : startTimestamp // ignore: cast_nullable_to_non_nullable
as int,changeTimestamp: null == changeTimestamp ? _self.changeTimestamp : changeTimestamp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [Partida].
extension PartidaPatterns on Partida {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Partida value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Partida() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Partida value)  $default,){
final _that = this;
switch (_that) {
case _Partida():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Partida value)?  $default,){
final _that = this;
switch (_that) {
case _Partida() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String awayLogo,  int? awayScore,  String awaySlug,  String awayTeam,  String formatedStartDate,  String homeLogo,  int? homeScore,  String homeSlug,  String homeTeam,  int id,  int round,  String startTime,  int startTimestamp,  int changeTimestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Partida() when $default != null:
return $default(_that.awayLogo,_that.awayScore,_that.awaySlug,_that.awayTeam,_that.formatedStartDate,_that.homeLogo,_that.homeScore,_that.homeSlug,_that.homeTeam,_that.id,_that.round,_that.startTime,_that.startTimestamp,_that.changeTimestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String awayLogo,  int? awayScore,  String awaySlug,  String awayTeam,  String formatedStartDate,  String homeLogo,  int? homeScore,  String homeSlug,  String homeTeam,  int id,  int round,  String startTime,  int startTimestamp,  int changeTimestamp)  $default,) {final _that = this;
switch (_that) {
case _Partida():
return $default(_that.awayLogo,_that.awayScore,_that.awaySlug,_that.awayTeam,_that.formatedStartDate,_that.homeLogo,_that.homeScore,_that.homeSlug,_that.homeTeam,_that.id,_that.round,_that.startTime,_that.startTimestamp,_that.changeTimestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String awayLogo,  int? awayScore,  String awaySlug,  String awayTeam,  String formatedStartDate,  String homeLogo,  int? homeScore,  String homeSlug,  String homeTeam,  int id,  int round,  String startTime,  int startTimestamp,  int changeTimestamp)?  $default,) {final _that = this;
switch (_that) {
case _Partida() when $default != null:
return $default(_that.awayLogo,_that.awayScore,_that.awaySlug,_that.awayTeam,_that.formatedStartDate,_that.homeLogo,_that.homeScore,_that.homeSlug,_that.homeTeam,_that.id,_that.round,_that.startTime,_that.startTimestamp,_that.changeTimestamp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Partida implements Partida {
  const _Partida({this.awayLogo = '', this.awayScore, this.awaySlug = '', this.awayTeam = '', this.formatedStartDate = '', this.homeLogo = '', this.homeScore, this.homeSlug = '', this.homeTeam = '', this.id = 0, this.round = 0, this.startTime = '', this.startTimestamp = 0, this.changeTimestamp = 0});
  factory _Partida.fromJson(Map<String, dynamic> json) => _$PartidaFromJson(json);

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
@override@JsonKey() final  String startTime;
@override@JsonKey() final  int startTimestamp;
@override@JsonKey() final  int changeTimestamp;

/// Create a copy of Partida
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PartidaCopyWith<_Partida> get copyWith => __$PartidaCopyWithImpl<_Partida>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PartidaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Partida&&(identical(other.awayLogo, awayLogo) || other.awayLogo == awayLogo)&&(identical(other.awayScore, awayScore) || other.awayScore == awayScore)&&(identical(other.awaySlug, awaySlug) || other.awaySlug == awaySlug)&&(identical(other.awayTeam, awayTeam) || other.awayTeam == awayTeam)&&(identical(other.formatedStartDate, formatedStartDate) || other.formatedStartDate == formatedStartDate)&&(identical(other.homeLogo, homeLogo) || other.homeLogo == homeLogo)&&(identical(other.homeScore, homeScore) || other.homeScore == homeScore)&&(identical(other.homeSlug, homeSlug) || other.homeSlug == homeSlug)&&(identical(other.homeTeam, homeTeam) || other.homeTeam == homeTeam)&&(identical(other.id, id) || other.id == id)&&(identical(other.round, round) || other.round == round)&&(identical(other.startTime, startTime) || other.startTime == startTime)&&(identical(other.startTimestamp, startTimestamp) || other.startTimestamp == startTimestamp)&&(identical(other.changeTimestamp, changeTimestamp) || other.changeTimestamp == changeTimestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,awayLogo,awayScore,awaySlug,awayTeam,formatedStartDate,homeLogo,homeScore,homeSlug,homeTeam,id,round,startTime,startTimestamp,changeTimestamp);

@override
String toString() {
  return 'Partida(awayLogo: $awayLogo, awayScore: $awayScore, awaySlug: $awaySlug, awayTeam: $awayTeam, formatedStartDate: $formatedStartDate, homeLogo: $homeLogo, homeScore: $homeScore, homeSlug: $homeSlug, homeTeam: $homeTeam, id: $id, round: $round, startTime: $startTime, startTimestamp: $startTimestamp, changeTimestamp: $changeTimestamp)';
}


}

/// @nodoc
abstract mixin class _$PartidaCopyWith<$Res> implements $PartidaCopyWith<$Res> {
  factory _$PartidaCopyWith(_Partida value, $Res Function(_Partida) _then) = __$PartidaCopyWithImpl;
@override @useResult
$Res call({
 String awayLogo, int? awayScore, String awaySlug, String awayTeam, String formatedStartDate, String homeLogo, int? homeScore, String homeSlug, String homeTeam, int id, int round, String startTime, int startTimestamp, int changeTimestamp
});




}
/// @nodoc
class __$PartidaCopyWithImpl<$Res>
    implements _$PartidaCopyWith<$Res> {
  __$PartidaCopyWithImpl(this._self, this._then);

  final _Partida _self;
  final $Res Function(_Partida) _then;

/// Create a copy of Partida
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? awayLogo = null,Object? awayScore = freezed,Object? awaySlug = null,Object? awayTeam = null,Object? formatedStartDate = null,Object? homeLogo = null,Object? homeScore = freezed,Object? homeSlug = null,Object? homeTeam = null,Object? id = null,Object? round = null,Object? startTime = null,Object? startTimestamp = null,Object? changeTimestamp = null,}) {
  return _then(_Partida(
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
as int,startTime: null == startTime ? _self.startTime : startTime // ignore: cast_nullable_to_non_nullable
as String,startTimestamp: null == startTimestamp ? _self.startTimestamp : startTimestamp // ignore: cast_nullable_to_non_nullable
as int,changeTimestamp: null == changeTimestamp ? _self.changeTimestamp : changeTimestamp // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
