import 'package:freezed_annotation/freezed_annotation.dart';

part 'palpite_match.freezed.dart';
part 'palpite_match.g.dart';

@freezed
abstract class PalpiteMatch with _$PalpiteMatch {
  const factory PalpiteMatch({
    @Default(0) int id,
    @Default(0) int round,
    @Default(0) int startTimestamp,
    @Default('') String formatedStartDate,
    @Default('') String startTime,
    @Default('') String homeTeam,
    @Default('') String homeSlug,
    @Default('') String homeLogo,
    int? homeScore,
    @Default('') String awayTeam,
    @Default('') String awaySlug,
    @Default('') String awayLogo,
    int? awayScore,
    @Default(false) bool saved,
    String? update,
  }) = _PalpiteMatch;

  factory PalpiteMatch.fromJson(Map<String, dynamic> json) =>
      _$PalpiteMatchFromJson(json);
}
