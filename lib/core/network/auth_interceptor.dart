import 'dart:async';

import 'package:dio/dio.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';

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
    print('🔴 onError TRIGGERED: ${err.requestOptions.path} - status: ${err.response?.statusCode}');
    if (_isRefreshApi(err.requestOptions.path)) {
      await SessionManager.instance.clearSession();
      return handler.next(err);
    }

    final alreadyRetried = err.requestOptions.extra['retried'] == true;

    if (err.response?.statusCode == 401 && !alreadyRetried) {
      try {
        await _refreshToken();

        final accessToken = SessionManager.instance.accessToken;
        print('-=========================================${accessToken}');
        final retryOptions = err.requestOptions
          ..headers['Authorization'] = 'Bearer $accessToken'
          ..extra['retried'] = true;

        final response = await dio.fetch(retryOptions);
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
    final refreshToken =
        SessionManager.instance.refreshToken;
    _refreshCompleter = Completer<void>();
Map<String, dynamic> postData = {
  'refreshToken':refreshToken
};
    try {
      final response = await dio.post(
        AppUrls.refreshToken,data: postData

      );

      final data = response.data;
      final currentSession =
          SessionManager.instance.session;

      if (currentSession == null) {
        print('-========================================= nulllll');
        throw Exception('Session expired');
      }

      final updatedSession =
      currentSession.copyWith(
        accessToken: data['data']['accessToken'],
      );

      await SessionManager.instance
          .saveSession(updatedSession);
print('-========================================= access token${updatedSession.accessToken}');
      _refreshCompleter?.complete();

    } catch (e) {
      print('-========================================= error ');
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
    return path.contains(AppUrls.refreshToken);
  }
}