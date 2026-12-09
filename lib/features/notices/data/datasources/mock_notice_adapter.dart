import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;

/// Function signature for loading the raw notices JSON string.
typedef NoticeAssetLoader = Future<String> Function();

/// Dio [HttpClientAdapter] that serves mock notice endpoints from a local JSON
/// asset and keeps read flags in memory.
class MockNoticeAdapter implements HttpClientAdapter {
  MockNoticeAdapter({
    NoticeAssetLoader? assetLoader,
    this.responseDelay = const Duration(seconds: 5),
    Duration? saveDelay,
    DateTime Function()? clock,
  }) : _assetLoader =
           assetLoader ?? (() => rootBundle.loadString(defaultAssetPath)),
       _saveDelay =
           saveDelay ??
           (responseDelay == Duration.zero
               ? Duration.zero
               : const Duration(milliseconds: 500)),
       _clock = clock ?? DateTime.now;

  static const String defaultAssetPath = 'assets/mock/notices.json';

  final NoticeAssetLoader _assetLoader;
  final Duration responseDelay;
  final Duration _saveDelay;
  final DateTime Function() _clock;

  List<Map<String, dynamic>>? _notices;
  bool _failNextLoad = false;
  bool _failNextSave = false;
  bool _emptyNextLoad = false;

  /// Makes the next `GET /notices` answer `200` with an empty list once, to
  /// demonstrate the empty state without editing the JSON asset.
  void scheduleNextEmptyLoad() {
    _emptyNextLoad = true;
  }

  /// Schedules a one-shot failure on the next `GET /notices` request.
  void scheduleNextLoadFailure() {
    _failNextLoad = true;
  }

  /// Schedules a one-shot failure on the next `POST` read operation.
  void scheduleNextSaveFailure() {
    _failNextSave = true;
  }

  /// Applies persisted local read-state overrides into in-memory mock state.
  Future<void> applyReadOverrides(Map<String, bool> overrides) async {
    if (overrides.isEmpty) return;
    final notices = await _ensureLoaded();
    for (final notice in notices) {
      final id = notice['id'] as String?;
      if (id != null && overrides.containsKey(id)) {
        notice['is_read'] = overrides[id];
      }
    }
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    final method = options.method.toUpperCase();
    final path = options.path;
    final delay = method == 'GET' ? responseDelay : _saveDelay;
    if (delay > Duration.zero) {
      await Future<void>.delayed(delay);
    }

    if (method == 'GET' && path == '/notices') {
      return _handleGetNotices(options.queryParameters);
    }

    if (method == 'POST' && path == '/notices/read-all') {
      return _handleReadAll();
    }

    if (method == 'POST') {
      final segments = Uri.parse(path).pathSegments;
      if (segments.length == 3 && segments[0] == 'notices') {
        switch (segments[2]) {
          case 'read':
            return _handleSetReadState(segments[1], isRead: true);
          case 'unread':
            return _handleSetReadState(segments[1], isRead: false);
        }
      }
    }

    return _jsonResponse(404, {'error': 'Endpoint not found: $method $path'});
  }

  Future<ResponseBody> _handleGetNotices(
    Map<String, dynamic> queryParameters,
  ) async {
    if (_failNextLoad) {
      _failNextLoad = false;
      return _jsonResponse(503, {'error': 'Simulated load failure'});
    }

    if (_emptyNextLoad) {
      _emptyNextLoad = false;
      return _jsonResponse(200, {
        'server_time': _clock().toUtc().toIso8601String(),
        'notices': const <Object>[],
      });
    }

    final notices = await _ensureLoaded();
    final filterUnread = queryParameters['filter'] == 'unread';
    final filtered = filterUnread
        ? notices.where((n) => n['is_read'] == false).toList()
        : notices;

    return _jsonResponse(200, {
      'server_time': _clock().toUtc().toIso8601String(),
      'notices': filtered.map((n) => Map<String, dynamic>.from(n)).toList(),
    });
  }

  Future<ResponseBody> _handleSetReadState(
    String id, {
    required bool isRead,
  }) async {
    if (_failNextSave) {
      _failNextSave = false;
      return _jsonResponse(503, {'error': 'Simulated save failure'});
    }

    final notices = await _ensureLoaded();
    final index = notices.indexWhere((n) => n['id'] == id);
    if (index == -1) {
      return _jsonResponse(404, {'error': 'Notice not found: $id'});
    }

    notices[index]['is_read'] = isRead;
    return _jsonResponse(200, {'id': id, 'is_read': isRead});
  }

  Future<ResponseBody> _handleReadAll() async {
    if (_failNextSave) {
      _failNextSave = false;
      return _jsonResponse(503, {'error': 'Simulated save failure'});
    }

    final notices = await _ensureLoaded();
    var updatedCount = 0;
    for (final notice in notices) {
      if (notice['is_read'] == false) {
        notice['is_read'] = true;
        updatedCount++;
      }
    }

    return _jsonResponse(200, {'updated': updatedCount});
  }

  Future<List<Map<String, dynamic>>> _ensureLoaded() async {
    if (_notices != null) {
      return _notices!;
    }

    final raw = await _assetLoader();
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    // A missing/null `notices` key (e.g. the response commented out while
    // testing the empty state) is treated as an empty list.
    final list = ((decoded['notices'] as List<dynamic>?) ?? const [])
        .cast<Map<String, dynamic>>()
        .map((item) => Map<String, dynamic>.from(item))
        .toList();

    _notices = list;
    return list;
  }

  ResponseBody _jsonResponse(int statusCode, Map<String, dynamic> body) {
    return ResponseBody.fromString(
      jsonEncode(body),
      statusCode,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {
    _notices = null;
  }
}
