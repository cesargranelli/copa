// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aposta.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Aposta _$ApostaFromJson(Map<String, dynamic> json) => _Aposta(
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
  nickname: json['nickname'] as String? ?? '',
  saved: json['saved'] as bool? ?? false,
  slug: json['slug'] as String? ?? '',
  startTime: json['startTime'] as String? ?? '',
  startTimeStamp: (json['startTimeStamp'] as num?)?.toInt() ?? 0,
  update: json['update'] as String?,
);

Map<String, dynamic> _$ApostaToJson(_Aposta instance) => <String, dynamic>{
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
  'nickname': instance.nickname,
  'saved': instance.saved,
  'slug': instance.slug,
  'startTime': instance.startTime,
  'startTimeStamp': instance.startTimeStamp,
  'update': instance.update,
};
