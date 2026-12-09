import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connectivity.g.dart';

/// Reports whether the device currently has a working internet connection.
abstract interface class ConnectivityChecker {
  Future<bool> hasConnection();
}

/// Checks connectivity with a lightweight DNS lookup.
///
/// The mock API itself is local, so without this check switching the device
/// offline would never surface the error state required by the brief.
class DnsConnectivityChecker implements ConnectivityChecker {
  const DnsConnectivityChecker({
    this.host = 'example.com',
    this.timeout = const Duration(seconds: 3),
  });

  final String host;
  final Duration timeout;

  @override
  Future<bool> hasConnection() async {
    try {
      final result = await InternetAddress.lookup(host).timeout(timeout);
      return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
    } on SocketException {
      return false;
    } on TimeoutException {
      return false;
    }
  }
}

/// Rejects requests with [DioExceptionType.connectionError] while offline.
class ConnectivityInterceptor extends Interceptor {
  ConnectivityInterceptor(this._checker);

  final ConnectivityChecker _checker;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (await _checker.hasConnection()) {
      handler.next(options);
      return;
    }
    handler.reject(
      DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
        message: 'No internet connection',
      ),
    );
  }
}

@Riverpod(keepAlive: true)
ConnectivityChecker connectivityChecker(Ref ref) {
  return const DnsConnectivityChecker();
}
