import 'dart:async';

import 'package:dio/dio.dart';

import 'session_manager.dart';

class AuthInterceptor extends Interceptor {
  final Dio dio;

  AuthInterceptor(this.dio);

  Completer<void>? _refreshCompleter;

  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    /// Skip token for auth APIs
    if (_isAuthApi(options.path)) {
      return handler.next(options);
    }

    final token =
        SessionManager.instance.accessToken;

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] =
      'Bearer $token';
    }

    handler.next(options);
  }

  @override
  void onError(
      DioException err,
      ErrorInterceptorHandler handler,
      ) async {
    /// Ignore refresh API failure loop
    if (_isRefreshApi(err.requestOptions.path)) {
      await SessionManager.instance.clearSession();

      return handler.next(err);
    }

    if (err.response?.statusCode == 401) {
      try {
        await _refreshToken();

        final accessToken =
            SessionManager.instance.accessToken;

        err.requestOptions.headers['Authorization'] =
        'Bearer $accessToken';

        final response =
        await dio.fetch(err.requestOptions);

        return handler.resolve(response);
      } catch (e) {
        await SessionManager.instance.clearSession();

        return handler.next(err);
      }
    }

    handler.next(err);
  }

  Future<void> _refreshToken() async {
    /// If refresh already running
    if (_refreshCompleter != null) {
      return _refreshCompleter!.future;
    }

    _refreshCompleter = Completer<void>();

    try {
      final response = await dio.post(
        '/auth/refresh-token',
      );

      final data = response.data;

      final currentSession =
          SessionManager.instance.session;

      if (currentSession == null) {
        throw Exception('Session expired');
      }

      final updatedSession =
      currentSession.copyWith(
        accessToken: data['accessToken'],
      );

      await SessionManager.instance
          .saveSession(updatedSession);

      _refreshCompleter?.complete();
    } catch (e) {
      _refreshCompleter?.completeError(e);

      rethrow;
    } finally {
      _refreshCompleter = null;
    }
  }

  bool _isAuthApi(String path) {
    return path.contains('/auth/login') ||
        path.contains('/auth/register') ||
        path.contains('/auth/refresh-token');
  }

  bool _isRefreshApi(String path) {
    return path.contains('/auth/refresh-token');
  }
}