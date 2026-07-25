import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_event.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';

class AppLogoutTile extends StatelessWidget {
  final bool isHeader;
  const AppLogoutTile({super.key, this.isHeader= false});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LayoutBloc, LayoutState>(
      builder: (context, layoutState) {
        final isCollapsed = layoutState.isSidebarCollapsed;

        if (isCollapsed|| isHeader) {
          return Tooltip(
            message: 'Logout',
            child: InkWell(
              onTap: () => _showLogoutDialog(context),
              borderRadius: BorderRadius.circular(AppRadius.sm),
              child: Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                child: const Icon(
                  Icons.logout_rounded,
                  color: AppColors.error,
                  size: 20,
                ),
              ),
            ),
          );
        }

        return Container(
          margin: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
          child: Material(
            child: ListTile(
              onTap: () => _showLogoutDialog(context),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppRadius.md),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 12),
              leading: const Icon(
                Icons.logout_rounded,
                color: AppColors.error,
                size: 20,
              ),
              title: Text(
                'Sign Out',
                style: AppTextStyles.navItem.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppColors.error,
                ),
              ),
              hoverColor: AppColors.errorLight.withValues(alpha:0.1),
            ),
          ),
        );
      },
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Confirm Sign Out'),
          content: const Text('Are you sure you want to log out of your session?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Cancel',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                context.read<AuthBloc>().add(UserLoggedOut());
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: Colors.white,
              ),
              child: const Text('Sign Out'),
            ),
          ],
        );
      },
    );
  }
}
