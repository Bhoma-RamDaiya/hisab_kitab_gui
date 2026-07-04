import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';
import 'package:hisab_kitab/theme/theme.dart';

class TailorsView extends StatelessWidget {
  const TailorsView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final tailors = [
      _Tailor(
        name: 'Albert Flores',
        specialty: 'Suits & Coats',
        activeTasks: 5,
        efficiency: '98%',
        avatarInitials: 'AF',
      ),
      _Tailor(
        name: 'Eleanor Pena',
        specialty: 'Bridal Gowns',
        activeTasks: 3,
        efficiency: '95%',
        avatarInitials: 'EP',
      ),
      _Tailor(
        name: 'Kathryn Murphy',
        specialty: 'Shirts & Trousers',
        activeTasks: 7,
        efficiency: '91%',
        avatarInitials: 'KM',
      ),
      _Tailor(
        name: 'Guy Hawkins',
        specialty: 'Leather Alterations',
        activeTasks: 2,
        efficiency: '89%',
        avatarInitials: 'GH',
      ),
      _Tailor(
        name: 'Jane Cooper',
        specialty: 'Embroidery & Finishes',
        activeTasks: 4,
        efficiency: '97%',
        avatarInitials: 'JC',
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: AppPadding.page(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Header ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tailor Roster',
                      style: AppTextStyles.pageTitle.copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    const Text(
                      'Manage staff assignments, workloads, and efficiency metrics.',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    context.read<LayoutBloc>().add(
                      ShowEndDrawer(_buildAddTailorDrawer(context)),
                    );
                  },
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Add Tailor'),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.lg),

            // --- Tailors List ---
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: tailors.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: AppSpacing.md),
              itemBuilder: (context, index) {
                final tailor = tailors[index];
                return AppCard(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: AppColors.primaryLight,
                        child: Text(
                          tailor.avatarInitials,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tailor.name,
                              style: AppTextStyles.tableCellPrimary.copyWith(
                                color: isDark
                                    ? Colors.white
                                    : AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              tailor.specialty,
                              style: AppTextStyles.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      _buildMetric(
                        context,
                        'Active Tasks',
                        '${tailor.activeTasks} orders',
                        AppColors.primary,
                      ),
                      const SizedBox(width: AppSpacing.lg),
                      _buildMetric(
                        context,
                        'Efficiency',
                        tailor.efficiency,
                        AppColors.success,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      IconButton(
                        icon: const Icon(Icons.edit_rounded, size: 20),
                        onPressed: () {},
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetric(
    BuildContext context,
    String label,
    String value,
    Color color,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: AppTextStyles.bodySmall.copyWith(fontSize: 11)),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTextStyles.body.copyWith(
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }

  Widget _buildAddTailorDrawer(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Add New Tailor', style: AppTextStyles.sectionTitle),
          const SizedBox(height: AppSpacing.md),
          const LabelCustomWidget(
            isMobileView: false,
            label: 'Full Name',
            widget: const AppTextFieldFormWidget(
              hint: 'e.g. John Doe',
            ),
          ),

          const SizedBox(height: AppSpacing.md),
          AppDropdownCustom<String>(
            label: 'Specialization Specialty',
            items: const [
              'Suits & Coats',
              'Bridal Gowns',
              'Shirts & Trousers',
              'Alterations',
              'Embroidery',
            ],
            itemLabel: (v) => v,
            onChanged: (val) {},
            hintText: 'Select specialty...',
          ),
          const SizedBox(height: AppSpacing.md),
          const LabelCustomWidget(
            isMobileView: false,
            label: 'Target Daily Workload (Hours)',
            widget: const AppTextFieldFormWidget(
              hint: 'e.g. 8',
              keyboardType: TextInputType.number,
            ),
          ),

          const Spacer(),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('New tailor added successfully!'),
                      ),
                    );
                  },
                  child: const Text('Save Tailor'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Tailor {
  final String name;
  final String specialty;
  final int activeTasks;
  final String efficiency;
  final String avatarInitials;

  const _Tailor({
    required this.name,
    required this.specialty,
    required this.activeTasks,
    required this.efficiency,
    required this.avatarInitials,
  });
}
