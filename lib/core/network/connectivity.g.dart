// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'connectivity.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(connectivityChecker)
final connectivityCheckerProvider = ConnectivityCheckerProvider._();

final class ConnectivityCheckerProvider
    extends
        $FunctionalProvider<
          ConnectivityChecker,
          ConnectivityChecker,
          ConnectivityChecker
        >
    with $Provider<ConnectivityChecker> {
  ConnectivityCheckerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'connectivityCheckerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$connectivityCheckerHash();

  @$internal
  @override
  $ProviderElement<ConnectivityChecker> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ConnectivityChecker create(Ref ref) {
    return connectivityChecker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ConnectivityChecker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ConnectivityChecker>(value),
    );
  }
}

String _$connectivityCheckerHash() =>
    r'4eb1aa0d99b59087a131cf8226bf9bd6674b619d';
