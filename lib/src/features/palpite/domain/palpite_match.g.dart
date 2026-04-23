// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'palpite_match.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PalpiteMatch _$PalpiteMatchFromJson(Map<String, dynamic> json) =>
    _PalpiteMatch(
      id: (json['id'] as num?)?.toInt() ?? 0,
      round: (json['round'] as num?)?.toInt() ?? 0,
      startTimestamp: (json['startTimestamp'] as num?)?.toInt() ?? 0,
      formatedStartDate: json['formatedStartDate'] as String? ?? '',
      startTime: json['startTime'] as String? ?? '',
      homeTeam: json['homeTeam'] as String? ?? '',
      homeSlug: json['homeSlug'] as String? ?? '',
      homeLogo: json['homeLogo'] as String? ?? '',
      homeScore: (json['homeScore'] as num?)?.toInt(),
      awayTeam: json['awayTeam'] as String? ?? '',
      awaySlug: json['awaySlug'] as String? ?? '',
      awayLogo: json['awayLogo'] as String? ?? '',
      awayScore: (json['awayScore'] as num?)?.toInt(),
      saved: json['saved'] as bool? ?? false,
      update: json['update'] as String?,
    );

Map<String, dynamic> _$PalpiteMatchToJson(_PalpiteMatch instance) =>
    <String, dynamic>{
      'id': instance.id,
      'round': instance.round,
      'startTimestamp': instance.startTimestamp,
      'formatedStartDate': instance.formatedStartDate,
      'startTime': instance.startTime,
      'homeTeam': instance.homeTeam,
      'homeSlug': instance.homeSlug,
      'homeLogo': instance.homeLogo,
      'homeScore': instance.homeScore,
      'awayTeam': instance.awayTeam,
      'awaySlug': instance.awaySlug,
      'awayLogo': instance.awayLogo,
      'awayScore': instance.awayScore,
      'saved': instance.saved,
      'update': instance.update,
    };
