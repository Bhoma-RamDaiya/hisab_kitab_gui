import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/features/organization/bloc/organization_global_state.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/common_component/common_data_table.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/features/product/bloc/product_bloc.dart';
import 'package:hisab_kitab/features/product/bloc/product_event.dart';
import 'package:hisab_kitab/features/product/bloc/product_state.dart';
import 'package:hisab_kitab/features/product/data/product_model.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_event.dart';
import 'package:hisab_kitab/features/organization/bloc/organization_bloc.dart';
import 'package:hisab_kitab/features/product/view/product_dialog.dart';

class SettingsView extends StatefulWidget {
  const SettingsView({super.key});

  @override
  State<SettingsView> createState() => _SettingsViewState();
}

class _SettingsViewState extends State<SettingsView> {
  String _activeTab = 'GENERAL';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: AppPadding.page(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Title & Subtitle ---
            const Text(
              'Settings',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 4),
            const Text(
              'Manage your industrial workspace preferences and account security.',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: AppSpacing.lg),

            // --- Split view Layout ---
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Tabs menu
                SizedBox(
                  width: 220,
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF253649) : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
                        ),
                        child: Column(
                          children: [
                            _buildTabItem('GENERAL', Icons.settings_rounded),
                            _buildTabItem('SECURITY', Icons.lock_outline_rounded),
                            _buildTabItem('NOTIFICATIONS', Icons.notifications_none_rounded),
                            BlocBuilder<OrganizationBloc, OrganizationGlobalState>(
                              builder: (context, orgState) {
                                if (!orgState.isInOrganizationContext) {
                                  return const SizedBox.shrink();
                                }
                                return _buildTabItem(
                                  'PRODUCTS',
                                  Icons.inventory_2_outlined,
                                  onTap: () {
                                    setState(() => _activeTab = 'PRODUCTS');
                                    final orgId = orgState.activeOrganization?.id ?? 0;
                                    context.read<ProductBloc>().add(GetProductsEvent(orgId));
                                  },
                                );
                              },
                            ),
                            _buildTabItem('BILLING', Icons.receipt_long_rounded),
                            _buildTabItem('THEME', Icons.palette_outlined),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Red logout list tile
                      Container(
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF253649) : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
                        ),
                        child: Material(
                          child: ListTile(
                            leading: const Icon(Icons.logout_rounded, color: Colors.red, size: 18),
                            title: const Text('LOGOUT', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 13)),
                            onTap: () {
                              context.read<AuthBloc>().add(UserLoggedOut());
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 24),

                // Right Panel details
                Expanded(
                  child: _activeTab == 'PRODUCTS'
                      ? _buildProductsPanel(context, isDark)
                      : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Panel 1: Profile Information
                      _buildProfileInfoPanel(context, isDark),
                      const SizedBox(height: 24),

                      // Panel 2: Workspace Branding
                      _buildWorkspaceBrandingPanel(context, isDark),
                      const SizedBox(height: 24),

                      // Discard / Save row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {},
                            child: const Text('Discard Changes', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                          ),
                          const SizedBox(width: 16),
                          AppAnimatedButton(
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(content: Text('Settings saved successfully!')),
                              );
                            },
                            text: 'Save Changes',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductsPanel(BuildContext context, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Products',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            AppAnimatedButton(
              text: 'Add Product',
              icon: Icons.add_rounded,
              onTap: () => ProductDialog.show(context),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.md),
        BlocBuilder<ProductBloc, ProductState>(
          builder: (context, state) {
            return CommonDataTable<ProductModel>(
              isLoading: state.isProductsLoading,
              items: state.products,
              emptyMessage: 'No products found',
              columns: [
                TableColumnConfig(
                  title: 'Name',
                  flex: 2,
                  cellBuilder: (_, p) => Text(
                    p.name ?? '',
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
                TableColumnConfig(
                  title: 'Description',
                  flex: 3,
                  cellBuilder: (_, p) => Text(p.description ?? ''),
                ),
                TableColumnConfig(
                  title: 'Measurements',
                  flex: 1,
                  cellBuilder: (_, p) =>
                      Text('${p.measurements?.length ?? 0}'),
                ),
                TableColumnConfig(
                  title: 'Actions',
                  width: 120,
                  cellBuilder: (_, p) => Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'View',
                        icon: const Icon(Icons.visibility_outlined, size: 18),
                        onPressed: () => ProductDialog.show(
                          context,
                          mode: ProductDialogMode.view,
                          product: p,
                        ),
                      ),
                      IconButton(
                        tooltip: 'Update',
                        icon: const Icon(Icons.edit_outlined, size: 18),
                        onPressed: () => ProductDialog.show(
                          context,
                          mode: ProductDialogMode.edit,
                          product: p,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildTabItem(String tab, IconData icon, {VoidCallback? onTap}) {
    final active = _activeTab == tab;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = active ? Colors.white : Colors.grey;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap ?? () => setState(() => _activeTab = tab),
          borderRadius: BorderRadius.circular(8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: active ? const Color(0xFF4F46E5) : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                Icon(icon, color: color, size: 18),
                const SizedBox(width: 16),
                Text(
                  tab,
                  style: TextStyle(
                    fontFamily: 'Inter',
                    fontWeight: FontWeight.bold,
                    color: color,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProfileInfoPanel(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Profile Information', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Row(
            children: const [
              Expanded(
               child:   LabelCustomWidget(
                  isMobileView: false,
                 label: 'FULL NAME',
                  widget: AppTextFieldFormWidget(
                    hint: 'Name',
                    backgroundColor: Colors.transparent,
                  ),
                ),
              ),
              SizedBox(width: 24),
              Expanded(
               child:  LabelCustomWidget(
                  isMobileView: false,
                    label: 'EMAIL ADDRESS',
                  widget:AppTextFieldFormWidget(

                    hint: 'a.sterling@workflowpro.com',
                    backgroundColor: Colors.transparent,
                  )
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AppDropdownCustom<String>(
            label: 'LANGUAGE PREFERENCE',
            items: const ['English (United States)', 'Spanish (Español)', 'French (Français)'],
            itemLabel: (v) => v,
            selectedItem: 'English (United States)',
            onChanged: (val) {},
          ),
        ],
      ),
    );
  }

  Widget _buildWorkspaceBrandingPanel(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Workspace Branding', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          Container(
            height: 100,
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFF4F46E5).withOpacity(0.3)), // dashed placeholder representation
              borderRadius: BorderRadius.circular(8),
              color: const Color(0xFFEFF6FF).withOpacity(0.2),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEEF2FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.image_outlined, color: Color(0xFF4F46E5)),
                ),
                const SizedBox(width: 16),
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Upload Workspace Logo', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    Text('PNG, JPG up to 5MB. Recommended 512×512px.', style: TextStyle(color: Colors.grey, fontSize: 11)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
