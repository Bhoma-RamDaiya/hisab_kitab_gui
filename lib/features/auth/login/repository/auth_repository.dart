import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';
import 'package:hisab_kitab/core/network/local_storage/tokan_storage.dart';
import 'package:hisab_kitab/model/user_session.dart';

class AuthRepository {
  final ApiClient apiClient;

  AuthRepository(this.apiClient);

  Future<UserSession> login(String email, String password) async {
    final response = await apiClient.post(
      AppUrls.login,
      data: {"email": email, "password": password},
    );

    if (response.statusCode == 200) {
      return UserSession.fromJson(response.data['data']);
    }

    final message = response.data is Map
        ? (response.data['message'] ?? 'Login failed')
        : 'Login failed';
    throw Exception(message.toString());
  }

  Future<UserSession> signup({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String? gender,
    required DateTime? dateOfBirth,
  }) async {
    final response = await apiClient.post(
      AppUrls.signup,
      data: {
        "name": '$firstName $lastName',
        "email": email,
        "username": email,
        "password": password,
        "dateOfBirth": dateOfBirth?.toIso8601String(),
        "gender": gender?.toUpperCase(),
      },
    );

    if (response.statusCode == 200) {
      return UserSession.fromJson(response.data['data']);
    }

    final message = response.data is Map
        ? (response.data['message'] ?? 'SignUp failed')
        : 'SignUp failed';
    throw Exception(message.toString());
  }


  Future<void> logout(String refreshToken) async {
    await apiClient.post(AppUrls.logout , data: {"refreshToken":refreshToken});
  }
}