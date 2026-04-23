// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'partida.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Partida _$PartidaFromJson(Map<String, dynamic> json) => _Partida(
  awayLogo: json['awayLogo'] as String? ?? '',
  awayScore: (json['awayScore'] as num?)?.toInt(),
  awaySlug: json['awaySlug'] as String? ?? '',
  awayTeam: json['awayTeam'] as String? ?? '',
  formatedStartDate: json['formatedStartDate'] as String? ?? '',
  homeLogo: json['homeLogo'] as String? ?? '',
  homeScore: (json['homeScore'] as num?)?.toInt(),
  homeSlug: json['homeSlug'] as String? ?? '',
  homeTeam: json['homeTeam'] as String? ?? '',
  id: (json['id'] as num?)?.toInt() ?? 0,
  round: (json['round'] as num?)?.toInt() ?? 0,
  startTime: json['startTime'] as String? ?? '',
  startTimestamp: (json['startTimestamp'] as num?)?.toInt() ?? 0,
  changeTimestamp: (json['changeTimestamp'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$PartidaToJson(_Partida instance) => <String, dynamic>{
  'awayLogo': instance.awayLogo,
  'awayScore': instance.awayScore,
  'awaySlug': instance.awaySlug,
  'awayTeam': instance.awayTeam,
  'formatedStartDate': instance.formatedStartDate,
  'homeLogo': instance.homeLogo,
  'homeScore': instance.homeScore,
  'homeSlug': instance.homeSlug,
  'homeTeam': instance.homeTeam,
  'id': instance.id,
  'round': instance.round,
  'startTime': instance.startTime,
  'startTimestamp': instance.startTimestamp,
  'changeTimestamp': instance.changeTimestamp,
};
