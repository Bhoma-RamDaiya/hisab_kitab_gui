import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView> {
  String _activeTab = 'All Results';

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Colors.transparent,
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
                  const Text('Search', style: TextStyle(color: Colors.grey, fontSize: 13)),
                  Icon(Icons.chevron_right, size: 14, color: Colors.grey.withOpacity(0.5)),
                  const Text(
                    'Find Anything',
                    style: TextStyle(color: Color(0xFF4F46E5), fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),

            // --- Large Title ---
            const Text(
              'Find Anything',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, letterSpacing: -0.5),
            ),
            const SizedBox(height: 16),

            // --- Command Search Bar ---
            Container(
              width: 640,
              height: 52,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF253649) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF4F46E5), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF4F46E5).withOpacity(0.08),
                    blurRadius: 16,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Color(0xFF4F46E5), size: 20),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search workers, users, or invoices...',
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white10 : const Color(0xFFF3F4F6),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Text('⌘K', style: TextStyle(color: Colors.grey, fontSize: 11, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // --- Horizontal Filter Tabs ---
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSearchTab('All Results', isDark),
                const SizedBox(width: 8),
                _buildSearchTab('Workers', isDark),
                const SizedBox(width: 8),
                _buildSearchTab('Customers', isDark),
                const SizedBox(width: 8),
                _buildSearchTab('Invoices', isDark),
                const SizedBox(width: 8),
                _buildSearchTab('Orders', isDark),
              ],
            ),

            const SizedBox(height: 36),

            // --- Grid of Cards ---
            SizedBox(
              width: 1000,
              child: Wrap(
                spacing: 24,
                runSpacing: 24,
                children: [
                  // Card 1
                  _buildProfileCard(
                    context,
                    name: 'Marcus Sterling',
                    role: 'Senior Electrician',
                    status: 'Active',
                    statusColor: const Color(0xFF22C55E),
                    phone: '+1 (555) 012-3456',
                    site: 'Site: North Refinery',
                    image: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&q=80&w=150',
                    isDark: isDark,
                  ),
                  // Card 2
                  _buildProfileCard(
                    context,
                    name: 'Sarah Jenkins',
                    role: 'Operations Lead',
                    status: 'Offline',
                    statusColor: Colors.grey,
                    phone: '+1 (555) 098-7654',
                    site: 'Last Active: 2h ago',
                    image: 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?auto=format&fit=crop&q=80&w=150',
                    icon: Icons.person_add_rounded,
                    isDark: isDark,
                  ),
                  // Card 3: Invoice Card
                  _buildInvoiceCard(
                    context,
                    id: 'INV-2024-001',
                    client: 'Apex Construction Inc.',
                    desc: 'Q1 Infrastructure Maintenance',
                    amount: '\$12,450.00',
                    badge: 'Due in 5 days',
                    isDark: isDark,
                  ),
                  // Card 4
                  _buildProfileCard(
                    context,
                    name: 'Elena Rodriguez',
                    role: 'Safety Officer',
                    status: 'Active',
                    statusColor: const Color(0xFF22C55E),
                    phone: '+1 (555) 234-5678',
                    site: 'Level 4 Certification',
                    image: 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?auto=format&fit=crop&q=80&w=150',
                    isDark: isDark,
                  ),
                  // Card 5: Task Panel Card
                  _buildTaskCard(
                    context,
                    title: 'Emergency Pipe Repair',
                    badge: 'High Priority',
                    desc: 'Order #ORD-88291 • Assigned to Marcus Sterling',
                    status: 'In Progress',
                    isDark: isDark,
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

  Widget _buildSearchTab(String tab, bool isDark) {
    final active = _activeTab == tab;
    return GestureDetector(
      onTap: () => setState(() => _activeTab = tab),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF4F46E5) : (isDark ? Colors.white.withOpacity(0.03) : Colors.white),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: active ? Colors.transparent : Colors.grey.withOpacity(0.2)),
        ),
        child: Text(
          tab,
          style: TextStyle(
            color: active ? Colors.white : Colors.grey,
            fontWeight: active ? FontWeight.bold : FontWeight.w600,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget _buildProfileCard(
    BuildContext context, {
    required String name,
    required String role,
    required String status,
    required Color statusColor,
    required String phone,
    required String site,
    required String image,
    IconData icon = Icons.person_outline_rounded,
    required bool isDark,
  }) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundImage: NetworkImage(image),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                    Text(role, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                  ],
                ),
              ),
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
                  onTap: () {},
                  backgroundColor: const Color(0xFFEEF2FF),
                  foregroundColor: const Color(0xFF4F46E5),
                  child: const Text('View Profile', style: TextStyle(fontSize: 12)),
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
                child: Icon(icon, size: 16, color: Colors.grey),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInvoiceCard(
    BuildContext context, {
    required String id,
    required String client,
    required String desc,
    required String amount,
    required String badge,
    required bool isDark,
  }) {
    return Container(
      width: 300,
      padding: const EdgeInsets.all(16),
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

  Widget _buildTaskCard(
    BuildContext context, {
    required String title,
    required String badge,
    required String desc,
    required String status,
    required bool isDark,
  }) {
    return Container(
      width: 480,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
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
                backgroundColor: const Color(0xFF4F46E5),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                height: 32,
                child: const Text('Manage', style: TextStyle(fontSize: 11)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
