import 'package:dio/dio.dart';
import 'package:uuid/uuid.dart';

/// Dio interceptor injecting enterprise telemetry headers, correlation IDs,
/// and offline connectivity short-circuiting.
class SyncInterceptor extends Interceptor {
  SyncInterceptor({
    required this.isOnlineCheck,
    required this.authTokenProvider,
    Uuid? uuid,
  }) : _uuid = uuid ?? const Uuid();

  final bool Function() isOnlineCheck;
  final String? Function() authTokenProvider;
  final Uuid _uuid;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.headers['X-FieldOps-Client'] = 'flutter-fieldops-pro/1.0.0';
    options.headers['X-Correlation-ID'] = _uuid.v4();
    options.headers['X-Client-Timestamp'] = DateTime.now()
        .toUtc()
        .toIso8601String();

    final token = authTokenProvider();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    if (!isOnlineCheck()) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.connectionError,
          message: 'Device is operating in Offline Cached Mode.',
        ),
      );
      return;
    }

    handler.next(options);
  }
}
