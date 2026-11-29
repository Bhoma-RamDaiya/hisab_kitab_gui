import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:hisab_kitab/core/common_component/app_scaffold_new.dart';
import 'package:hisab_kitab/features/organization/bloc/organization_bloc.dart';
import 'package:hisab_kitab/features/workers/bloc/worker_bloc.dart';
import 'package:hisab_kitab/features/workers/bloc/worker_event.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/core/common_component/common_data_table.dart';
import 'package:hisab_kitab/features/workers/bloc/worker_state.dart';
import 'package:hisab_kitab/features/workers/data/worker_member_model.dart';
class WorkersView extends StatefulWidget {
  const WorkersView({super.key});

  @override
  State<WorkersView> createState() => _WorkersViewState();
}

class _WorkersViewState extends State<WorkersView> {
  String _selectedRole = 'All Roles';
  String _selectedStatus = 'All Status';
  final activeOrgId = GetIt.I<OrganizationBloc>().state.activeOrganization?.id;
  @override
  void initState() {
    context.read<WorkerBloc>().add(GetWorkerEvent(activeOrgId??0));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final workers = [
      _WorkerModel(
        name: 'Alex Rivera',
        id: '#WF-8821',
        role: 'Site Supervisor',
        status: 'Active',
        statusColor: const Color(0xFF22C55E),
        payment: 'Paid',
        paymentColor: const Color(0xFF3B82F6),
        paymentBg: const Color(0xFFEFF6FF),
        phone: '+1 (555) 012-3456',
        email: 'a.rivera@workflow.pro',
        imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&q=80&w=150',
      ),
      _WorkerModel(
        name: 'Sarah Jenkins',
        id: '#WF-9042',
        role: 'Safety Officer',
        status: 'Active',
        statusColor: const Color(0xFF22C55E),
        payment: 'Pending',
        paymentColor: const Color(0xFFF59E0B),
        paymentBg: const Color(0xFFFFFBEB),
        phone: '+1 (555) 234-5678',
        email: 's.jenkins@workflow.pro',
        imageUrl: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&q=80&w=150',
      ),
      _WorkerModel(
        name: 'Michael Chen',
        id: '#WF-7651',
        role: 'Logistics',
        status: 'Inactive',
        statusColor: Colors.grey,
        payment: 'Paid',
        paymentColor: const Color(0xFF3B82F6),
        paymentBg: const Color(0xFFEFF6FF),
        phone: '+1 (555) 876-5432',
        email: 'm.chen@workflow.pro',
        imageUrl: 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&q=80&w=150',
      ),
      _WorkerModel(
        name: 'Lucas Doherty',
        id: '#WF-4412',
        role: 'Technician',
        status: 'Active',
        statusColor: const Color(0xFF22C55E),
        payment: 'Overdue',
        paymentColor: const Color(0xFFEF4444),
        paymentBg: const Color(0xFFFEE2E2),
        phone: '+1 (555) 998-1122',
        email: 'l.doherty@workflow.pro',
        initials: 'LD',
      ),
    ];
    return AppScaffold(
      body: SingleChildScrollView(
        padding: AppPadding.page(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const SizedBox(height: AppSpacing.md),

            // --- Header Row ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Worker Directory',
                      style: AppTextStyles.pageTitle.copyWith(
                        color: isDark ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    const Text(
                      'Manage your industrial workforce and track deployment status.',
                      style: AppTextStyles.bodySmall,
                    ),
                  ],
                ),
                AppAnimatedButton(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Opening Add Worker form...')),
                    );
                  },
                  icon:Icons.person_add_alt_1_rounded,
                  text:'Add Worker'
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.lg),

            // --- Workers Responsive Table Listing ---
            BlocBuilder<WorkerBloc, WorkerState>(
              builder: (context, state) {
                return CommonDataTable<WorkerMemberModel>(
                  showBorder: true,
                  isLoading: state.isLoading,
                  items: state.workers,
                  emptyMessage: 'No workers found',
                  columns: [
                    TableColumnConfig(
                      title: 'ID',
                      flex: 1,
                      cellBuilder: (_, w) => Text('${w.userId}'),
                    ),
                    TableColumnConfig(
                      title: 'Name',
                      flex: 2,
                      cellBuilder: (_, w) => Text(
                        w.name,
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                    TableColumnConfig(
                      title: 'Username',
                      flex: 2,
                      cellBuilder: (_, w) => Text(w.username),
                    ),
                    TableColumnConfig(
                      title: 'Role',
                      flex: 2,
                      cellBuilder: (_, w) => Text(w.role),
                    ),
                    TableColumnConfig(
                      title: 'Status',
                      flex: 2,
                      cellBuilder: (_, w) => Container(
                          color: w.status=='ACTIVE'?AppColors.chartGreen:AppColors.cardBg ,
                        padding: const EdgeInsets.all(3),
                          child: Text(w.status),
                      ),
                    ),
                    TableColumnConfig(
                      title: 'Joined At',
                      flex: 2,
                      cellBuilder: (_, w) => Text(w.joinedAt),
                    ),
                  ],
                );
              },
            ),

            const SizedBox(height: AppSpacing.lg),

            // --- Filter Panel Card ---
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF253649) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        SizedBox(
                          width: 180,
                          child: AppDropdownCustom<String>(
                            label: 'Role',
                            items: const ['All Roles', 'Site Supervisor', 'Safety Officer', 'Logistics', 'Technician'],
                            itemLabel: (v) => v,
                            selectedItem: _selectedRole,
                            onChanged: (val) {
                              if (val != null) setState(() => _selectedRole = val);
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        SizedBox(
                          width: 180,
                          child: AppDropdownCustom<String>(
                            label: 'Status',
                            items: const ['All Status', 'Active', 'Inactive'],
                            itemLabel: (v) => v,
                            selectedItem: _selectedStatus,
                            onChanged: (val) {
                              if (val != null) setState(() => _selectedStatus = val);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      const Text(
                        'Showing 1-12 of 148 workers',
                        style: TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(width: 16),
                      Container(
                        decoration: BoxDecoration(
                          color: isDark ? Colors.white.withOpacity(0.05) : const Color(0xFFF3F4F6),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.all(2),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(Icons.list_alt_rounded, size: 18),
                              onPressed: () {},
                              color: const Color(0xFF4F46E5),
                            ),
                            IconButton(
                              icon: const Icon(Icons.grid_view_rounded, size: 18),
                              onPressed: () {},
                              color: Colors.grey,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppSpacing.lg),

            // --- Workers Table ---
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
                      0: FlexColumnWidth(2),
                      1: FlexColumnWidth(1.2),
                      2: FlexColumnWidth(1),
                      3: FlexColumnWidth(1.2),
                      4: FlexColumnWidth(1.8),
                      5: FlexColumnWidth(0.8),
                    },
                    children: [
                      // Header Row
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
                            child: Text('WORKER DETAILS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('ROLE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('STATUS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('PAYMENT STATUS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('CONTACT', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            child: Text('ACTIONS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey), textAlign: TextAlign.right),
                          ),
                        ],
                      ),
                      // Data Rows
                      ...workers.map((w) {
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
                              child: Row(
                                children: [
                                  Stack(
                                    children: [
                                      CircleAvatar(
                                        radius: 20,
                                        backgroundColor: const Color(0xFFEEF2FF),
                                        backgroundImage: w.imageUrl != null ? NetworkImage(w.imageUrl!) : null,
                                        child: w.imageUrl == null
                                            ? Text(
                                                w.initials ?? '',
                                                style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4F46E5), fontSize: 12),
                                              )
                                            : null,
                                      ),
                                      Positioned(
                                        right: 0,
                                        bottom: 0,
                                        child: Container(
                                          width: 10,
                                          height: 10,
                                          decoration: BoxDecoration(
                                            color: w.status == 'Active' ? const Color(0xFF22C55E) : Colors.grey,
                                            shape: BoxShape.circle,
                                            border: Border.all(color: isDark ? const Color(0xFF253649) : Colors.white, width: 2),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(w.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                                        const SizedBox(height: 2),
                                        Text(w.id, style: const TextStyle(color: Colors.grey, fontSize: 10)),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFEFF6FF),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Text(
                                    'Site Supervisor',
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(color: Color(0xFF1D4ED8), fontSize: 11, fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Row(
                                children: [
                                  CircleAvatar(radius: 4, backgroundColor: w.statusColor),
                                  const SizedBox(width: 6),
                                  Text(
                                    w.status,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12,
                                      color: isDark ? Colors.white : AppColors.textPrimary,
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
                                    color: w.paymentBg,
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: w.paymentColor.withOpacity(0.3)),
                                  ),
                                  child: Text(
                                    w.payment,
                                    style: TextStyle(color: w.paymentColor, fontSize: 11, fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(w.phone, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
                                  Text(w.email, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                                ],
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
                        AppAnimatedButton(
                          onTap: () {},
                        isPrimaryButton: false,
                          icon: Icons.chevron_left_rounded,
                          text: 'Previous',
                        ),
                        Row(
                          children: [
                            _buildPageNumber(1, active: true),
                            _buildPageNumber(2),
                            _buildPageNumber(3),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 4),
                              child: Text('...', style: TextStyle(color: Colors.grey)),
                            ),
                            _buildPageNumber(12),
                          ],
                        ),
                        AppAnimatedButton(
                          onTap: () {},
                          side: BorderSide(color: isDark ? Colors.white24 : AppColors.border),
                          icon: Icons.chevron_right_rounded,
                          text: 'Next',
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

  Widget _buildPageNumber(int number, {bool active = false}) {
    return Container(
      width: 32,
      height: 32,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: active ? const Color(0xFF4F46E5) : Colors.transparent,
        borderRadius: BorderRadius.circular(6),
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

class _WorkerModel {
  final String name;
  final String id;
  final String role;
  final String status;
  final Color statusColor;
  final String payment;
  final Color paymentColor;
  final Color paymentBg;
  final String phone;
  final String email;
  final String? imageUrl;
  final String? initials;

  const _WorkerModel({
    required this.name,
    required this.id,
    required this.role,
    required this.status,
    required this.statusColor,
    required this.payment,
    required this.paymentColor,
    required this.paymentBg,
    required this.phone,
    required this.email,
    this.imageUrl,
    this.initials,
  });
}
