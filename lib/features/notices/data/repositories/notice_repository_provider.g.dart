// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notice_repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provides the [MockNoticeAdapter] used by the notices [Dio] client.

@ProviderFor(mockNoticeAdapter)
final mockNoticeAdapterProvider = MockNoticeAdapterProvider._();

/// Provides the [MockNoticeAdapter] used by the notices [Dio] client.

final class MockNoticeAdapterProvider
    extends
        $FunctionalProvider<
          MockNoticeAdapter,
          MockNoticeAdapter,
          MockNoticeAdapter
        >
    with $Provider<MockNoticeAdapter> {
  /// Provides the [MockNoticeAdapter] used by the notices [Dio] client.
  MockNoticeAdapterProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockNoticeAdapterProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockNoticeAdapterHash();

  @$internal
  @override
  $ProviderElement<MockNoticeAdapter> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MockNoticeAdapter create(Ref ref) {
    return mockNoticeAdapter(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockNoticeAdapter value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockNoticeAdapter>(value),
    );
  }
}

String _$mockNoticeAdapterHash() => r'9982ca17fecae7093f3361f44076a7f89c046cd6';

/// Provides the [NoticeLocalStorage] implementation.

@ProviderFor(noticeLocalStorage)
final noticeLocalStorageProvider = NoticeLocalStorageProvider._();

/// Provides the [NoticeLocalStorage] implementation.

final class NoticeLocalStorageProvider
    extends
        $FunctionalProvider<
          NoticeLocalStorage,
          NoticeLocalStorage,
          NoticeLocalStorage
        >
    with $Provider<NoticeLocalStorage> {
  /// Provides the [NoticeLocalStorage] implementation.
  NoticeLocalStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeLocalStorageProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeLocalStorageHash();

  @$internal
  @override
  $ProviderElement<NoticeLocalStorage> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NoticeLocalStorage create(Ref ref) {
    return noticeLocalStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeLocalStorage value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeLocalStorage>(value),
    );
  }
}

String _$noticeLocalStorageHash() =>
    r'e4bfd0d03a45099d6e33d16db4dc105bd597b18d';

/// Provides the [NoticeRepository] behind the domain contract.

@ProviderFor(noticeRepository)
final noticeRepositoryProvider = NoticeRepositoryProvider._();

/// Provides the [NoticeRepository] behind the domain contract.

final class NoticeRepositoryProvider
    extends
        $FunctionalProvider<
          NoticeRepository,
          NoticeRepository,
          NoticeRepository
        >
    with $Provider<NoticeRepository> {
  /// Provides the [NoticeRepository] behind the domain contract.
  NoticeRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticeRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticeRepositoryHash();

  @$internal
  @override
  $ProviderElement<NoticeRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NoticeRepository create(Ref ref) {
    return noticeRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NoticeRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NoticeRepository>(value),
    );
  }
}

String _$noticeRepositoryHash() => r'165ad30ca939c34af4dc5cffb06c3adad105a90f';
