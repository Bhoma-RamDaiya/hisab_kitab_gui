import 'package:hisab_kitab/core/network/api_client.dart';
import 'package:hisab_kitab/core/network/app_urls.dart';
import 'package:hisab_kitab/core/network/local_storage/tokan_storage.dart';
import 'package:hisab_kitab/features/auth/login/widget/login_input_helper.dart';
import 'package:hisab_kitab/model/user_session.dart';

class AuthRepository {
  final ApiClient apiClient;

  AuthRepository(this.apiClient);

  Future<UserSession> login(String identifier, String password) async {
    Map<String , dynamic>quaryParams = {};
    final input =LoginInputHelper.identify(identifier);
    if(input==LoginInputType.email){
      quaryParams['email'] = identifier;

    }else if(input==LoginInputType.username){
      quaryParams['username'] = identifier;
    } else {
      quaryParams['phoneNumber'] = identifier;
    }
    quaryParams['password'] = password;
    final response = await apiClient.post(
      AppUrls.login,
      data: quaryParams,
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
    Map<String , dynamic>quaryParams = {};
    quaryParams['name']= '$firstName $lastName';
    final input =LoginInputHelper.identify(email);
    if(input==LoginInputType.email){
      quaryParams['email'] = email;

    } else {
      quaryParams['phoneNumber'] = email;
    }

    quaryParams['password'] = password;
    quaryParams['dateOfBirth'] = dateOfBirth?.toIso8601String();
    quaryParams['gender'] = gender?.toUpperCase();


    final response = await apiClient.post(
      AppUrls.signup,
      data: quaryParams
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