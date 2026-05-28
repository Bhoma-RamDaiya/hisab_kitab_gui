import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hisab_kitab/core/network/local_storage/tokan_storage.dart';

import 'dart:convert';

import 'package:hisab_kitab/model/user_session.dart';

class MobileTokenStorage implements TokenStorage {
  final FlutterSecureStorage storage =
  const FlutterSecureStorage();

  static const sessionKey = 'user_session';

  @override
  Future<void> saveSession(
      UserSession session,
      ) async {
    await storage.write(
      key: sessionKey,
      value: jsonEncode(session.toJson()),
    );
  }

  @override
  Future<UserSession?> getSession() async {
    final jsonString =
    await storage.read(key: sessionKey);

    if (jsonString == null) return null;

    return UserSession.fromJson(
      jsonDecode(jsonString),
    );
  }

  @override
  Future<void> clear() async {
    await storage.deleteAll();
  }

  // @override
  // Future<void> saveAccessToken(String token) {
  //   // TODO: implement saveAccessToken
  //   throw UnimplementedError();
  // }
}