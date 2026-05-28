import 'package:flutter/foundation.dart';
import 'package:hisab_kitab/core/network/local_storage/tokan_storage.dart';

import 'mobile_token_storage.dart';

import 'web_token_storage.dart';

class StorageFactory {
  static TokenStorage create() {
    if (kIsWeb) {
      return WebTokenStorage();
    }
    return MobileTokenStorage();
  }
}