import 'dart:math';
import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';

class PaymentsView extends StatefulWidget {
  const PaymentsView({super.key});

  @override
  State<PaymentsView> createState() => _PaymentsViewState();
}

class _PaymentsViewState extends State<PaymentsView> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final priorities = [
      _DuePaymentModel(
        name: 'Global Logistics Inc.',
        amount: '\$14,250.00',
        badge: 'Overdue 12d',
        badgeBg: const Color(0xFFFEE2E2),
        badgeText: const Color(0xFFEF4444),
        icon: Icons.person_outline_rounded,
        iconColor: const Color(0xFFEF4444),
        leftBorder: const Color(0xFFEF4444),
      ),
      _DuePaymentModel(
        name: 'Apex Foundry Co.',
        amount: '\$8,900.50',
        badge: 'Overdue 8d',
        badgeBg: const Color(0xFFFEE2E2),
        badgeText: const Color(0xFFEF4444),
        icon: Icons.precision_manufacturing_outlined,
        iconColor: const Color(0xFFF59E0B),
        leftBorder: const Color(0xFFF59E0B),
      ),
      _DuePaymentModel(
        name: 'BuildSmart Corp',
        amount: '\$22,400.00',
        badge: 'Due in 2d',
        badgeBg: const Color(0xFFFEF3C7),
        badgeText: const Color(0xFFD97706),
        icon: Icons.architecture_rounded,
        iconColor: const Color(0xFFD97706),
        leftBorder: const Color(0xFF4F46E5),
      ),
      _DuePaymentModel(
        name: 'Swift Fleet Serv.',
        amount: '\$5,120.00',
        badge: 'Due Today',
        badgeBg: const Color(0xFFFFE4E6),
        badgeText: const Color(0xFFE11D48),
        icon: Icons.local_shipping_outlined,
        iconColor: const Color(0xFFE11D48),
        leftBorder: const Color(0xFFBE185D),
      ),
    ];

    final history = [
      _HistoryRow(
        date: 'Oct 24, 2023',
        customer: 'Nexus Logistics',
        initials: 'NL',
        avatarBg: const Color(0xFFEFF6FF),
        avatarFg: const Color(0xFF1D4ED8),
        method: 'ACH Transfer',
        amount: '\$12,450.00',
        status: 'COMPLETED',
        statusColor: const Color(0xFF10B981),
        statusBg: const Color(0xFFECFDF5),
      ),
      _HistoryRow(
        date: 'Oct 23, 2023',
        customer: 'Titan Constructions',
        initials: 'TC',
        avatarBg: const Color(0xFFFDF2F8),
        avatarFg: const Color(0xFFBE185D),
        method: 'Wire',
        amount: '\$45,000.00',
        status: 'PROCESSING',
        statusColor: const Color(0xFFF59E0B),
        statusBg: const Color(0xFFFEF3C7),
      ),
      _HistoryRow(
        date: 'Oct 22, 2023',
        customer: 'Omni Energy Ltd.',
        initials: 'OE',
        avatarBg: const Color(0xFFEFF6FF),
        avatarFg: const Color(0xFF1D4ED8),
        method: 'Corporate Card',
        amount: '\$3,120.00',
        status: 'COMPLETED',
        statusColor: const Color(0xFF10B981),
        statusBg: const Color(0xFFECFDF5),
      ),
      _HistoryRow(
        date: 'Oct 21, 2023',
        customer: 'Blue Port Shipping',
        initials: 'BP',
        avatarBg: const Color(0xFFFFFBEB),
        avatarFg: const Color(0xFFD97706),
        method: 'ACH Transfer',
        amount: '\$7,890.00',
        status: 'FAILED',
        statusColor: const Color(0xFFEF4444),
        statusBg: const Color(0xFFFEE2E2),
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: AppPadding.page(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Custom Header Breadcrumbs ---
            Row(
              children: [
                const Text('Billing', style: TextStyle(color: Colors.grey, fontSize: 13)),
                Icon(Icons.chevron_right, size: 14, color: Colors.grey.withOpacity(0.5)),
                const Text(
                  'Payments',
                  style: TextStyle(color: Color(0xFF4F46E5), fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // --- Header Row ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Payment Management',
                      style: AppTextStyles.pageTitle.copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    const Text(
                      'Track revenue, manage outstanding dues, and monitor cash flow.',
                      style: AppTextStyles.bodySmall,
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
                      icon: const Icon(Icons.filter_alt_outlined, size: 16),
                      child: const Text('Customer Filter'),
                    ),
                    const SizedBox(width: 8),
                    AppAnimatedButton(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Opening Add Payment form...')),
                        );
                      },
                      backgroundColor: const Color(0xFF4F46E5),
                      foregroundColor: Colors.white,
                      icon: const Icon(Icons.add, size: 16),
                      child: const Text('Add Payment'),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.lg),

            // --- Graphs Row ---
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left: Monthly Revenue Overview Bar Chart
                Expanded(
                  flex: 2,
                  child: _buildMonthlyRevenueCard(context, isDark),
                ),
                const SizedBox(width: AppSpacing.lg),
                // Right: Payment Methods Donut Chart
                Expanded(
                  flex: 1,
                  child: _buildPaymentMethodsCard(context, isDark),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.xl),

            // --- Section: High Priority Due Payments ---
            Row(
              children: const [
                Icon(Icons.warning_amber_rounded, color: Colors.red, size: 18),
                SizedBox(width: 8),
                Text('High-Priority Due Payments', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              height: 110,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: priorities.length,
                separatorBuilder: (_, __) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final p = priorities[index];
                  return Container(
                    width: 260,
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF253649) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
                    ),
                    child: Stack(
                      children: [
                        Positioned(
                          left: 0,
                          top: 0,
                          bottom: 0,
                          child: Container(
                            width: 5,
                            decoration: BoxDecoration(
                              color: p.leftBorder,
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(12),
                                bottomLeft: Radius.circular(12),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Container(
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: isDark ? Colors.white10 : Colors.black.withOpacity(0.04),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(p.icon, size: 14, color: p.iconColor),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                    decoration: BoxDecoration(
                                      color: p.badgeBg,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      p.badge,
                                      style: TextStyle(color: p.badgeText, fontSize: 9, fontWeight: FontWeight.bold),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                              Text(
                                p.amount,
                                style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: Color(0xFF4F46E5)),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: AppSpacing.xl),

            // --- Payment History Section ---
            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF253649) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Section Header Row with Inline Search
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Payment History', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                        Row(
                          children: [
                            Container(
                              width: 240,
                              height: 38,
                              decoration: BoxDecoration(
                                color: isDark ? Colors.white10 : const Color(0xFFF9FAFB),
                                border: Border.all(color: Colors.grey.withOpacity(0.3)),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              child: const Row(
                                children: [
                                  Icon(Icons.search, size: 16, color: Colors.grey),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: TextField(
                                      decoration: InputDecoration(
                                        hintText: 'Filter by date...',
                                        border: InputBorder.none,
                                        enabledBorder: InputBorder.none,
                                        focusedBorder: InputBorder.none,
                                        contentPadding: EdgeInsets.zero,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.withOpacity(0.3)),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(Icons.download_rounded, size: 16, color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  Table(
                    columnWidths: const {
                      0: FlexColumnWidth(1.2),
                      1: FlexColumnWidth(2),
                      2: FlexColumnWidth(1.5),
                      3: FlexColumnWidth(1.2),
                      4: FlexColumnWidth(1.2),
                      5: FlexColumnWidth(0.6),
                    },
                    children: [
                      // Header Row
                      TableRow(
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1F2D3D) : const Color(0xFFF8FAFC),
                        ),
                        children: const [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('DATE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('CUSTOMER', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('METHOD', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('AMOUNT', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('STATUS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('ACTION', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey), textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      // Data Rows
                      ...history.map((h) {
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
                              child: Text(h.date, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w500)),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: h.avatarBg,
                                    child: Text(h.initials, style: TextStyle(color: h.avatarFg, fontSize: 9, fontWeight: FontWeight.bold)),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      h.customer,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Text(h.method, style: const TextStyle(fontSize: 12, color: Colors.grey, fontWeight: FontWeight.w600)),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Text(h.amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: UnconstrainedBox(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: h.statusBg,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    h.status,
                                    style: TextStyle(color: h.statusColor, fontSize: 10, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: IconButton(
                                  icon: const Icon(Icons.more_vert_rounded, color: Colors.grey),
                                  onPressed: () {},
                                ),
                              ),
                            ),
                          ],
                        );
                      }).toList(),
                    ],
                  ),
                  // Pagination controls
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Showing 4 of 248 transactions',
                          style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                        Row(
                          children: [
                            _buildArrowButton(Icons.chevron_left),
                            _buildPageNumber(1, active: true),
                            _buildPageNumber(2),
                            _buildPageNumber(3),
                            _buildArrowButton(Icons.chevron_right),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthlyRevenueCard(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      height: 380,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Monthly Revenue Overview', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: isDark ? Colors.white10 : const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Row(
                  children: [
                    Text('Last 6 Months', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey)),
                    Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: Colors.grey),
                  ],
                ),
              ),
            ],
          ),
          const Spacer(),
          // Painted bar chart
          SizedBox(
            height: 240,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildBarItem('May', 0.65, isDark),
                _buildBarItem('Jun', 0.58, isDark),
                _buildBarItem('Jul', 0.8, isDark),
                _buildBarItem('Aug', 0.82, isDark),
                _buildBarItem('Sep', 0.6, isDark),
                _buildBarItem('Oct', 0.92, isDark),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarItem(String month, double ratio, bool isDark) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          width: 32,
          height: 180 * ratio,
          decoration: BoxDecoration(
            color: const Color(0xFF4F46E5), // Indigo bar
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(height: 8),
        Text(month, style: const TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildPaymentMethodsCard(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      height: 380,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Payment Methods', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const Spacer(),
          // High-fidelity Donut Painter
          SizedBox(
            height: 180,
            child: CustomPaint(
              painter: _PaymentDonutPainter(),
            ),
          ),
          const Spacer(),
          // Legend list below chart
          Column(
            children: [
              _buildLegendRow('Bank Transfer', '64%', const Color(0xFF4F46E5)),
              _buildLegendRow('Credit Card', '28%', const Color(0xFF475569)),
              _buildLegendRow('Cash/Other', '8%', const Color(0xFFCBD5E1)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLegendRow(String title, String ratio, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(radius: 4, backgroundColor: color),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
          Text(ratio, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildArrowButton(IconData icon) {
    return Container(
      width: 32,
      height: 32,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Center(
        child: Icon(icon, size: 16, color: Colors.grey),
      ),
    );
  }

  Widget _buildPageNumber(int number, {bool active = false}) {
    return Container(
      width: 32,
      height: 32,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF4F46E5) : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
        border: active ? null : Border.all(color: AppColors.border),
      ),
      child: Center(
        child: Text(
          '$number',
          style: TextStyle(
            color: active ? Colors.white : Colors.grey,
            fontWeight: active ? FontWeight.bold : FontWeight.w500,
            fontSize: 13,
          ),
        ),
      ),
    );
  }
}

class _PaymentDonutPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = min(size.width / 2, size.height / 2) - 10;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final paintBank = Paint()
      ..color = const Color(0xFF4F46E5)
      ..strokeWidth = 24
      ..style = PaintingStyle.stroke;

    final paintCard = Paint()
      ..color = const Color(0xFF475569)
      ..strokeWidth = 24
      ..style = PaintingStyle.stroke;

    final paintCash = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..strokeWidth = 24
      ..style = PaintingStyle.stroke;

    // Drawing sections: Bank is 64% (230.4 deg), Card is 28% (100.8 deg), Cash is 8% (28.8 deg)
    double startAngle = -pi / 2;
    canvas.drawArc(rect, startAngle, 2 * pi * 0.64, false, paintBank);
    startAngle += 2 * pi * 0.64;
    canvas.drawArc(rect, startAngle, 2 * pi * 0.28, false, paintCard);
    startAngle += 2 * pi * 0.28;
    canvas.drawArc(rect, startAngle, 2 * pi * 0.08, false, paintCash);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _DuePaymentModel {
  final String name;
  final String amount;
  final String badge;
  final Color badgeBg;
  final Color badgeText;
  final IconData icon;
  final Color iconColor;
  final Color leftBorder;

  const _DuePaymentModel({
    required this.name,
    required this.amount,
    required this.badge,
    required this.badgeBg,
    required this.badgeText,
    required this.icon,
    required this.iconColor,
    required this.leftBorder,
  });
}

class _HistoryRow {
  final String date;
  final String customer;
  final String initials;
  final Color avatarBg;
  final Color avatarFg;
  final String method;
  final String amount;
  final String status;
  final Color statusColor;
  final Color statusBg;

  const _HistoryRow({
    required this.date,
    required this.customer,
    required this.initials,
    required this.avatarBg,
    required this.avatarFg,
    required this.method,
    required this.amount,
    required this.status,
    required this.statusColor,
    required this.statusBg,
  });
}
