import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/layout/models/app_sidebar_item_model.dart';
import 'package:hisab_kitab/core/layout/widgets/app_sidebar_item.dart';
import 'package:hisab_kitab/core/layout/widgets/app_profile_section.dart';
import 'package:hisab_kitab/core/layout/widgets/app_theme_switch.dart';
import 'package:hisab_kitab/core/layout/widgets/app_logout_tile.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_state.dart';

// class AppNavigationDrawer extends StatelessWidget {
//   final List<AppSidebarItemModel> menuItems;
//
//   const AppNavigationDrawer({
//     super.key,
//     required this.menuItems,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final themeColors = context.appColors;
//
//     return Drawer(
//       backgroundColor: Theme.of(context).canvasColor,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.only(
//           topRight: Radius.circular(AppRadius.lg),
//           bottomRight: Radius.circular(AppRadius.lg),
//         ),
//       ),
//       child: SafeArea(
//         child: Column(
//           children: [
//             // --- Drawer Header ---
//             Padding(
//               padding: const EdgeInsets.symmetric(
//                 horizontal: AppSpacing.lg,
//                 vertical: AppSpacing.md,
//               ),
//               child: Row(
//                 children: [
//                   Container(
//                     width: 32,
//                     height: 32,
//                     decoration: BoxDecoration(
//                       color: AppColors.primary,
//                       borderRadius: BorderRadius.circular(AppRadius.sm),
//                     ),
//                     child: const Icon(
//                       Icons.dashboard_customize_rounded,
//                       color: Colors.white,
//                       size: 18,
//                     ),
//                   ),
//                   const SizedBox(width: AppSpacing.sm),
//                   Text(
//                     'HisabKitab',
//                     style: TextStyle(
//                       fontFamily: 'Inter',
//                       fontSize: 18,
//                       fontWeight: FontWeight.w700,
//                       color: themeColors.textPrimary,
//                       letterSpacing: -0.3,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             const SizedBox(height: AppSpacing.sm),
//
//             // --- Menu Items ---
//             Expanded(
//               child: BlocBuilder<LayoutBloc, LayoutState>(
//                 builder: (context, layoutState) {
//                   return BlocBuilder<AuthBloc, AuthState>(
//                     builder: (context, authState) {
//                       // Retrieve current user role for filtering
//                       String? userRole;
//                       if (authState is AuthAuthenticated) {
//                         userRole = authState.session.userRole.toLowerCase();
//                       }
//
//                       // Filter menu items by role
//                       final filteredItems = menuItems.where((item) {
//                         if (item.permittedRoles == null || item.permittedRoles!.isEmpty) {
//                           return true;
//                         }
//                         if (userRole == null) return false;
//                         return item.permittedRoles!
//                             .map((r) => r.toLowerCase())
//                             .contains(userRole);
//                       }).toList();
//
//                       return ListView.builder(
//                         itemCount: filteredItems.length,
//                         padding: EdgeInsets.zero,
//                         itemBuilder: (context, index) {
//                           final item = filteredItems[index];
//                           final isActive = layoutState.activeRoute == item.routePath;
//
//                           return AppSidebarItem(
//                             item: item,
//                             isActive: isActive,
//                             isCollapsed: false, // Never collapsed in Drawer
//                             onTap: () {
//                               context.read<LayoutBloc>().add(SetActiveRoute(item.routePath));
//                               Navigator.pop(context); // Close mobile drawer
//                               context.go(item.routePath);
//                             },
//                           );
//                         },
//                       );
//                     },
//                   );
//                 },
//               ),
//             ),
//
//             const Divider(height: 1),
//
//             // --- Footer ---
//             Padding(
//               padding: const EdgeInsets.all(AppSpacing.md),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   const AppProfileSection(),
//                   const SizedBox(height: AppSpacing.sm),
//                   const AppThemeSwitch(),
//                   const SizedBox(height: AppSpacing.xs),
//                   const AppLogoutTile(),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// class AppTopBar extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 64,
//       padding: const EdgeInsets.symmetric(horizontal: 24),
//       decoration: BoxDecoration(
//         color: Theme.of(context).canvasColor,
//         border: Border(
//           bottom: BorderSide(
//             color: context.appColors.border,
//           ),
//         ),
//       ),
//       child: Row(
//         children: [
//           const Spacer(),
//
//           AppProfileSection( isHeader:  true,),
//
//           const SizedBox(width: 12),
//
//           AppThemeSwitch(compact: true,),
//
//           const SizedBox(width: 12),
//
//           AppLogoutTile(isHeader: true,),
//         ],
//       ),
//     );
//   }
// }