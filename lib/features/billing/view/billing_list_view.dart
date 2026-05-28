import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';
import 'package:hisab_kitab/core/router/routes.dart';
import 'package:go_router/go_router.dart';

class BillingListView extends StatefulWidget {
  const BillingListView({super.key});

  @override
  State<BillingListView> createState() => _BillingListViewState();
}

class _BillingListViewState extends State<BillingListView> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final billingKpis = [
      _BillingKpiModel(
        title: 'TOTAL BILLED',
        value: '\$142,500.00',
        sub: '245 Invoices issued this month',
        badge: '+12.5%',
        badgeBg: const Color(0xFFDCFCE7),
        badgeText: const Color(0xFF15803D),
        icon: Icons.account_balance_rounded,
        iconColor: const Color(0xFF4F46E5),
      ),
      _BillingKpiModel(
        title: 'TOTAL PAID',
        value: '\$128,420.50',
        sub: '90.1% Collection rate',
        badge: '+8.2%',
        badgeBg: const Color(0xFFDCFCE7),
        badgeText: const Color(0xFF15803D),
        icon: Icons.verified_user_rounded,
        iconColor: const Color(0xFF10B981),
      ),
      _BillingKpiModel(
        title: 'TOTAL DUE',
        value: '\$14,079.50',
        sub: '14 Overdue payments',
        badge: '-2.4%',
        badgeBg: const Color(0xFFFEE2E2),
        badgeText: const Color(0xFFB91C1C),
        icon: Icons.error_rounded,
        iconColor: const Color(0xFFEF4444),
      ),
    ];

    final invoices = [
      _InvoiceModel(
        id: '#INV-2023-001',
        customer: 'Apex Industrial',
        initials: 'AI',
        avatarBg: const Color(0xFFEFF6FF),
        avatarFg: const Color(0xFF1D4ED8),
        date: 'Oct 12, 2023',
        amount: '\$12,450.00',
        paid: '\$12,450.00',
        due: '\$0.00',
        status: 'PAID',
        statusColor: const Color(0xFF10B981),
        statusBg: const Color(0xFFECFDF5),
      ),
      _InvoiceModel(
        id: '#INV-2023-002',
        customer: 'Summit Logistics',
        initials: 'SL',
        avatarBg: const Color(0xFFFFFBEB),
        avatarFg: const Color(0xFFD97706),
        date: 'Oct 14, 2023',
        amount: '\$8,200.00',
        paid: '\$4,000.00',
        due: '\$4,200.00',
        status: 'PARTIAL',
        statusColor: const Color(0xFFF59E0B),
        statusBg: const Color(0xFFFEF3C7),
      ),
      _InvoiceModel(
        id: '#INV-2023-003',
        customer: 'Global Steel Co.',
        initials: 'GS',
        avatarBg: const Color(0xFFF3F4F6),
        avatarFg: const Color(0xFF374151),
        date: 'Sep 28, 2023',
        amount: '\$5,600.00',
        paid: '\$0.00',
        due: '\$5,600.00',
        status: 'OVERDUE',
        statusColor: const Color(0xFFEF4444),
        statusBg: const Color(0xFFFEE2E2),
      ),
      _InvoiceModel(
        id: '#INV-2023-004',
        customer: 'North Bridge Works',
        initials: 'NB',
        avatarBg: const Color(0xFFECFDF5),
        avatarFg: const Color(0xFF047857),
        date: 'Oct 15, 2023',
        amount: '\$22,000.00',
        paid: '\$22,000.00',
        due: '\$0.00',
        status: 'PAID',
        statusColor: const Color(0xFF10B981),
        statusBg: const Color(0xFFECFDF5),
      ),
      _InvoiceModel(
        id: '#INV-2023-005',
        customer: 'River Engineering',
        initials: 'RE',
        avatarBg: const Color(0xFFEFF6FF),
        avatarFg: const Color(0xFF1D4ED8),
        date: 'Oct 16, 2023',
        amount: '\$1,450.00',
        paid: '\$0.00',
        due: '\$1,450.00',
        status: 'PENDING',
        statusColor: const Color(0xFF3B82F6),
        statusBg: const Color(0xFFEFF6FF),
      ),
    ];

    final screenWidth = MediaQuery.of(context).size.width;
    final gridCount = screenWidth < 600 ? 1 : 3;

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.go(AppRoutes.billingCreate),
        backgroundColor: const Color(0xFF4F46E5),
        child: const Icon(Icons.add, color: Colors.white),
      ),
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
                  'Invoices',
                  style: TextStyle(color: Color(0xFF4F46E5), fontSize: 13, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // --- Title Row ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Invoice Management',
                      style: AppTextStyles.pageTitle.copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    const Text(
                      'Track all sent, draft, and paid bills for your industrial deliveries.',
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
                      icon: const Icon(Icons.download_rounded, size: 16),
                      child: const Text('Export'),
                    ),
                    const SizedBox(width: 8),
                    AppAnimatedButton(
                      onTap: () {},
                      backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
                      foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
                      side: BorderSide(color: isDark ? Colors.white24 : AppColors.border),
                      icon: const Icon(Icons.print_rounded, size: 16),
                      child: const Text('Print All'),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.lg),

            // --- KPI Card Grid ---
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: billingKpis.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: gridCount,
                crossAxisSpacing: AppSpacing.md,
                mainAxisSpacing: AppSpacing.md,
                mainAxisExtent: 110,
              ),
              itemBuilder: (context, index) {
                final kpi = billingKpis[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF253649) : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: isDark ? kpi.iconColor.withOpacity(0.15) : kpi.iconColor.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(kpi.icon, color: kpi.iconColor, size: 22),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Text(kpi.title, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                                const SizedBox(width: 6),
                                if (kpi.badge != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                    decoration: BoxDecoration(color: kpi.badgeBg, borderRadius: BorderRadius.circular(8)),
                                    child: Text(kpi.badge!, style: TextStyle(color: kpi.badgeText, fontSize: 8, fontWeight: FontWeight.bold)),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              kpi.value,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                color: isDark ? Colors.white : AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(kpi.sub, style: const TextStyle(color: Colors.grey, fontSize: 11), overflow: TextOverflow.ellipsis),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: AppSpacing.lg),

            // --- Inline Filters Card ---
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF253649) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
              ),
              child: Row(
                children: [
                  const Icon(Icons.filter_list_rounded, color: Colors.grey, size: 18),
                  const SizedBox(width: 8),
                  const Text('FILTERS:', style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
                  const SizedBox(width: 16),
                  _buildInlineFilter('Date Range: Last 30 Days', isDark),
                  const SizedBox(width: 8),
                  _buildInlineFilter('Status: All Invoices', isDark),
                  const SizedBox(width: 8),
                  _buildInlineFilter('Customer: All Clients', isDark),
                  const Spacer(),
                  TextButton(
                    onPressed: () {},
                    child: const Text('Clear all filters', style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // --- Invoice List Table ---
            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF253649) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Table(
                    columnWidths: const {
                      0: FlexColumnWidth(1.2),
                      1: FlexColumnWidth(2),
                      2: FlexColumnWidth(1.2),
                      3: FlexColumnWidth(1.2),
                      4: FlexColumnWidth(1.2),
                      5: FlexColumnWidth(1.2),
                      6: FlexColumnWidth(1.2),
                      7: FlexColumnWidth(1.2),
                    },
                    children: [
                      // Table Header Row
                      TableRow(
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1F2D3D) : const Color(0xFFF8FAFC),
                        ),
                        children: const [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('Invoice ID', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('Customer', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('Date', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('Amount', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('Paid', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('Due', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('Status', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey), textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      // Table Data Rows
                      ...invoices.map((inv) {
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
                              child: Text(inv.id, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4F46E5), fontSize: 12)),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: inv.avatarBg,
                                    child: Text(inv.initials, style: TextStyle(color: inv.avatarFg, fontSize: 9, fontWeight: FontWeight.bold)),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      inv.customer,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Text(inv.date, style: const TextStyle(fontSize: 12, color: Colors.grey)),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Text(inv.amount, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Text(
                                inv.paid,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                  color: inv.paid == '\$0.00' ? Colors.grey : const Color(0xFF10B981),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Text(
                                inv.due,
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 13,
                                  color: inv.due == '\$0.00' ? Colors.grey : const Color(0xFFEF4444),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: UnconstrainedBox(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: inv.statusBg,
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    inv.status,
                                    style: TextStyle(color: inv.statusColor, fontSize: 10, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  IconButton(icon: const Icon(Icons.visibility_outlined, size: 16), onPressed: () {}),
                                  IconButton(icon: const Icon(Icons.edit_outlined, size: 16), onPressed: () {}),
                                  IconButton(icon: const Icon(Icons.print_outlined, size: 16), onPressed: () {}),
                                ],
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
                          'Showing 1-5 of 245 invoices',
                          style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w500),
                        ),
                        Row(
                          children: [
                            _buildArrowButton(Icons.chevron_left),
                            _buildPageNumber(1, active: true),
                            _buildPageNumber(2),
                            _buildPageNumber(3),
                            const Padding(padding: EdgeInsets.symmetric(horizontal: 4), child: Text('...', style: TextStyle(color: Colors.grey))),
                            _buildPageNumber(49),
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

  Widget _buildInlineFilter(String text, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(text, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          const SizedBox(width: 4),
          const Icon(Icons.keyboard_arrow_down_rounded, size: 14, color: Colors.grey),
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

class _BillingKpiModel {
  final String title;
  final String value;
  final String sub;
  final String? badge;
  final Color? badgeBg;
  final Color? badgeText;
  final IconData icon;
  final Color iconColor;

  const _BillingKpiModel({
    required this.title,
    required this.value,
    required this.sub,
    this.badge,
    this.badgeBg,
    this.badgeText,
    required this.icon,
    required this.iconColor,
  });
}

class _InvoiceModel {
  final String id;
  final String customer;
  final String initials;
  final Color avatarBg;
  final Color avatarFg;
  final String date;
  final String amount;
  final String paid;
  final String due;
  final String status;
  final Color statusColor;
  final Color statusBg;

  const _InvoiceModel({
    required this.id,
    required this.customer,
    required this.initials,
    required this.avatarBg,
    required this.avatarFg,
    required this.date,
    required this.amount,
    required this.paid,
    required this.due,
    required this.status,
    required this.statusColor,
    required this.statusBg,
  });
}
