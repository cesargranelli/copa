// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'resultado_page.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for the currently selected round ID in resultados

@ProviderFor(SelectedResultadoRoundId)
final selectedResultadoRoundIdProvider = SelectedResultadoRoundIdProvider._();

/// Provider for the currently selected round ID in resultados
final class SelectedResultadoRoundIdProvider
    extends $NotifierProvider<SelectedResultadoRoundId, String> {
  /// Provider for the currently selected round ID in resultados
  SelectedResultadoRoundIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedResultadoRoundIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedResultadoRoundIdHash();

  @$internal
  @override
  SelectedResultadoRoundId create() => SelectedResultadoRoundId();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$selectedResultadoRoundIdHash() =>
    r'dc65f9eed2abb5bf16cb642e7e8d937cda432c01';

/// Provider for the currently selected round ID in resultados

abstract class _$SelectedResultadoRoundId extends $Notifier<String> {
  String build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<String, String>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<String, String>,
              String,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}

/// Provider that watches match results for the selected round

@ProviderFor(resultados)
final resultadosProvider = ResultadosProvider._();

/// Provider that watches match results for the selected round

final class ResultadosProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Map<String, dynamic>>>,
          List<Map<String, dynamic>>,
          Stream<List<Map<String, dynamic>>>
        >
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $StreamProvider<List<Map<String, dynamic>>> {
  /// Provider that watches match results for the selected round
  ResultadosProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'resultadosProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$resultadosHash();

  @$internal
  @override
  $StreamProviderElement<List<Map<String, dynamic>>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Map<String, dynamic>>> create(Ref ref) {
    return resultados(ref);
  }
}

String _$resultadosHash() => r'89ca19f80b6247e33ca4ecfcd81bc67390c01f41';
