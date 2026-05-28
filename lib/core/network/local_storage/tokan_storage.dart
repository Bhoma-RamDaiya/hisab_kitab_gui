import 'package:hisab_kitab/model/user_session.dart';

abstract class TokenStorage {
  // Future<void> saveAccessToken(String token);

  // Future<String?> getAccessToken();
  //
  // Future<void> saveRefreshToken(String token);
  //
  // Future<String?> getRefreshToken();

  Future<void> saveSession(UserSession session);

  Future<UserSession?> getSession();

  Future<void> clear();
}