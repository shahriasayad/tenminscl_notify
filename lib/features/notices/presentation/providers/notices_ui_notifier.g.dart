// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_ui_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NoticesUiNotifier)
final noticesUiProvider = NoticesUiNotifierProvider._();

final class NoticesUiNotifierProvider
    extends $NotifierProvider<NoticesUiNotifier, NoticesUiState> {
  NoticesUiNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesUiProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesUiNotifierHash();

  @$internal
  @override
  NoticesUiNotifier create() => NoticesUiNotifier();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticesUiState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticesUiState>(value),
    );
  }
}

String _$noticesUiNotifierHash() => r'21248b71a8afd7eda718edb57c18399e0ae6a724';

abstract class _$NoticesUiNotifier extends $Notifier<NoticesUiState> {
  NoticesUiState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<NoticesUiState, NoticesUiState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<NoticesUiState, NoticesUiState>,
              NoticesUiState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
