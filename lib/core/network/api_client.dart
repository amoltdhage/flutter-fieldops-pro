import 'package:dio/dio.dart';

import 'sync_interceptor.dart';

/// Server response for a mutation sync attempt.
class SyncMutationResponse {
  const SyncMutationResponse({
    required this.statusCode,
    required this.serverVersion,
    this.conflictDetected = false,
    this.remotePayload,
    this.remoteTimestamp,
  });

  final int statusCode;
  final int serverVersion;
  final bool conflictDetected;
  final Map<String, dynamic>? remotePayload;
  final DateTime? remoteTimestamp;
}

/// Abstract sync transport allowing seamless switching between live Dio HTTP
/// endpoints and deterministic simulated/offline-capable edge gateway.
abstract class SyncRemoteTransport {
  Future<SyncMutationResponse> pushMutation({
    required String entityId,
    required String mutationType,
    required Map<String, dynamic> payload,
    required int baseVersion,
    required DateTime clientTimestamp,
  });

  void seedRemoteConflict({
    required String entityId,
    required Map<String, dynamic> remotePayload,
    required int serverVersion,
    required DateTime remoteTimestamp,
  });
}

/// Enterprise Dio-backed API client with offline interceptor and simulated
/// conflict-capable remote gateway fallback for local/field demos.
class ApiClient implements SyncRemoteTransport {
  ApiClient({
    String baseUrl = 'https://api.fieldops.enterprise.local/v1',
    bool Function()? isOnlineCheck,
    String? Function()? authTokenProvider,
    Dio? dio,
    this._useSimulatedGateway = true,
  }) : _isOnlineCheck = isOnlineCheck ?? (() => true),
       _dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: baseUrl,
               connectTimeout: const Duration(seconds: 6),
               receiveTimeout: const Duration(seconds: 10),
               headers: const {'Content-Type': 'application/json'},
             ),
           ) {
    _dio.interceptors.add(
      SyncInterceptor(
        isOnlineCheck: _isOnlineCheck,
        authTokenProvider: authTokenProvider ?? () => 'demo-field-jwt-token',
      ),
    );
  }

  final Dio _dio;
  final bool Function() _isOnlineCheck;
  final bool _useSimulatedGateway;

  // Simulated server-side document versions & states for offline OT testing.
  final Map<String, _SimulatedServerRecord> _serverStore = {};

  Dio get rawDio => _dio;

  @override
  void seedRemoteConflict({
    required String entityId,
    required Map<String, dynamic> remotePayload,
    required int serverVersion,
    required DateTime remoteTimestamp,
  }) {
    _serverStore[entityId] = _SimulatedServerRecord(
      version: serverVersion,
      payload: Map<String, dynamic>.from(remotePayload),
      updatedAt: remoteTimestamp,
    );
  }

  @override
  Future<SyncMutationResponse> pushMutation({
    required String entityId,
    required String mutationType,
    required Map<String, dynamic> payload,
    required int baseVersion,
    required DateTime clientTimestamp,
  }) async {
    if (!_isOnlineCheck()) {
      throw DioException(
        requestOptions: RequestOptions(path: '/sync/mutation'),
        type: DioExceptionType.connectionError,
        message: 'Offline mode active: mutation queued in SQLite.',
      );
    }

    if (!_useSimulatedGateway) {
      final response = await _dio.post<Map<String, dynamic>>(
        '/sync/mutation',
        data: {
          'entityId': entityId,
          'type': mutationType,
          'payload': payload,
          'baseVersion': baseVersion,
          'clientTimestamp': clientTimestamp.toIso8601String(),
        },
      );

      final body = response.data ?? const <String, dynamic>{};
      return SyncMutationResponse(
        statusCode: response.statusCode ?? 200,
        serverVersion:
            (body['serverVersion'] as num?)?.toInt() ?? baseVersion + 1,
        conflictDetected: response.statusCode == 409,
        remotePayload: body['remotePayload'] as Map<String, dynamic>?,
        remoteTimestamp: body['remoteTimestamp'] != null
            ? DateTime.tryParse(body['remoteTimestamp'].toString())
            : null,
      );
    }

    // Simulated enterprise sync gateway with optimistic concurrency check.
    await Future<void>.delayed(const Duration(milliseconds: 120));

    final existing = _serverStore[entityId];
    if (existing != null && existing.version > baseVersion) {
      return SyncMutationResponse(
        statusCode: 409,
        serverVersion: existing.version,
        conflictDetected: true,
        remotePayload: Map<String, dynamic>.from(existing.payload),
        remoteTimestamp: existing.updatedAt,
      );
    }

    final nextVersion = (existing?.version ?? baseVersion) + 1;
    _serverStore[entityId] = _SimulatedServerRecord(
      version: nextVersion,
      payload: Map<String, dynamic>.from(payload)..['version'] = nextVersion,
      updatedAt: DateTime.now().toUtc(),
    );

    return SyncMutationResponse(
      statusCode: 200,
      serverVersion: nextVersion,
      conflictDetected: false,
    );
  }
}

class _SimulatedServerRecord {
  _SimulatedServerRecord({
    required this.version,
    required this.payload,
    required this.updatedAt,
  });

  final int version;
  final Map<String, dynamic> payload;
  final DateTime updatedAt;
}
