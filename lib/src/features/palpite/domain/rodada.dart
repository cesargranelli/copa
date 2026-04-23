import 'package:freezed_annotation/freezed_annotation.dart';

part 'rodada.freezed.dart';
part 'rodada.g.dart';

@freezed
abstract class Rodada with _$Rodada {
  const factory Rodada({
    @Default('') String closed,
    @Default('') String name,
    @Default('') String next,
    @Default('') String prev,
    @Default(0) int round,
    @Default('') String status,
  }) = _Rodada;

  factory Rodada.fromJson(Map<String, dynamic> json) => _$RodadaFromJson(json);
}
