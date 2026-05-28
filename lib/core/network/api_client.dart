import 'package:dio/dio.dart';
import 'package:hisab_kitab/core/network/auth_interceptor.dart';

class ApiClient {
  final Dio dio;

  ApiClient._internal(this.dio);

  factory ApiClient() {
    final dio = Dio(
      BaseOptions(
        baseUrl: "https://your-base-url.com/api",
        connectTimeout: const Duration(seconds: 60),
        receiveTimeout: const Duration(seconds: 60),
        headers: {"Content-Type": "application/json"},
        extra: {'withCredentials': true},
      ),
    );

    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));

    dio.interceptors.add(AuthInterceptor(dio));

    return ApiClient._internal(dio);
  }

  Future<Response> get(String path, {Map<String, dynamic>? query}) async {
    return dio.get(path, queryParameters: query);
  }

  Future<Response> post(
    String path, {
    dynamic data,
    dynamic queryParameters,
  }) async {
    return dio.post(path, data: data, queryParameters: queryParameters);
  }

  Future<Response> put(
    String path, {
    dynamic data,
    dynamic queryParameters,
  }) async {
    return dio.put(path, data: data, queryParameters: queryParameters);
  }

  Future<Response> delete(String path, {dynamic data}) async {
    return dio.delete(path, data: data);
  }
}
