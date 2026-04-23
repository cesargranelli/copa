import 'package:freezed_annotation/freezed_annotation.dart';

part 'partida.freezed.dart';
part 'partida.g.dart';

@freezed
abstract class Partida with _$Partida {
  const factory Partida({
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
    @Default('') String startTime,
    @Default(0) int startTimestamp,
    @Default(0) int changeTimestamp,
  }) = _Partida;

  factory Partida.fromJson(Map<String, dynamic> json) =>
      _$PartidaFromJson(json);
}
