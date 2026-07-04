import 'package:hisab_kitab/model/user_session.dart';

import 'local_storage/storage_factory.dart';
import 'local_storage/tokan_storage.dart';

class SessionManager {
  SessionManager._();

  static final SessionManager instance =
  SessionManager._();

  UserSession? _session;

  UserSession? get session => _session;

  String? get accessToken =>
      _session?.accessToken;

  String? get refreshToken =>
      _session?.refreshToken;

  num? get userId =>
      _session?.userId;

  String? get userRole =>
      _session?.userRole;

  bool get isLoggedIn =>
      _session != null;

  final TokenStorage _storage =
  StorageFactory.create();

  Future<void> saveSession(
      UserSession session,
      ) async {
    _session = session;

    await _storage.saveSession(session);
  }

  Future<void> loadSession() async {
    _session = await _storage.getSession();
  }

  Future<void> clearSession() async {
    _session = null;

    await _storage.clear();
  }
}