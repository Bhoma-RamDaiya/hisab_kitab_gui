import 'package:dio/dio.dart';

class ApiClient {
  final Dio dio;

  ApiClient(this.dio);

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