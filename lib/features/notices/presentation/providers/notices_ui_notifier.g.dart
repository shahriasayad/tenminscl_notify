// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_ui_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages UI-only interaction state for notices (filter, expansion, refresh,
/// and recoverable mutation errors).

@ProviderFor(NoticesUiNotifier)
final noticesUiProvider = NoticesUiNotifierProvider._();

/// Manages UI-only interaction state for notices (filter, expansion, refresh,
/// and recoverable mutation errors).
final class NoticesUiNotifierProvider
    extends $NotifierProvider<NoticesUiNotifier, NoticesUiState> {
  /// Manages UI-only interaction state for notices (filter, expansion, refresh,
  /// and recoverable mutation errors).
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

String _$noticesUiNotifierHash() => r'9f6a03ba7da37b855f0cdf88e75694d11dfe6481';

/// Manages UI-only interaction state for notices (filter, expansion, refresh,
/// and recoverable mutation errors).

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
