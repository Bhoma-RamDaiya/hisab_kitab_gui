import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/layout/bloc/layout_bloc.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';
import 'package:hisab_kitab/core/router/routes.dart';
import 'package:hisab_kitab/features/dashboard/bloc/dashboard_bloc.dart';
import 'package:hisab_kitab/features/dashboard/bloc/dashboard_event.dart';
import 'package:hisab_kitab/features/dashboard/bloc/dashboard_state.dart';
import 'package:go_router/go_router.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return BlocProvider(
      create: (_) => DashboardBloc(),
      child: BlocBuilder<DashboardBloc, DashboardState>(
        builder: (context, state) {
          return SingleChildScrollView(
            padding: AppPadding.page(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // --- Custom Top Search and Profile Bar ---
                _buildTopBar(context, isDark),

                const SizedBox(height: AppSpacing.lg),

                // --- Dashboard Overview Header Row ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Dashboard Overview',
                          style: AppTextStyles.pageTitle.copyWith(
                            color: isDark ? Colors.white : AppColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        const Text(
                          'Monitoring industrial operations for Oct 24, 2023',
                          style: AppTextStyles.bodySmall,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        AppAnimatedButton(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Pasted from divriots successfully.')),
                            );
                          },
                          backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
                          foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
                          side: BorderSide(color: isDark ? Colors.white24 : AppColors.border),
                          icon: const Icon(Icons.paste_rounded, size: 16),
                          child: const Text('Paste from divriots'),
                        ),
                        const SizedBox(width: 8),
                        AppAnimatedButton(
                          onTap: () => context.go(AppRoutes.workers),
                          backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
                          foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
                          side: BorderSide(color: isDark ? Colors.white24 : AppColors.border),
                          icon: const Icon(Icons.person_add_rounded, size: 16),
                          child: const Text('Add Worker'),
                        ),
                        const SizedBox(width: 8),
                        AppAnimatedButton(
                          onTap: () => context.go(AppRoutes.billingCreate),
                          backgroundColor: const Color(0xFF4F46E5),
                          foregroundColor: Colors.white,
                          icon: const Icon(Icons.add_box_rounded, size: 16),
                          child: const Text('Add Invoice'),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.lg),

                // --- 6 Stats/KPI Cards Grid ---
                _buildKpis(context),

                const SizedBox(height: AppSpacing.xl),

                // --- Graph and Payment Activity Row ---
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left: Weekly Progress Graph
                    Expanded(
                      flex: 2,
                      child: _buildWeeklyProgress(context, state.activeTab, isDark),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    // Right: Payment Activity Timeline
                    Expanded(
                      flex: 1,
                      child: _buildPaymentActivity(context, isDark),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.xl),

                // --- Section: Recent Orders ---
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Recent Orders',
                      style: AppTextStyles.sectionTitle.copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    TextButton(
                      onPressed: () => context.go(AppRoutes.orders),
                      child: const Text(
                        'View All',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF4F46E5),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: AppSpacing.sm),

                // --- Orders Table ---
                _buildOrdersTable(context),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1F2D3D) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 8),
          const Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search orders, workers, or payments...',
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => context.go(AppRoutes.notifications),
          ),
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
          Container(height: 32, width: 1, color: Colors.grey.withOpacity(0.3)),
          const SizedBox(width: 12),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Alex Thompson',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              ),
              Text(
                'FLEET MANAGER',
                style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(width: 8),
          const CircleAvatar(
            radius: 16,
            backgroundImage: NetworkImage('https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&q=80&w=200'),
          ),
        ],
      ),
    );
  }

  Widget _buildKpis(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final kpis = [
      _KpiModel(
        title: 'Total Today Orders',
        value: '1,284',
        badgeText: '+12%',
        badgeColor: const Color(0xFFDCFCE7),
        badgeTextColor: const Color(0xFF15803D),
        icon: Icons.shopping_cart_outlined,
        iconColor: const Color(0xFF6366F1),
        iconBgColor: const Color(0xFFEEF2FF),
      ),
      _KpiModel(
        title: 'Total Pending Orders',
        value: '43',
        badgeText: '+5%',
        badgeColor: const Color(0xFFFEE2E2),
        badgeTextColor: const Color(0xFFB91C1C),
        icon: Icons.assignment_late_outlined,
        iconColor: const Color(0xFFF59E0B),
        iconBgColor: const Color(0xFFFFFBEB),
      ),
      _KpiModel(
        title: 'Special Customer Orders',
        value: '12',
        badgeText: 'New',
        badgeColor: const Color(0xFFE0F2FE),
        badgeTextColor: const Color(0xFF0369A1),
        icon: Icons.star_outline_rounded,
        iconColor: const Color(0xFF06B6D4),
        iconBgColor: const Color(0xFFECFEFF),
      ),
      _KpiModel(
        title: 'In Progress Orders',
        value: '318',
        icon: Icons.autorenew_rounded,
        iconColor: const Color(0xFF3B82F6),
        iconBgColor: const Color(0xFFEFF6FF),
      ),
      _KpiModel(
        title: 'Today\'s Pending Payment',
        value: '\$12,450.00',
        icon: Icons.account_balance_wallet_outlined,
        iconColor: const Color(0xFFEC4899),
        iconBgColor: const Color(0xFFFDF2F8),
      ),
      _KpiModel(
        title: 'Today\'s Completed Payment',
        value: '\$45,210.80',
        icon: Icons.check_circle_outline_rounded,
        iconColor: const Color(0xFF10B981),
        iconBgColor: const Color(0xFFECFDF5),
      ),
    ];

    final screenWidth = MediaQuery.of(context).size.width;
    final gridCount = screenWidth < 600 ? 1 : (screenWidth < 1200 ? 3 : 6);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: kpis.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: gridCount,
        crossAxisSpacing: AppSpacing.md,
        mainAxisSpacing: AppSpacing.md,
        mainAxisExtent: 110,
      ),
      itemBuilder: (context, index) {
        final kpi = kpis[index];
        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF253649) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: isDark ? kpi.iconColor.withOpacity(0.15) : kpi.iconBgColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(kpi.icon, color: kpi.iconColor, size: 20),
                  ),
                  if (kpi.badgeText != null)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: kpi.badgeColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        kpi.badgeText!,
                        style: TextStyle(
                          color: kpi.badgeTextColor,
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                kpi.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 2),
              Text(
                kpi.value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : AppColors.textPrimary,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildWeeklyProgress(BuildContext context, String activeTab, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      height: 380,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Weekly Progress',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              Container(
                decoration: BoxDecoration(
                  color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(2),
                child: Row(
                  children: [
                    _buildGraphTabButton(context, 'Revenue', activeTab, isDark),
                    _buildGraphTabButton(context, 'Orders', activeTab, isDark),
                  ],
                ),
              ),
            ],
          ),
          const Spacer(),
          // Custom Drawn Graph
          SizedBox(
            height: 240,
            child: CustomPaint(
              size: Size.infinite,
              painter: _WeeklyProgressPainter(isDark: isDark),
            ),
          ),
          const SizedBox(height: 12),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('MON', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w600)),
              Text('TUE', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w600)),
              Text('WED', style: TextStyle(color: Color(0xFF4F46E5), fontSize: 10, fontWeight: FontWeight.bold)),
              Text('THU', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w600)),
              Text('FRI', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w600)),
              Text('SAT', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w600)),
              Text('SUN', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGraphTabButton(BuildContext context, String tab, String activeTab, bool isDark) {
    final active = activeTab == tab;
    return GestureDetector(
      onTap: () {
        context.read<DashboardBloc>().add(ChangeGraphTab(tab));
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: active ? (isDark ? const Color(0xFF1F2D3D) : Colors.white) : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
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
          tab,
          style: TextStyle(
            color: active ? AppColors.textPrimary : Colors.grey,
            fontWeight: active ? FontWeight.bold : FontWeight.w500,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentActivity(BuildContext context, bool isDark) {
    final activities = [
      _ActivityModel(
        title: 'Payment Received',
        sub: 'From BlueTech Industries Ltd.',
        value: '\$2,400.00',
        time: '10 mins ago',
        icon: Icons.check_rounded,
        iconColor: const Color(0xFF10B981),
        iconBg: const Color(0xFFDCFCE7),
      ),
      _ActivityModel(
        title: 'Invoice Sent',
        sub: 'To Apex Construction Group',
        value: '\$5,680.00',
        time: '2 hours ago',
        icon: Icons.hourglass_empty_rounded,
        iconColor: const Color(0xFFD97706),
        iconBg: const Color(0xFFFEF3C7),
      ),
      _ActivityModel(
        title: 'Payment Failed',
        sub: 'Auth error: Card #4421',
        value: '\$890.00',
        time: '4 hours ago',
        icon: Icons.priority_high_rounded,
        iconColor: const Color(0xFFEF4444),
        iconBg: const Color(0xFFFEE2E2),
      ),
      _ActivityModel(
        title: 'Account Verified',
        sub: 'New worker: Sarah Jenkins',
        time: 'Yesterday, 4:30 PM',
        icon: Icons.shield_rounded,
        iconColor: const Color(0xFF3B82F6),
        iconBg: const Color(0xFFEFF6FF),
      ),
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      height: 380,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Payment Activity',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: activities.length,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final act = activities[index];
                return IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: isDark ? act.iconColor.withOpacity(0.15) : act.iconBg,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(act.icon, color: act.iconColor, size: 14),
                          ),
                          if (index < activities.length - 1)
                            Expanded(
                              child: Container(
                                width: 2,
                                color: Colors.grey.withOpacity(0.2),
                                margin: const EdgeInsets.symmetric(vertical: 4),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  act.title,
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                ),
                                if (act.value != null)
                                  Text(
                                    act.value!,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      color: act.iconColor == const Color(0xFFEF4444) ? Colors.red : const Color(0xFF4F46E5),
                                    ),
                                  ),
                              ],
                            ),
                            Text(
                              act.sub,
                              style: const TextStyle(color: Colors.grey, fontSize: 11),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              act.time,
                              style: TextStyle(color: Colors.grey.withOpacity(0.8), fontSize: 9, fontWeight: FontWeight.w500),
                            ),
                            const SizedBox(height: 12),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          AppAnimatedButton(
            onTap: () => context.go(AppRoutes.payments),
            isFullWidth: true,
            backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
            foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
            side: BorderSide(color: isDark ? Colors.white24 : AppColors.border),
            child: const Text('View Transaction History'),
          ),
        ],
      ),
    );
  }

  Widget _buildOrdersTable(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final orders = [
      _OrderModel(
        id: '#ORD-8821',
        client: 'BlueTech Industries',
        initials: 'BT',
        avatarBg: const Color(0xFFEFF6FF),
        avatarFg: const Color(0xFF1D4ED8),
        status: 'Completed',
        statusColor: const Color(0xFF22C55E),
        statusBg: const Color(0xFFDCFCE7),
        amount: '\$2,400.00',
      ),
      _OrderModel(
        id: '#ORD-8820',
        client: 'Nova Manufacturing',
        initials: 'NM',
        avatarBg: const Color(0xFFFEF3C7),
        avatarFg: const Color(0xFFD97706),
        status: 'In Progress',
        statusColor: const Color(0xFFEAB308),
        statusBg: const Color(0xFFFEF9C3),
      ),
      _OrderModel(
        id: '#ORD-8819',
        client: 'Global Haulage',
        initials: 'GH',
        avatarBg: const Color(0xFFF3F4F6),
        avatarFg: const Color(0xFF374151),
        status: 'Pending',
        statusColor: const Color(0xFFEF4444),
        statusBg: const Color(0xFFFEE2E2),
        amount: '\$1,150.00',
      ),
      _OrderModel(
        id: '#ORD-8818',
        client: 'Steel Mill Co.',
        initials: 'SM',
        avatarBg: const Color(0xFFFDF2F8),
        avatarFg: const Color(0xFFBE185D),
        status: 'Completed',
        statusColor: const Color(0xFF22C55E),
        statusBg: const Color(0xFFDCFCE7),
        amount: '\$14,200.00',
      ),
    ];

    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: Table(
        columnWidths: const {
          0: FlexColumnWidth(1),
          1: FlexColumnWidth(2),
          2: FlexColumnWidth(1.2),
          3: FlexColumnWidth(1.2),
        },
        children: [
          // Header
          TableRow(
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1F2D3D) : const Color(0xFFF8FAFC),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            children: const [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Text('Order ID', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey)),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Text('Customer', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey)),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Text('Status', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey)),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Text('Amount', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey), textAlign: TextAlign.right),
              ),
            ],
          ),
          // Rows
          ...orders.map((o) {
            return TableRow(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: isDark ? Colors.white12 : AppColors.border,
                  ),
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Text(o.id, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 12,
                        backgroundColor: o.avatarBg,
                        child: Text(o.initials, style: TextStyle(color: o.avatarFg, fontSize: 9, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          o.client,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: UnconstrainedBox(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: o.statusBg,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        o.status,
                        style: TextStyle(color: o.statusColor, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  child: Text(
                    o.amount,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                    textAlign: TextAlign.right,
                  ),
                ),
              ],
            );
          }).toList(),
        ],
      ),
    );
  }
}

