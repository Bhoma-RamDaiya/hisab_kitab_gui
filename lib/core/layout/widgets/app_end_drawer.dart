import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';

class AppEndDrawer extends StatelessWidget {
  const AppEndDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Drawer(
      backgroundColor: Theme.of(context).canvasColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(AppRadius.lg),
          bottomLeft: Radius.circular(AppRadius.lg),
        ),
      ),
      width: 400, // Premium wide sheet for details panels / filters / forms
      child: SafeArea(
        child: BlocBuilder<LayoutBloc, LayoutState>(
          builder: (context, layoutState) {
            final content = layoutState.endDrawerContent;

            if (content == null) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.dashboard_customize_outlined,
                      color: isDark ? Colors.white30 : Colors.black26,
                      size: 48,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'No contextual content',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: isDark ? Colors.white38 : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              );
            }

            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Drawer Close Header
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.sm,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Details & Actions',
                        style: AppTextStyles.sectionTitle.copyWith(
                          color: isDark ? Colors.white : AppColors.textPrimary,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded),
                        tooltip: 'Close details',
                        onPressed: () {
                          Navigator.pop(context); // close drawer
                          context.read<LayoutBloc>().add(ClearEndDrawer());
                        },
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1),
                
                // Content area
                Expanded(
                  child: content,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
