import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/core/common_component/app_scaffold_new.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/features/membership_request/bloc/membership_request_bloc.dart';
import 'package:hisab_kitab/features/membership_request/bloc/membership_request_event.dart';
import 'package:hisab_kitab/features/membership_request/data/membership_request_model.dart';
import 'package:hisab_kitab/features/organization/bloc/organization_bloc.dart';
import 'package:hisab_kitab/features/search/bloc/search_bloc.dart';
import 'package:hisab_kitab/features/search/bloc/search_event.dart';
import 'package:hisab_kitab/features/search/bloc/search_state.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';
import 'package:get_it/get_it.dart';


class SearchView extends StatelessWidget {


  SearchView({super.key});
  @override
  Widget build(BuildContext context) {
final theme = Theme.of(context);
    return AppScaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        padding: AppPadding.page(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // --- Custom Header Breadcrumbs ---
            Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                   Text('Search', style: theme.textTheme.titleSmall),
                  Icon(Icons.chevron_right, size: 14, color: Colors.grey.withValues(alpha: 0.5)),
                   Text(
                    'Find Anything',
                    style: theme.textTheme.titleMedium,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),

            // --- Large Title ---
             Align(
               alignment: Alignment.topLeft,
               child: Text(
                'Find Anything',
                style: theme.textTheme.titleMedium,
                           ),
             ),
            AppSpacing.md.height,
            // --- Command Search Bar ---
           Row(
                children: [
                  AppTextFieldFormWidget(
                    hint: 'Search workers, users, or invoices...',
                    // prefixIcon:  Icon(Icons.search, color: Color(0xFF4F46E5), size: 20),
                    backgroundColor: Colors.transparent,
                    onChanged: (value){
                      context.read<SearchBloc>().add(SearchQueryChanged(value));
                    },
                  ),

                ],
              ),


            const SizedBox(height: 24),

            // --- Horizontal Filter Tabs ---
            BlocBuilder<SearchBloc, SearchState>(
              buildWhen: (previous, current) => previous.activeTab != current.activeTab,
              builder: (context, state) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    buildSearchTab('All Results', context, state.activeTab),
                    const SizedBox(width: 8),
                    buildSearchTab('Workers', context, state.activeTab),
                    const SizedBox(width: 8),
                    buildSearchTab('Customers', context, state.activeTab),
                    const SizedBox(width: 8),
                    buildSearchTab('Invoices', context, state.activeTab),
                    const SizedBox(width: 8),
                    buildSearchTab('Orders', context, state.activeTab),
                  ],
                );
              },
            ),

            const SizedBox(height: 36),

            // --- Grid of Cards ---
            SizedBox(
              width: 1000,
              child: Wrap(
                spacing: 24,
                runSpacing: 24,
                children: [

                  BlocBuilder<SearchBloc, SearchState>(builder: (context, state) {
                    return Wrap(
                      spacing: AppSpacing.lg,
                      runSpacing: AppSpacing.lg,
                      children: [
                        if (state.results.isNotEmpty)
                          for (final item in state.results)    IntrinsicWidth(
                            child: buildProfileCard(
                              context,
                              name: item.name??'',
                              role: 'Senior Electrician',
                              status: 'Active',
                              statusColor: const Color(0xFF22C55E),
                              phone: '+1 (555) 012-3456',
                              site: 'Site: North Refinery',
                              allreadyMember: item.alreadyMember,
                              image: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&q=80&w=150',
                              id : item.id??0
                              // isDark: isDark,
                            ),
                          )
                        else
                          const SizedBox.shrink(),
                      ],
                    );
                  }),
                  // Card 1


                  // Card 3: Invoice Card
                  buildInvoiceCard(
                    context,
                    id: 'INV-2024-001',
                    client: 'Apex Construction Inc.',
                    desc: 'Q1 Infrastructure Maintenance',
                    amount: '\$12,450.00',
                    badge: 'Due in 5 days',
                    // isDark: isDark,
                  ),
                  // Card 4
                  // Card 5: Task Panel Card
                  buildTaskCard(
                    context,
                    title: 'Emergency Pipe Repair',
                    badge: 'High Priority',
                    desc: 'Order #ORD-88291 • Assigned to Marcus Sterling',
                    status: 'In Progress',
                    // isDark: isDark,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 36),
            // Show more results
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 16),
              label: const Text('Show more results'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.grey,
                side: BorderSide(color: Colors.grey.withOpacity(0.3)),
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildSearchTab(String tab, BuildContext context, String activeTab) {
    final theme = Theme.of(context);
    final active = activeTab == tab;
    return GestureDetector(
      onTap: () =>context.read<SearchBloc>().add(SearchTabChanged(tab)),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.chartBlue : theme.cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: active ? Colors.transparent : Colors.grey.withOpacity(0.2)),
        ),
        child: Text(
          tab,
          style: theme.textTheme.titleMedium
        ),
      ),
    );
  }

  Widget buildProfileCard(
    BuildContext context, {
    required String name,
    required String role,
    required String status,
    required Color statusColor,
    required String phone,
    required String site,
    required String image,
    bool allreadyMember = false,
    IconData icon = Icons.person_outline_rounded,
    bool requestPending = false,
        required int id
  }) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage(image),
              ),
              AppSpacing.lg.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(role, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                  ],
                ),
              ),
              AppSpacing.lg.width,
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  status,
                  style: TextStyle(color: statusColor, fontSize: 9, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.phone_outlined, size: 14, color: Colors.grey),
              const SizedBox(width: 8),
              Text(phone, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 14, color: Colors.grey),
              const SizedBox(width: 8),
              Text(site, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: AppAnimatedButton(
                  onTap: allreadyMember
                      ? () {} // TODO: navigate to profile
                      : () {
                    final activeOrgId = GetIt.I<OrganizationBloc>().state.activeOrganization?.id;
                    final membershipModel = MembershipRequestModel(senderOrganizationId: activeOrgId,receiverUserId: id, receiverOrganizationId: null);
                    context.read<MembershipRequestBloc>().add(
                      SendMembershipRequestEvent(membershipModel),
                    );
                  },
                  text: allreadyMember?'View Profile':requestPending?'request pending':'Send Request',
                ),
              ),
              requestPending?const SizedBox(width: 8):const SizedBox.shrink(),
              requestPending? Expanded(
                child: AppAnimatedButton(
                  onTap: () {
                    final activeOrgId = GetIt.I<OrganizationBloc>().state.activeOrganization?.id;
                    context.read<MembershipRequestBloc>().add(
                      CancelMembershipRequestEvent(id, organizationId: activeOrgId),
                    );
                  },
                  text: 'Cancel Request',
                ),
              ):const SizedBox.shrink(),
              const SizedBox(width: 8),
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 16, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildInvoiceCard(
    BuildContext context, {
    required String id,
    required String client,
    required String desc,
    required String amount,
    required String badge,
    // required bool isDark,
  }) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(color: const Color(0xFFEFF6FF), borderRadius: BorderRadius.circular(6)),
                child: const Icon(Icons.receipt_long_rounded, color: Color(0xFF4F46E5), size: 14),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(color: const Color(0xFF4F46E5), borderRadius: BorderRadius.circular(4)),
                child: Text(id, style: const TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(client, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 11)),
          const SizedBox(height: 8),
          Text(amount, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: Color(0xFF4F46E5))),
          const SizedBox(height: 12),
          const Divider(),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(badge, style: const TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.w500)),
              const Text('Details →', style: TextStyle(color: Color(0xFF4F46E5), fontSize: 11, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildTaskCard(
    BuildContext context, {
    required String title,
    required String badge,
    required String desc,
    required String status,
    // required bool isDark,
  }) {
    return AppCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFEEF2FF),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.people_outline_rounded, color: Color(0xFF4F46E5), size: 18),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFFFFFBEB), borderRadius: BorderRadius.circular(4)),
                      child: Text(badge, style: const TextStyle(color: Color(0xFFD97706), fontSize: 8, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 11)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('STATUS', style: TextStyle(color: Colors.grey, fontSize: 8, fontWeight: FontWeight.bold)),
              Text(status, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              const SizedBox(height: 6),
              AppAnimatedButton(
                onTap: () {},
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                height: 32,
                text: 'Manage',
              ),
            ],
          ),
        ],
      ),
    );
  }
}
