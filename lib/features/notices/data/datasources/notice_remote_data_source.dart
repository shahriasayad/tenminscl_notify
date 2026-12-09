import 'package:dio/dio.dart';

import '../models/mark_read_response_dto.dart';
import '../models/notices_response_dto.dart';
import '../models/read_all_response_dto.dart';

/// Remote data-source contract for notice API endpoints.
abstract interface class NoticeRemoteDataSource {
  Future<NoticesResponseDto> fetchNotices({bool unreadOnly = false});

  Future<MarkReadResponseDto> markAsRead(String id);

  Future<MarkReadResponseDto> markAsUnread(String id);

  Future<ReadAllResponseDto> markAllAsRead();
}

/// [Dio]-backed implementation of [NoticeRemoteDataSource].
class DioNoticeRemoteDataSource implements NoticeRemoteDataSource {
  DioNoticeRemoteDataSource(this._dio);

  final Dio _dio;

  @override
  Future<NoticesResponseDto> fetchNotices({bool unreadOnly = false}) async {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? const {'filter': 'unread'} : null,
    );
    return NoticesResponseDto.fromJson(response.data!);
  }

  @override
  Future<MarkReadResponseDto> markAsRead(String id) async {
    final response = await _dio.post<Map<String, dynamic>>('/notices/$id/read');
    return MarkReadResponseDto.fromJson(response.data!);
  }

  @override
  Future<MarkReadResponseDto> markAsUnread(String id) async {
    final response = await _dio.post<Map<String, dynamic>>(
      '/notices/$id/unread',
    );
    return MarkReadResponseDto.fromJson(response.data!);
  }

  @override
  Future<ReadAllResponseDto> markAllAsRead() async {
    final response = await _dio.post<Map<String, dynamic>>('/notices/read-all');
    return ReadAllResponseDto.fromJson(response.data!);
  }
}
