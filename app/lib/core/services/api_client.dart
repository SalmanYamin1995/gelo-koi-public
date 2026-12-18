import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../constants/app_constants.dart';

class ApiException implements Exception {
  const ApiException(
    this.message, {
    this.statusCode,
    this.errorCode,
    this.isNetworkError = false,
  });

  final String message;
  final int? statusCode;
  final String? errorCode;
  final bool isNetworkError;

  bool get isUpgradeRequired =>
      statusCode == 426 || errorCode == 'UPGRADE_REQUIRED';

  @override
  String toString() => 'ApiException($statusCode): $message';
}

class AuthResponse {
  const AuthResponse({
    required this.userId,
    required this.email,
    this.name,
    required this.accessToken,
    required this.refreshToken,
  });

  final String userId;
  final String email;
  final String? name;
  final String accessToken;
  final String refreshToken;

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>;
    return AuthResponse(
      userId: user['id'] as String,
      email: user['email'] as String,
      name: user['name'] as String?,
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
    );
  }
}

class TokenPair {
  const TokenPair({
    required this.accessToken,
    required this.refreshToken,
  });

  final String accessToken;
  final String refreshToken;
}

class SyncApiResponse {
  const SyncApiResponse({
    required this.serverTime,
    required this.accepted,
    required this.skippedStale,
    required this.changes,
  });

  final DateTime serverTime;
  final int accepted;
  final int skippedStale;
  final Map<String, dynamic> changes;

  factory SyncApiResponse.fromJson(Map<String, dynamic> json) {
    final pushResult =
        (json['pushResult'] as Map<String, dynamic>?) ?? const {};
    return SyncApiResponse(
      serverTime: DateTime.parse(json['serverTime'] as String).toUtc(),
      accepted: (pushResult['accepted'] as num?)?.toInt() ?? 0,
      skippedStale: (pushResult['skippedStale'] as num?)?.toInt() ?? 0,
      changes: (json['changes'] as Map<String, dynamic>?) ?? const {},
    );
  }
}

/// HTTP client for the Gelo Koi Next.js backend.
class ApiClient {
  ApiClient({http.Client? httpClient}) : _client = httpClient ?? http.Client();

  final http.Client _client;
  static const Duration _timeout = Duration(seconds: 12);

  Uri _uri(String baseUrl, String path) {
    final clean = baseUrl.trim().replaceAll(RegExp(r'/+$'), '');
    return Uri.parse('$clean$path');
  }

  Map<String, String> _defaultHeaders({
    String? accessToken,
    bool isJson = false,
  }) {
    return {
      AppConstants.apiVersionHeader: '${AppConstants.apiVersion}',
      AppConstants.appVersionHeader: AppConstants.appVersion,
      if (isJson) 'Content-Type': 'application/json',
      if (accessToken != null) 'Authorization': 'Bearer $accessToken',
    };
  }

  Future<bool> checkHealth(String baseUrl) async {
    try {
      final res = await _client
          .get(
            _uri(baseUrl, '/api/health'),
            headers: _defaultHeaders(),
          )
          .timeout(_timeout);
      return res.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  Future<AuthResponse> register({
    required String baseUrl,
    required String email,
    required String password,
    String? name,
  }) async {
    final data = await _postJson(
      baseUrl: baseUrl,
      path: '/api/auth/register',
      body: {
        'email': email.trim(),
        'password': password,
        if (name != null && name.trim().isNotEmpty) 'name': name.trim(),
      },
    );
    return AuthResponse.fromJson(data);
  }

  Future<AuthResponse> login({
    required String baseUrl,
    required String email,
    required String password,
  }) async {
    final data = await _postJson(
      baseUrl: baseUrl,
      path: '/api/auth/login',
      body: {
        'email': email.trim(),
        'password': password,
      },
    );
    return AuthResponse.fromJson(data);
  }

  Future<TokenPair> refreshTokens({
    required String baseUrl,
    required String refreshToken,
  }) async {
    final data = await _postJson(
      baseUrl: baseUrl,
      path: '/api/auth/refresh',
      body: {'refreshToken': refreshToken},
    );
    return TokenPair(
      accessToken: data['accessToken'] as String,
      refreshToken: data['refreshToken'] as String,
    );
  }

  Future<void> logout({
    required String baseUrl,
    required String refreshToken,
  }) async {
    try {
      await _postJson(
        baseUrl: baseUrl,
        path: '/api/auth/logout',
        body: {'refreshToken': refreshToken},
      );
    } catch (_) {
      // Best-effort server revoke; local sign-out always succeeds.
    }
  }

  Future<SyncApiResponse> sync({
    required String baseUrl,
    required String accessToken,
    DateTime? sinceUtc,
    Map<String, dynamic>? pushPayload,
  }) async {
    final data = await _postJson(
      baseUrl: baseUrl,
      path: '/api/sync',
      accessToken: accessToken,
      body: {
        'since': sinceUtc?.toUtc().toIso8601String(),
        if (pushPayload != null) 'push': pushPayload,
      },
    );
    return SyncApiResponse.fromJson(data);
  }

  Future<Map<String, dynamic>> _postJson({
    required String baseUrl,
    required String path,
    required Map<String, dynamic> body,
    String? accessToken,
  }) async {
    try {
      final res = await _client
          .post(
            _uri(baseUrl, path),
            headers: _defaultHeaders(
              accessToken: accessToken,
              isJson: true,
            ),
            body: jsonEncode(body),
          )
          .timeout(_timeout);

      final dynamic decoded =
          res.body.isNotEmpty ? jsonDecode(res.body) : const <String, dynamic>{};
      final map = decoded is Map<String, dynamic>
          ? decoded
          : <String, dynamic>{'data': decoded};

      if (res.statusCode >= 200 && res.statusCode < 300) {
        return map;
      }

      final errorMsg = (map['error'] as String?) ??
          'Request failed with status ${res.statusCode}';
      final errorCode = map['code'] as String?;
      throw ApiException(
        errorMsg,
        statusCode: res.statusCode,
        errorCode: errorCode,
      );
    } on ApiException {
      rethrow;
    } on SocketException catch (e) {
      throw ApiException(
        'Cannot reach server: ${e.message}',
        isNetworkError: true,
      );
    } on TimeoutException {
      throw const ApiException(
        'Server request timed out',
        isNetworkError: true,
      );
    } on http.ClientException catch (e) {
      throw ApiException(
        'Network error: ${e.message}',
        isNetworkError: true,
      );
    }
  }

  void dispose() {
    _client.close();
  }
}
