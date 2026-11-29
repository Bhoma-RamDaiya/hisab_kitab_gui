import 'package:dio/dio.dart';
import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';

class WorkerRepository {
  final ApiClient apiClient;
  WorkerRepository(this.apiClient);

  Future<List<dynamic>> getMembers(int orgId) async {
    final response = await apiClient.get(
      AppUrls.getMembers(orgId),
    );
    return (response.data['data'] as List<dynamic>?) ?? [];
  }
}
