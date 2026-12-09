// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Manages canonical notice data, optimistic read mutations, rollback, and
/// refresh/retry coordination.

@ProviderFor(NoticesNotifier)
final noticesProvider = NoticesNotifierProvider._();

/// Manages canonical notice data, optimistic read mutations, rollback, and
/// refresh/retry coordination.
final class NoticesNotifierProvider
    extends $AsyncNotifierProvider<NoticesNotifier, List<Notice>> {
  /// Manages canonical notice data, optimistic read mutations, rollback, and
  /// refresh/retry coordination.
  NoticesNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: _noRetry,
        name: r'noticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesNotifierHash();

  @$internal
  @override
  NoticesNotifier create() => NoticesNotifier();
}

String _$noticesNotifierHash() => r'3f55cdfcac5622ba0731574c184cb07b88652129';

/// Manages canonical notice data, optimistic read mutations, rollback, and
/// refresh/retry coordination.

abstract class _$NoticesNotifier extends $AsyncNotifier<List<Notice>> {
  FutureOr<List<Notice>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Notice>>, List<Notice>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Notice>>, List<Notice>>,
              AsyncValue<List<Notice>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
