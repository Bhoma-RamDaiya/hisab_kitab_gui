import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hisab_kitab/features/organization/bloc/organization_global_state.dart';

/// Persists both the active organization AND which mode (Personal vs
/// Organization) the user was in, so app restart can restore the exact
/// context — not just "which org," but "were they even inside an
/// organization at all, or intentionally in Personal mode."
class OrganizationStorage {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  static const _activeOrgIdKey = 'active_organization_id';
  static const _activeModeKey = 'active_app_mode';

  Future<void> saveActiveOrganizationId(int organizationId) async {
    await _storage.write(key: _activeOrgIdKey, value: organizationId.toString());
  }

  Future<int?> getActiveOrganizationId() async {
    final value = await _storage.read(key: _activeOrgIdKey);
    if (value == null) return null;
    return int.tryParse(value);
  }

  Future<void> saveActiveMode(AppMode mode) async {
    await _storage.write(key: _activeModeKey, value: mode.name);
  }

  /// Defaults to AppMode.personal if nothing was ever saved (e.g. first
  /// ever launch, or a user who has never entered Organization mode).
  Future<AppMode> getActiveMode() async {
    final value = await _storage.read(key: _activeModeKey);
    return AppMode.values.firstWhere(
          (m) => m.name == value,
      orElse: () => AppMode.personal,
    );
  }

  Future<void> clear() async {
    await _storage.delete(key: _activeOrgIdKey);
    await _storage.delete(key: _activeModeKey);
  }
}