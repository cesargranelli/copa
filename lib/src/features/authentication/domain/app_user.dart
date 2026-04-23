import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_user.freezed.dart';
part 'app_user.g.dart';

@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required String uid,
    required String email,
    @Default('') String foto,
    @Default('') String name,
    @Default('') String nickname,
    @Default(0) int position,
    @Default(0) int round,
    @Default('') String slug,
    @Default(0) int total,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);
}
