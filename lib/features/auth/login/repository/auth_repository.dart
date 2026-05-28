import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/local_storage/tokan_storage.dart';

class AuthRepository {
  final ApiClient apiClient = ApiClient();

  Future<dynamic> login(String userId, String password) async {
    final response = await apiClient.post(
      "/login",
      data: {
        "UserId": userId,
        "Password": password,
      },
    );

    final token = response.data["token"];
    // TokenStorage.setToken(token);
    return response;
  }
}