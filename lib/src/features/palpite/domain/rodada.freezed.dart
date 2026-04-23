// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'rodada.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Rodada {

 String get closed; String get name; String get next; String get prev; int get round; String get status;
/// Create a copy of Rodada
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RodadaCopyWith<Rodada> get copyWith => _$RodadaCopyWithImpl<Rodada>(this as Rodada, _$identity);

  /// Serializes this Rodada to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Rodada&&(identical(other.closed, closed) || other.closed == closed)&&(identical(other.name, name) || other.name == name)&&(identical(other.next, next) || other.next == next)&&(identical(other.prev, prev) || other.prev == prev)&&(identical(other.round, round) || other.round == round)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,closed,name,next,prev,round,status);

@override
String toString() {
  return 'Rodada(closed: $closed, name: $name, next: $next, prev: $prev, round: $round, status: $status)';
}


}

/// @nodoc
abstract mixin class $RodadaCopyWith<$Res>  {
  factory $RodadaCopyWith(Rodada value, $Res Function(Rodada) _then) = _$RodadaCopyWithImpl;
@useResult
$Res call({
 String closed, String name, String next, String prev, int round, String status
});




}
/// @nodoc
class _$RodadaCopyWithImpl<$Res>
    implements $RodadaCopyWith<$Res> {
  _$RodadaCopyWithImpl(this._self, this._then);

  final Rodada _self;
  final $Res Function(Rodada) _then;

/// Create a copy of Rodada
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? closed = null,Object? name = null,Object? next = null,Object? prev = null,Object? round = null,Object? status = null,}) {
  return _then(_self.copyWith(
closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String,prev: null == prev ? _self.prev : prev // ignore: cast_nullable_to_non_nullable
as String,round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Rodada].
extension RodadaPatterns on Rodada {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Rodada value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Rodada() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Rodada value)  $default,){
final _that = this;
switch (_that) {
case _Rodada():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Rodada value)?  $default,){
final _that = this;
switch (_that) {
case _Rodada() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String closed,  String name,  String next,  String prev,  int round,  String status)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Rodada() when $default != null:
return $default(_that.closed,_that.name,_that.next,_that.prev,_that.round,_that.status);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String closed,  String name,  String next,  String prev,  int round,  String status)  $default,) {final _that = this;
switch (_that) {
case _Rodada():
return $default(_that.closed,_that.name,_that.next,_that.prev,_that.round,_that.status);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String closed,  String name,  String next,  String prev,  int round,  String status)?  $default,) {final _that = this;
switch (_that) {
case _Rodada() when $default != null:
return $default(_that.closed,_that.name,_that.next,_that.prev,_that.round,_that.status);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Rodada implements Rodada {
  const _Rodada({this.closed = '', this.name = '', this.next = '', this.prev = '', this.round = 0, this.status = ''});
  factory _Rodada.fromJson(Map<String, dynamic> json) => _$RodadaFromJson(json);

@override@JsonKey() final  String closed;
@override@JsonKey() final  String name;
@override@JsonKey() final  String next;
@override@JsonKey() final  String prev;
@override@JsonKey() final  int round;
@override@JsonKey() final  String status;

/// Create a copy of Rodada
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RodadaCopyWith<_Rodada> get copyWith => __$RodadaCopyWithImpl<_Rodada>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$RodadaToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _Rodada&&(identical(other.closed, closed) || other.closed == closed)&&(identical(other.name, name) || other.name == name)&&(identical(other.next, next) || other.next == next)&&(identical(other.prev, prev) || other.prev == prev)&&(identical(other.round, round) || other.round == round)&&(identical(other.status, status) || other.status == status));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,closed,name,next,prev,round,status);

@override
String toString() {
  return 'Rodada(closed: $closed, name: $name, next: $next, prev: $prev, round: $round, status: $status)';
}


}

/// @nodoc
abstract mixin class _$RodadaCopyWith<$Res> implements $RodadaCopyWith<$Res> {
  factory _$RodadaCopyWith(_Rodada value, $Res Function(_Rodada) _then) = __$RodadaCopyWithImpl;
@override @useResult
$Res call({
 String closed, String name, String next, String prev, int round, String status
});




}
/// @nodoc
class __$RodadaCopyWithImpl<$Res>
    implements _$RodadaCopyWith<$Res> {
  __$RodadaCopyWithImpl(this._self, this._then);

  final _Rodada _self;
  final $Res Function(_Rodada) _then;

/// Create a copy of Rodada
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? closed = null,Object? name = null,Object? next = null,Object? prev = null,Object? round = null,Object? status = null,}) {
  return _then(_Rodada(
closed: null == closed ? _self.closed : closed // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,next: null == next ? _self.next : next // ignore: cast_nullable_to_non_nullable
as String,prev: null == prev ? _self.prev : prev // ignore: cast_nullable_to_non_nullable
as String,round: null == round ? _self.round : round // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
