import 'package:freezed_annotation/freezed_annotation.dart';

part 'aposta.freezed.dart';
part 'aposta.g.dart';

@freezed
abstract class Aposta with _$Aposta {
  const factory Aposta({
    @Default('') String awayLogo,
    int? awayScore,
    @Default('') String awaySlug,
    @Default('') String awayTeam,
    @Default('') String formatedStartDate,
    @Default('') String homeLogo,
    int? homeScore,
    @Default('') String homeSlug,
    @Default('') String homeTeam,
    @Default(0) int id,
    @Default(0) int round,
    @Default('') String nickname,
    @Default(false) bool saved,
    @Default('') String slug,
    @Default('') String startTime,
    @Default(0) int startTimeStamp,
    String? update,
  }) = _Aposta;

  factory Aposta.fromJson(Map<String, dynamic> json) => _$ApostaFromJson(json);
}
