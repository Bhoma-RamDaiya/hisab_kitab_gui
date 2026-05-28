import 'package:flutter/material.dart';

class AppSidebarItemModel {
  final String title;
  final IconData icon;
  final String routePath;
  
  /// Optional list of roles permitted to view this navigation item.
  /// If null or empty, all authenticated users can view this item.
  final List<String>? permittedRoles;
  
  /// Optional badge widget to display on the side of the item (e.g. notifications count, "New").
  final Widget? badge;

  const AppSidebarItemModel({
    required this.title,
    required this.icon,
    required this.routePath,
    this.permittedRoles,
    this.badge,
  });
}
