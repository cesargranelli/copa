// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'palpite_page.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for the currently selected round ID

@ProviderFor(SelectedRoundId)
final selectedRoundIdProvider = SelectedRoundIdProvider._();

/// Provider for the currently selected round ID
final class SelectedRoundIdProvider
    extends $NotifierProvider<SelectedRoundId, String> {
  /// Provider for the currently selected round ID
  SelectedRoundIdProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'selectedRoundIdProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$selectedRoundIdHash();

  @$internal
  @override
  SelectedRoundId create() => SelectedRoundId();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(String value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<String>(value),
    );
  }
}

String _$selectedRoundIdHash() => r'd12c459b82f4301be4d44a0143719aa88862e642';

/// Provider for the currently selected round ID

abstract class _$SelectedRoundId extends $Notifier<String> {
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

/// Provider that watches hunches for the current user and selected round

@ProviderFor(hunches)
final hunchesProvider = HunchesProvider._();

/// Provider that watches hunches for the current user and selected round

final class HunchesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Map<String, dynamic>>>,
          List<Map<String, dynamic>>,
          Stream<List<Map<String, dynamic>>>
        >
    with
        $FutureModifier<List<Map<String, dynamic>>>,
        $StreamProvider<List<Map<String, dynamic>>> {
  /// Provider that watches hunches for the current user and selected round
  HunchesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'hunchesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$hunchesHash();

  @$internal
  @override
  $StreamProviderElement<List<Map<String, dynamic>>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<Map<String, dynamic>>> create(Ref ref) {
    return hunches(ref);
  }
}

String _$hunchesHash() => r'6cf8be9d7303f72b257c9c70e1cbf1785c6cba50';
