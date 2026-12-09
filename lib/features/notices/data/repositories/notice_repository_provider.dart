import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_client.dart';
import '../../domain/repositories/notice_repository.dart';
import '../datasources/mock_notice_adapter.dart';
import '../datasources/notice_local_storage.dart';
import '../datasources/notice_remote_data_source.dart';
import 'notice_repository_impl.dart';

part 'notice_repository_provider.g.dart';

/// Provides the [MockNoticeAdapter] used by the notices [Dio] client.
@Riverpod(keepAlive: true)
MockNoticeAdapter mockNoticeAdapter(Ref ref) {
  final adapter = MockNoticeAdapter();
  ref.onDispose(adapter.close);
  return adapter;
}

/// Provides the [NoticeLocalStorage] implementation.
@Riverpod(keepAlive: true)
NoticeLocalStorage noticeLocalStorage(Ref ref) {
  return SharedPreferencesNoticeLocalStorage();
}

/// Provides the [NoticeRepository] behind the domain contract.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  final baseDio = ref.watch(dioClientProvider);
  final adapter = ref.watch(mockNoticeAdapterProvider);
  final dio = Dio(baseDio.options)..httpClientAdapter = adapter;

  return NoticeRepositoryImpl(
    remoteDataSource: DioNoticeRemoteDataSource(dio),
    localStorage: ref.watch(noticeLocalStorageProvider),
    mockAdapter: adapter,
  );
}
