import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: AppPadding.page(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- Custom Top Search Bar ---
            _buildSearchTopBar(context, isDark),
            const SizedBox(height: 24),

            // --- Cover Card Banner Section ---
            _buildProfileBannerCard(context, isDark),
            const SizedBox(height: 24),

            // --- Form Panels Columns ---
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Panel: Account Details
                Expanded(
                  child: _buildAccountDetailsCard(context, isDark),
                ),
                const SizedBox(width: 24),
                // Right Panel: Professional Details
                Expanded(
                  child: _buildProfessionalDetailsCard(context, isDark),
                ),
              ],
            ),

            const SizedBox(height: 36),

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
                    Text('Privacy Policy', style: TextStyle(color: Colors.grey, fontSize: 11, decoration: TextDecoration.underline)),
                    SizedBox(width: 16),
                    Text('Security Standards', style: TextStyle(color: Colors.grey, fontSize: 11, decoration: TextDecoration.underline)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchTopBar(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F2D3D) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: const Row(
        children: [
          Icon(Icons.search, color: Colors.grey),
          SizedBox(width: 8),
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search profiles or data...',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          Icon(Icons.notifications_none, color: Colors.grey),
          SizedBox(width: 12),
          Icon(Icons.help_outline, color: Colors.grey),
          SizedBox(width: 12),
          CircleAvatar(
            radius: 14,
            backgroundImage: NetworkImage('https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=200'),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileBannerCard(BuildContext context, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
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
                  borderRadius: BorderRadius.only(topLeft: Radius.circular(12), topRight: Radius.circular(12)),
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
                  backgroundColor: Colors.white.withOpacity(0.9),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  icon: const Icon(Icons.camera_alt_outlined, size: 14),
                  child: const Text('Update Cover', style: TextStyle(fontSize: 12)),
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
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8)],
                    image: const DecorationImage(
                      image: NetworkImage('https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&q=80&w=200'),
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
                      'Alexander Harrison',
                      style: AppTextStyles.pageTitle.copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                        fontSize: 22,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Senior Industrial Lead & Operations Manager',
                      style: TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                Row(
                  children: [
                    AppAnimatedButton(
                      onTap: () {},
                      backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
                      foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
                      side: BorderSide(color: isDark ? Colors.white24 : AppColors.border),
                      icon: const Icon(Icons.edit_outlined, size: 16),
                      child: const Text('Edit Profile'),
                    ),
                    const SizedBox(width: 8),
                    AppAnimatedButton(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Changes saved successfully!')),
                        );
                      },
                      backgroundColor: const Color(0xFF4F46E5),
                      foregroundColor: Colors.white,
                      icon: const Icon(Icons.check_rounded, size: 16),
                      child: const Text('Save Changes'),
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

  Widget _buildAccountDetailsCard(BuildContext context, bool isDark) {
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
          Row(
            children: const [
              Icon(Icons.manage_accounts_rounded, color: Color(0xFF4F46E5), size: 20),
              SizedBox(width: 8),
              Text('Account Details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 20),
          const AppTextFieldFormWidget(
            label: 'Username',
            hint: 'alex_harrison_pro',
            backgroundColor: Colors.transparent,
          ),
          const SizedBox(height: 16),
          const AppTextFieldFormWidget(
            label: 'Email Address',
            hint: 'alexander.h@workflowpro.com',
            prefixIcon: Icon(Icons.email_outlined, size: 18),
            backgroundColor: Colors.transparent,
          ),
          const SizedBox(height: 16),
          const AppTextFieldFormWidget(
            label: 'Phone Number',
            hint: '+1 (555) 012-4567',
            prefixIcon: Icon(Icons.phone_outlined, size: 18),
            backgroundColor: Colors.transparent,
          ),
          const SizedBox(height: 16),
          const AppTextFieldFormWidget(
            label: 'Mailing Address',
            hint: '742 Industrial Avenue, Suite 400\nMetropolis, NY 10001',
            prefixIcon: Icon(Icons.location_on_outlined, size: 18),
            maxLines: 3,
            backgroundColor: Colors.transparent,
          ),
        ],
      ),
    );
  }

  Widget _buildProfessionalDetailsCard(BuildContext context, bool isDark) {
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
          Row(
            children: const [
              Icon(Icons.business_center_rounded, color: Color(0xFF4F46E5), size: 20),
              SizedBox(width: 8),
              Text('Professional Details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 20),
          AppDropdownCustom<String>(
            label: 'Current Role',
            items: const ['Senior Industrial Lead', 'Operations Manager', 'Fleet Lead'],
            itemLabel: (v) => v,
            selectedItem: 'Senior Industrial Lead',
            onChanged: (val) {},
          ),
          const SizedBox(height: 16),
          const AppTextFieldFormWidget(
            label: 'Organization',
            hint: 'WorkFlow Professional Services Group',
            prefixIcon: Icon(Icons.domain_rounded, size: 18),
            backgroundColor: Colors.transparent,
          ),
          const SizedBox(height: 16),
          const AppTextFieldFormWidget(
            label: 'Joining Date',
            hint: 'March 12, 2018',
            prefixIcon: Icon(Icons.calendar_today_rounded, size: 18),
            backgroundColor: Colors.transparent,
          ),
          const SizedBox(height: 24),
          // Verified box
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.02) : const Color(0xFFEFF6FF),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFF3B82F6).withOpacity(0.2)),
            ),
            child: Row(
              children: [
                const Icon(Icons.verified_user_rounded, color: Color(0xFF3B82F6), size: 28),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Verified Professional Account',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    const Text('Authenticated on Jan 14, 2024', style: TextStyle(color: Colors.grey, fontSize: 11)),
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
