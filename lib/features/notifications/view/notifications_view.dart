import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/core/router/routes.dart';
import 'package:hisab_kitab/features/membership_request/bloc/membership_request_bloc.dart';
import 'package:hisab_kitab/features/membership_request/bloc/membership_request_event.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';

class NotificationsView extends StatefulWidget {
  const NotificationsView({super.key});

  @override
  State<NotificationsView> createState() => _NotificationsViewState();
}

class _NotificationsViewState extends State<NotificationsView> {
  String _activeTab = 'All';

  @override
  Widget build(BuildContext context) {
    // final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: AppPadding.page(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                 Text(
                  'Notifications',
                  style: context.textTheme.headlineLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),

            // --- Title Row ---
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [

                // Container(
                //   padding: const EdgeInsets.all(2),
                //   decoration: BoxDecoration(
                //     color: isDark ? Colors.white.withOpacity(0.03) : const Color(0xFFF3F4F6),
                //     borderRadius: BorderRadius.circular(20),
                //     border: Border.all(color: Colors.grey.withOpacity(0.2)),
                //   ),
      AppCard(
        padding: const EdgeInsets.all(AppSpacing.md),
                  child: Row(
                    children: [
                      _buildPillTab('All'),
                      _buildPillTab('Orders'),
                      _buildPillTab('Payments'),
                      _buildPillTab('Workers'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Container(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: InkWell(
                onTap: () {
                  context.read<MembershipRequestBloc>().add(GetMembershipRequestEvent(0));
                  context.push(AppRoutes.membershipRequests);
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Invitation Request'),
                    Icon(Icons.keyboard_arrow_right),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // --- Notifications Main Card ---
            // Container(
            //   padding: const EdgeInsets.all(20),
            //   decoration: BoxDecoration(
            //     color: isDark ? const Color(0xFF253649) : Colors.white,
            //     borderRadius: BorderRadius.circular(12),
            //     border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
            //   ),
      AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // --- TODAY ---
                  const Text('TODAY', style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                  const SizedBox(height: 12),
                  _buildNotificationItem(context,
                    icon: Icons.shopping_cart_outlined,
                    iconBg: const Color(0xFFEEF2FF),
                    iconFg: const Color(0xFF4F46E5),
                    title: 'New Order Received',
                    time: '2 mins ago',
                    body: 'Order #ORD-8829 for industrial piping has been placed by North Star Construct.',
                    unread: true,
                    actions: [
                      _buildTextAction('View Details', () {}),
                      _buildTextAction('Approve', () {}, isPrimary: true),
                    ],
                    // isDark: isDark,
                  ),
                  _buildNotificationItem(context,
                    icon: Icons.check_circle_outline_rounded,
                    iconBg: const Color(0xFFECFDF5),
                    iconFg: const Color(0xFF10B981),
                    title: 'Payment Confirmed',
                    time: '45 mins ago',
                    body: 'A payment of \$12,450.00 from TechGrid Solutions has been successfully processed.',
                    unread: true,
                    actions: [
                      _buildTextAction('View Receipt', () {}),
                    ],
                    // isDark: isDark,
                  ),
                  _buildNotificationItem(context,
                    icon: Icons.person_outline_rounded,
                    iconBg: const Color(0xFFF3F4F6),
                    iconFg: Colors.grey,
                    title: 'Worker Check-in',
                    time: '1 hour ago',
                    body: 'Marcus Chen has clocked in for the Night Shift at Sector 7-G.',
                    unread: false,
                    actions: [
                      _buildTextAction('View Profile', () {}),
                      _buildTextAction('Message', () {}),
                    ],
                    // isDark: isDark,
                  ),

                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 16),

                  // --- YESTERDAY ---
                  const Text('YESTERDAY', style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                  const SizedBox(height: 12),
                  _buildNotificationItem(context,
                    icon: Icons.warning_amber_rounded,
                    iconBg: const Color(0xFFFEE2E2),
                    iconFg: const Color(0xFFEF4444),
                    title: 'Overdue: Compliance Update',
                    time: 'Yesterday',
                    body: 'Safety certification for Team Bravo expired 24 hours ago. Action required.',
                    unread: false,
                    actions: [
                      _buildTextAction('Renew Now', () {}, isPrimary: true),
                      _buildTextAction('Remind Later', () {}),
                    ],
                    // isDark: isDark,
                  ),
                  _buildNotificationItem(context,
                    icon: Icons.analytics_outlined,
                    iconBg: const Color(0xFFEFF6FF),
                    iconFg: const Color(0xFF3B82F6),
                    title: 'Weekly Performance Report',
                    time: 'Yesterday',
                    body: 'Your weekly summary for industrial efficiency is ready for review. Productivity is up by 12%.',
                    unread: false,
                    actions: [
                      _buildTextAction('Download PDF', () {}),
                    ],
                    // isDark: isDark,
                  ),

                  const SizedBox(height: 24),
                  // Load more
                  Align(
                    alignment: Alignment.center,
                    child: TextButton(
                      onPressed: () {},
                      child: const Text('Load More Notifications', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4F46E5))),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // --- Preference Card at bottom ---
      AppCard(
        padding: const EdgeInsets.all(AppSpacing.md),
            // Container(
            //   padding: const EdgeInsets.all(20),
            //   decoration: BoxDecoration(
            //     color: isDark ? const Color(0xFF253649) : const Color(0xFFEFF6FF),
            //     borderRadius: BorderRadius.circular(12),
            //     border: Border.all(color: const Color(0xFF4F46E5).withOpacity(0.2)),
            //   ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.settings_suggest_outlined, color: Color(0xFF4F46E5), size: 24),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Notification Preferences',
                            style:context.textTheme.bodyMedium
                          ),
                          const Text('Customize how and when you receive alerts.', style: TextStyle(color: Colors.grey, fontSize: 11)),
                        ],
                      ),
                    ],
                  ),
                  AppAnimatedButton(
                    onTap: () {},
                    text:'Manage Settings',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPillTab(String title) {
    final active = _activeTab == title;
    return GestureDetector(
      onTap: () => setState(() => _activeTab = title),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          boxShadow: active
              ? [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  )
                ]
              : null,
        ),
        child: Text(
          title,
          style: TextStyle(
            color: active ? const Color(0xFF4F46E5) : Colors.grey,
            fontWeight: active ? FontWeight.bold : FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildNotificationItem(
    BuildContext context, {
    required IconData icon,
    required Color iconBg,
    required Color iconFg,
    required String title,
    required String time,
    required String body,
    required bool unread,
    required List<Widget> actions,
    // required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Container(
          //   width: 38,
          //   height: 38,
          //   decoration: BoxDecoration(color: isDark ? iconFg.withOpacity(0.15) : iconBg, shape: BoxShape.circle),
          //   child: Icon(icon, color: iconFg, size: 18),
          // ),
          Icon(icon, color: iconFg, size: 18),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                    Row(
                      children: [
                        Text(time, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                        if (unread) ...[
                          const SizedBox(width: 8),
                          const CircleAvatar(radius: 3, backgroundColor: Color(0xFF4F46E5)),
                        ],
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(body, style: const TextStyle(color: Colors.grey, fontSize: 12, height: 1.4)),
                if (actions.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: actions,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextAction(String label, VoidCallback onTap, {bool isPrimary = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
          child: Text(
            label,
            style: TextStyle(
              color: isPrimary ? const Color(0xFF4F46E5) : Colors.grey,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}
