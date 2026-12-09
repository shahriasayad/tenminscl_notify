// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(filteredNotices)
final filteredNoticesProvider = FilteredNoticesProvider._();

final class FilteredNoticesProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<Notice>>,
          AsyncValue<List<Notice>>,
          AsyncValue<List<Notice>>
        >
    with $Provider<AsyncValue<List<Notice>>> {
  FilteredNoticesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'filteredNoticesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$filteredNoticesHash();

  @$internal
  @override
  $ProviderElement<AsyncValue<List<Notice>>> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AsyncValue<List<Notice>> create(Ref ref) {
    return filteredNotices(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<List<Notice>> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<List<Notice>>>(value),
    );
  }
}

String _$filteredNoticesHash() => r'767c83ab1f0fbf1f717dc1e3e10b0f4d65580602';

@ProviderFor(unreadNoticeCount)
final unreadNoticeCountProvider = UnreadNoticeCountProvider._();

final class UnreadNoticeCountProvider extends $FunctionalProvider<int, int, int>
    with $Provider<int> {
  UnreadNoticeCountProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'unreadNoticeCountProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$unreadNoticeCountHash();

  @$internal
  @override
  $ProviderElement<int> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  int create(Ref ref) {
    return unreadNoticeCount(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(int value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<int>(value),
    );
  }
}

String _$unreadNoticeCountHash() => r'ced263b20f36f3347dce91dc78fb65cbe2268a9f';
