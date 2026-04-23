// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUser _$AppUserFromJson(Map<String, dynamic> json) => _AppUser(
  uid: json['uid'] as String,
  email: json['email'] as String,
  foto: json['foto'] as String? ?? '',
  name: json['name'] as String? ?? '',
  nickname: json['nickname'] as String? ?? '',
  position: (json['position'] as num?)?.toInt() ?? 0,
  round: (json['round'] as num?)?.toInt() ?? 0,
  slug: json['slug'] as String? ?? '',
  total: (json['total'] as num?)?.toInt() ?? 0,
);

Map<String, dynamic> _$AppUserToJson(_AppUser instance) => <String, dynamic>{
  'uid': instance.uid,
  'email': instance.email,
  'foto': instance.foto,
  'name': instance.name,
  'nickname': instance.nickname,
  'position': instance.position,
  'round': instance.round,
  'slug': instance.slug,
  'total': instance.total,
};