class _WeeklyProgressPainter extends CustomPainter {
  final bool isDark;
  _WeeklyProgressPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final paintGrid = Paint()
      ..color = isDark ? Colors.white10 : Colors.black.withOpacity(0.04)
      ..strokeWidth = 1;

    // Draw horizontal grids
    for (int i = 0; i < 5; i++) {
      final y = size.height * (i / 4);
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paintGrid);
    }

    final points = [
      Offset(size.width * 0.05, size.height * 0.75),
      Offset(size.width * 0.2, size.height * 0.65),
      Offset(size.width * 0.35, size.height * 0.4),
      Offset(size.width * 0.5, size.height * 0.55),
      Offset(size.width * 0.65, size.height * 0.45),
      Offset(size.width * 0.8, size.height * 0.3),
      Offset(size.width * 0.95, size.height * 0.2),
    ];

    // Area Path with Gradient
    final pathArea = Path();
    pathArea.moveTo(points.first.dx, size.height);
    for (var pt in points) {
      pathArea.lineTo(pt.dx, pt.dy);
    }
    pathArea.lineTo(points.last.dx, size.height);
    pathArea.close();

    final paintArea = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xFF4F46E5).withValues(alpha: 0.3),
          const Color(0xFF4F46E5).withValues(alpha: 0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    canvas.drawPath(pathArea, paintArea);

    // Line Path
    final pathLine = Path();
    pathLine.moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      pathLine.lineTo(points[i].dx, points[i].dy);
    }

    final paintLine = Paint()
      ..color = const Color(0xFF4F46E5)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(pathLine, paintLine);

    // Draw active point on WED
    final activePt = points[2]; // WED is 3rd day
    final paintOuterDot = Paint()..color = Colors.white;
    final paintInnerDot = Paint()..color = const Color(0xFF4F46E5);

    canvas.drawCircle(activePt, 6, paintOuterDot);
    canvas.drawCircle(activePt, 4, paintInnerDot);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _KpiModel {
  final String title;
  final String value;
  final String? badgeText;
  final Color? badgeColor;
  final Color? badgeTextColor;
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;

  const _KpiModel({
    required this.title,
    required this.value,
    this.badgeText,
    this.badgeColor,
    this.badgeTextColor,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
  });
}

class _ActivityModel {
  final String title;
  final String sub;
  final String? value;
  final String time;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;

  const _ActivityModel({
    required this.title,
    required this.sub,
    this.value,
    required this.time,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
  });
}

class _OrderModel {
  final String id;
  final String client;
  final String initials;
  final Color avatarBg;
  final Color avatarFg;
  final String status;
  final Color statusColor;
  final Color statusBg;
  final String amount;

  const _OrderModel({
    required this.id,
    required this.client,
    required this.initials,
    required this.avatarBg,
    required this.avatarFg,
    required this.status,
    required this.statusColor,
    required this.statusBg,
    this.amount = '\$0.00',
  });
}