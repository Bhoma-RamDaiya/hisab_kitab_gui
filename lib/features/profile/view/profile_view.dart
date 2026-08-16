import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';
import 'package:hisab_kitab/core/common_component/app_scaffold_new.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/router/routes.dart';
import 'package:hisab_kitab/features/profile/bloc/profile_bloc.dart';
import 'package:hisab_kitab/features/profile/bloc/profile_event.dart';
import 'package:hisab_kitab/features/profile/bloc/profile_state.dart';
import 'package:hisab_kitab/features/profile/data/profile_response.dart';
import 'package:hisab_kitab/features/profile/view/organisation_view.dart';
import 'package:hisab_kitab/theme/theme.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  void initState() {

    context.read<ProfileBloc>().add(GetUserEvent());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = context.appColors;

    return AppScaffold(
      body: SingleChildScrollView(
        padding: AppPadding.page(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- Custom Top Search Bar ---
            _buildSearchTopBar(context),
            const SizedBox(height: 20),

            // --- Cover Card Banner Section ---
            BlocBuilder<ProfileBloc, ProfileState>(
              builder: (context, state) {
                return _buildProfileBannerCard(context, state.profileModel);
              },
            ),
            const SizedBox(height: 24),

            // --- Form Panels Columns ---
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Panel: Account Details
                Expanded(
                  child: BlocBuilder<ProfileBloc, ProfileState>(
                    builder: (context, state) {
                      return _buildAccountDetailsCard(
                        context,
                        state.profileModel,
                      );
                    },
                  ),
                ),
                AppSpacing.md.width,
                // Right Panel: Professional Details
                Expanded(child: _buildProfessionalDetailsCard(context)),
              ],
            ),

          // AppSpacing.lg.height,
          // OrganisationView(),
          AppSpacing.lg.height,

            // --- Footer ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  '© 2024 WorkFlow Pro. All professional rights reserved.',
                  style: TextStyle(color: Colors.grey, fontSize: 11),
                ),
                Row(
                  children: [
                    Text(
                      'Privacy Policy',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    SizedBox(width: 16),
                    Text(
                      'Security Standards',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchTopBar(BuildContext context) {
    return const Row(
      children: [
        Icon(Icons.search, color: Colors.grey),
        SizedBox(width: 8),
        Expanded(
          child: AppTextFieldFormWidget(
            suffixIcon: Icon(Icons.search),
            hint: 'Search profiles or data...',
          ),
        ),
        Icon(Icons.notifications_none, color: Colors.grey),
        SizedBox(width: 12),
        Icon(Icons.help_outline, color: Colors.grey),
        SizedBox(width: 12),
        CircleAvatar(
          radius: 14,
          backgroundImage: NetworkImage(
            'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=200',
          ),
        ),
      ],
    );
  }

  Widget _buildProfileBannerCard(
    BuildContext context,
    ProfileModel? profileModel,
  ) {
    final theme = context.theme;
    final colors = context.appColors;
    return AppCard(
      padding: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Banner Area
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 180,
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  gradient: LinearGradient(
                    colors: [Color(0xFFE0E7FF), Color(0xFFEEF2FF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
              Positioned(
                right: 16,
                top: 16,
                child: AppAnimatedButton(
                  onTap: () {},
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  icon: Icons.camera_alt_outlined,
                  text: 'Update Cover',
                ),
              ),
              // Overlapping Avatar
              Positioned(
                left: 32,
                bottom: -40,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 8,
                      ),
                    ],
                    image: const DecorationImage(
                      image: NetworkImage(
                        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&q=80&w=200',
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 52),
          // Info row below banner
          Padding(
            padding: const EdgeInsets.only(left: 32, right: 32, bottom: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profileModel?.name ?? '',
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Senior Industrial Lead & Operations Manager',
                      style: theme.textTheme.bodyLarge,
                    ),
                  ],
                ),
                BlocBuilder<ProfileBloc, ProfileState>(
                  builder: (context, state) {
                    return Row(
                      children: [
                        AppAnimatedButton(
                          onTap: () {
                            context.push(AppRoutes.organization);
                          },
                          icon: Icons.edit_outlined,
                          text:
                              ((state.profileModel?.hasOrganization ?? false) ==
                                  false)
                              ? 'Add Organization'
                              : 'View Organization',
                        ),
                        AppSpacing.sm.width,
                        AppAnimatedButton(
                          onTap: () {},
                          icon: Icons.edit_outlined,
                          text: 'Edit Profile',
                        ),
                        AppSpacing.sm.width,
                        AppAnimatedButton(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Changes saved successfully!'),
                              ),
                            );
                          },
                          icon: Icons.check_rounded,
                          text: 'Save Changes',
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountDetailsCard(BuildContext context, ProfileModel? profile) {
    final theme = context.theme;
    final colors = context.appColors;
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),

      // for refrence in future any where needed
      // decoration: BoxDecoration(
      // color:theme.cardColor,
      // borderRadius: BorderRadius.circular(12),
      // border: Border.all(color: colors.borderThin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.manage_accounts_rounded,
                color: colors.iconMuted,
                size: 20,
              ),
              SizedBox(width: 8),
              Text('Account Details', style: theme.textTheme.headlineMedium),
            ],
          ),
          const SizedBox(height: 20),
          LabelCustomWidget(
            isMobileView: false,
            label: 'Username',
            widget: Text(profile?.username ?? '-'),
          ),

          const SizedBox(height: 16),
          LabelCustomWidget(
            isMobileView: false,
            label: 'Email Address',
            widget: Text(profile?.email ?? '_'),
          ),

          const SizedBox(height: 16),
          LabelCustomWidget(
            isMobileView: false,
            label: 'Phone Number',
            widget: Text(profile?.phoneNumber ?? '-'),
          ),
          const SizedBox(height: 16),
          LabelCustomWidget(
            isMobileView: false,
            label: 'Mailing Address',
            widget: Text(profile?.username ?? '-'),
            // const AppTextFieldFormWidget(
            //   hint: 'Mailing Address',
            //   prefixIcon: Icon(Icons.location_on_outlined, size: 18),
            //   maxLines: 3,
            //   backgroundColor: Colors.transparent,
            // ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfessionalDetailsCard(BuildContext context) {
    final theme = context.theme;
    final colors = context.appColors;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.cardColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.business_center_rounded,
                color: AppColors.chartBlue,
                size: 20,
              ),
              SizedBox(width: 8),
              Text(
                'Professional Details',
                style: theme.textTheme.headlineMedium,
              ),
            ],
          ),
          const SizedBox(height: 20),
          AppDropdownCustom<String>(
            label: 'Current Role',
            items: const [
              'Senior Industrial Lead',
              'Operations Manager',
              'Fleet Lead',
            ],
            itemLabel: (v) => v,
            selectedItem: 'Senior Industrial Lead',
            onChanged: (val) {},
          ),
          const SizedBox(height: 16),
          const LabelCustomWidget(
            isMobileView: false,
            label: 'Organization',
            widget: AppTextFieldFormWidget(
              hint: 'WorkFlow Professional Services Group',
              prefixIcon: Icon(Icons.domain_rounded, size: 18),
              backgroundColor: Colors.transparent,
            ),
          ),

          const SizedBox(height: 16),
          const LabelCustomWidget(
            isMobileView: false,
            label: 'Joining Date',
            widget: AppTextFieldFormWidget(
              hint: 'Select Date',
              prefixIcon: Icon(Icons.calendar_today_rounded, size: 18),
              backgroundColor: Colors.transparent,
            ),
          ),

          const SizedBox(height: 24),
          // Verified box
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.scaffoldBackgroundColor,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: const Color(0xFF3B82F6).withOpacity(0.2),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.verified_user_rounded,
                  color: Color(0xFF3B82F6),
                  size: 28,
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Verified Professional Account',
                      style: theme.textTheme.titleSmall,
                    ),
                    Text(
                      'Authenticated on Jan 14, 2024',
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: colors.textPrimary,
                      ),
                    ),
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
