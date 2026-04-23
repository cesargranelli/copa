// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rodada.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Rodada _$RodadaFromJson(Map<String, dynamic> json) => _Rodada(
  closed: json['closed'] as String? ?? '',
  name: json['name'] as String? ?? '',
  next: json['next'] as String? ?? '',
  prev: json['prev'] as String? ?? '',
  round: (json['round'] as num?)?.toInt() ?? 0,
  status: json['status'] as String? ?? '',
);

Map<String, dynamic> _$RodadaToJson(_Rodada instance) => <String, dynamic>{
  'closed': instance.closed,
  'name': instance.name,
  'next': instance.next,
  'prev': instance.prev,
  'round': instance.round,
  'status': instance.status,
};
