import 'package:flutter/material.dart';
import 'package:hisab_kitab/core/common_component/device_type.dart';


class AppPadding {
  AppPadding._();

  static EdgeInsets page(BuildContext context) {
    if (DeviceType.isDesktop(context)) {
      return const EdgeInsets.symmetric(horizontal: 48, vertical: 44);
    } else {
      return const EdgeInsets.symmetric(horizontal: 20, vertical: 44);
    }
  }

  static EdgeInsets card(BuildContext context) {
    if (DeviceType.isDesktop(context)) {
      return const EdgeInsets.all(24);
    } else {
      return const EdgeInsets.all(16);
    }
  }
}