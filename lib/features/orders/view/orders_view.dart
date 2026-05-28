import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';

class OrdersView extends StatefulWidget {
  const OrdersView({super.key});

  @override
  State<OrdersView> createState() => _OrdersViewState();
}

class _OrdersViewState extends State<OrdersView> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final pendingOrders = [
      _OrderRowModel(
        id: '#ORD-2024-8831',
        type: 'Industrial Maintenance',
        customer: 'Summit Logistics Co.',
        location: 'Main Plant - Sector B',
        workerName: 'Marcus Rivera',
        workerImage: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&q=80&w=150',
        deadline: 'Today, 17:00',
        priority: 'Priority',
        status: 'PENDING',
        statusColor: const Color(0xFFF59E0B),
      ),
      _OrderRowModel(
        id: '#ORD-2024-8832',
        type: 'Quality Inspection',
        customer: 'Advanced Robotics',
        location: 'R&D Lab 4',
        workerName: 'Sarah Chen',
        workerImage: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&q=80&w=150',
        deadline: 'Tomorrow, 09:00',
        status: 'PENDING',
        statusColor: const Color(0xFFF59E0B),
      ),
      _OrderRowModel(
        id: '#ORD-2024-8835',
        type: 'Supply Delivery',
        customer: 'Nexus Power Corp',
        location: 'Substation 9',
        workerName: 'Unassigned',
        deadline: 'May 12, 14:30',
        status: 'PENDING',
        statusColor: const Color(0xFFF59E0B),
      ),
      _OrderRowModel(
        id: '#ORD-2024-8840',
        type: 'System Calibration',
        customer: 'Global Foundry',
        location: 'Main Assembly Line',
        workerName: 'Jameson Vance',
        workerImage: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&q=80&w=150',
        deadline: 'May 15, 08:00',
        status: 'PENDING',
        statusColor: const Color(0xFFF59E0B),
      ),
      _OrderRowModel(
        id: '#EMR-2024-0012',
        idColor: const Color(0xFFEF4444),
        type: 'EMERGENCY',
        customer: 'Innova Chem',
        location: 'Storage Facility C',
        workerName: 'Liam Foster',
        workerImage: 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&q=80&w=150',
        deadline: 'ASAP',
        priority: 'Immediate',
        status: 'PENDING',
        statusColor: const Color(0xFFF59E0B),
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: AppPadding.page(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Header Row ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Order Management',
                      style: AppTextStyles.pageTitle.copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    const Text(
                      'Monitor and dispatch service requests across your industrial workforce.',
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
                      icon: const Icon(Icons.calendar_today_rounded, size: 16),
                      child: const Text('Date Range'),
                    ),
                    const SizedBox(width: 8),
                    AppAnimatedButton(
                      onTap: () {},
                      backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
                      foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
                      side: BorderSide(color: isDark ? Colors.white24 : AppColors.border),
                      icon: const Icon(Icons.filter_list_rounded, size: 16),
                      child: const Text('More Filters'),
                    ),
                    const SizedBox(width: 8),
                    AppAnimatedButton(
                      onTap: () {},
                      backgroundColor: const Color(0xFF4F46E5),
                      foregroundColor: Colors.white,
                      child: const Text('Create'),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.lg),

            // --- Tabs & Content Card ---
            Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF253649) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Tabbar
                  TabBar(
                    controller: _tabController,
                    isScrollable: true,
                    tabAlignment: TabAlignment.start,
                    labelColor: const Color(0xFF4F46E5),
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: const Color(0xFF4F46E5),
                    tabs: const [
                      Tab(text: 'Pending (12)'),
                      Tab(text: 'In Progress (24)'),
                      Tab(text: 'Completed (182)'),
                      Tab(text: 'Special (3)'),
                    ],
                  ),
                  const Divider(height: 1),

                  // Table of Orders
                  Table(
                    columnWidths: const {
                      0: FlexColumnWidth(1.8),
                      1: FlexColumnWidth(2.2),
                      2: FlexColumnWidth(2),
                      3: FlexColumnWidth(1.4),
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
                            child: Text('ORDER ID', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('CUSTOMER', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('ASSIGNED WORKER', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('DEADLINE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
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
                      ...pendingOrders.map((o) {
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
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    o.id,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                      color: o.idColor ?? (isDark ? Colors.white : AppColors.textPrimary),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    o.type,
                                    style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(o.customer, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                  const SizedBox(height: 2),
                                  Text(o.location, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    radius: 12,
                                    backgroundColor: const Color(0xFFE0E7FF),
                                    backgroundImage: o.workerImage != null ? NetworkImage(o.workerImage!) : null,
                                    child: o.workerImage == null
                                        ? const Icon(Icons.person, size: 12, color: Color(0xFF4F46E5))
                                        : null,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      o.workerName,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                        color: o.workerName == 'Unassigned' ? Colors.grey : (isDark ? Colors.white : AppColors.textPrimary),
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(o.deadline, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                                  if (o.priority != null) ...[
                                    const SizedBox(height: 2),
                                    Text(
                                      o.priority!,
                                      style: const TextStyle(color: Color(0xFFEF4444), fontSize: 10, fontWeight: FontWeight.bold),
                                    ),
                                  ],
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
                                    color: o.statusColor.withOpacity(0.12),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    o.status,
                                    style: TextStyle(color: o.statusColor, fontSize: 10, fontWeight: FontWeight.bold),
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

                  // Footer / Paginator
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Showing 5 of 12 pending orders',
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

class _OrderRowModel {
  final String id;
  final Color? idColor;
  final String type;
  final String customer;
  final String location;
  final String workerName;
  final String? workerImage;
  final String deadline;
  final String? priority;
  final String status;
  final Color statusColor;

  const _OrderRowModel({
    required this.id,
    this.idColor,
    required this.type,
    required this.customer,
    required this.location,
    required this.workerName,
    this.workerImage,
    required this.deadline,
    this.priority,
    required this.status,
    required this.statusColor,
  });
}
