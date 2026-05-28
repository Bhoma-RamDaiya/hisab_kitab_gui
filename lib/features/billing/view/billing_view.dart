import 'package:flutter/material.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';

class BillingView extends StatefulWidget {
  const BillingView({super.key});

  @override
  State<BillingView> createState() => _BillingViewState();
}

class _BillingViewState extends State<BillingView> {
  String _selectedMethod = 'BANK';
  final List<_InvoiceLineItem> _items = [
    _InvoiceLineItem(desc: 'Industrial Boiler Service', qty: 1, rate: 1250, tax: 18, disc: 0),
    _InvoiceLineItem(desc: 'Standard Parts Alterations', qty: 2, rate: 45, tax: 18, disc: 5),
  ];

  double get subtotal => _items.fold(0, (sum, item) => sum + (item.qty * item.rate));
  double get totalDiscount => _items.fold(0, (sum, item) {
        final total = item.qty * item.rate;
        return sum + (total * (item.disc / 100));
      });
  double get totalTax => _items.fold(0, (sum, item) {
        final total = item.qty * item.rate;
        final discVal = total * (item.disc / 100);
        return sum + ((total - discVal) * (item.tax / 100));
      });
  double get grandTotal => subtotal - totalDiscount + totalTax;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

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
                const Text('Create New Bill', style: TextStyle(color: Colors.grey, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 8),

            // --- Title Row ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Generate Invoice',
                  style: AppTextStyles.pageTitle.copyWith(
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),
                Row(
                  children: [
                    AppAnimatedButton(
                      onTap: () {},
                      backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
                      foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
                      side: BorderSide(color: isDark ? Colors.white24 : AppColors.border),
                      icon: const Icon(Icons.print_outlined, size: 16),
                      child: const Text('Print'),
                    ),
                    const SizedBox(width: 8),
                    AppAnimatedButton(
                      onTap: () {},
                      backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
                      foregroundColor: isDark ? Colors.white : AppColors.textPrimary,
                      side: BorderSide(color: isDark ? Colors.white24 : AppColors.border),
                      icon: const Icon(Icons.visibility_outlined, size: 16),
                      child: const Text('Preview'),
                    ),
                    const SizedBox(width: 8),
                    AppAnimatedButton(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Invoice saved successfully!')),
                        );
                      },
                      backgroundColor: const Color(0xFF4F46E5),
                      foregroundColor: Colors.white,
                      icon: const Icon(Icons.save_rounded, size: 16),
                      child: const Text('Save Invoice'),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.lg),

            // --- Layout Split ---
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Panel: Form
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      _buildInvoiceFormCard(context, isDark),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                // Right Panel: Config
                Expanded(
                  flex: 1,
                  child: Column(
                    children: [
                      _buildPaymentConfigCard(context, isDark),
                      const SizedBox(height: AppSpacing.lg),
                      _buildChecklistCard(context, isDark),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInvoiceFormCard(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Logo header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(color: const Color(0xFF4F46E5), borderRadius: BorderRadius.circular(8)),
                    child: const Icon(Icons.bolt, color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('WorkFlow Pro Systems', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                      Text('Industrial Solutions & Logistics', style: TextStyle(color: Colors.grey, fontSize: 11)),
                    ],
                  ),
                ],
              ),
              const Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('INVOICE NUMBER', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
                  Text(
                    'INV-2024-0842',
                    style: TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 24),

          // Customer and Worker selector
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('CUSTOMER DETAILS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                    const SizedBox(height: 8),
                    AppDropdownCustom<String>(
                      items: const ['Select Customer', 'Apex Industrial', 'Summit Logistics', 'Global Steel Co.'],
                      itemLabel: (v) => v,
                      selectedItem: 'Select Customer',
                      onChanged: (val) {},
                    ),
                    const SizedBox(height: 12),
                    Container(
                      height: 80,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.withOpacity(0.3), style: BorderStyle.none), // dashed represented by light outline
                        borderRadius: BorderRadius.circular(8),
                        color: isDark ? Colors.white.withOpacity(0.02) : const Color(0xFFF9FAFB),
                      ),
                      padding: const EdgeInsets.all(12),
                      child: const Center(
                        child: Text(
                          'Select a customer to load billing address\nand tax information.',
                          style: TextStyle(color: Colors.grey, fontSize: 11),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('ASSIGNED WORKER', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                    const SizedBox(height: 8),
                    AppDropdownCustom<String>(
                      items: const ['Select Worker', 'Alex Rivera', 'Sarah Jenkins', 'Marcus Rivera'],
                      itemLabel: (v) => v,
                      selectedItem: 'Select Worker',
                      onChanged: (val) {},
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const CircleAvatar(
                          radius: 16,
                          backgroundImage: NetworkImage('https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?auto=format&fit=crop&q=80&w=150'),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Technician Profile Assigned',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: isDark ? Colors.white : AppColors.textPrimary,
                              ),
                            ),
                            const Text('Active status verified', style: TextStyle(color: Colors.grey, fontSize: 10)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 24),

          // Line Items Table
          const Text('LINE ITEMS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 12),
          Table(
            columnWidths: const {
              0: FlexColumnWidth(3),
              1: FlexColumnWidth(1),
              2: FlexColumnWidth(1.2),
              3: FlexColumnWidth(1),
              4: FlexColumnWidth(1),
              5: FlexColumnWidth(1.5),
            },
            children: [
              // Header
              TableRow(
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF1F2D3D) : const Color(0xFFF8FAFC),
                  borderRadius: BorderRadius.circular(6),
                ),
                children: const [
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text('DESCRIPTION', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.grey)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text('QTY', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.grey)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text('RATE', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.grey)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text('TAX %', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.grey)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text('DISC %', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.grey)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text('TOTAL', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10, color: Colors.grey), textAlign: TextAlign.right),
                  ),
                ],
              ),
              // Data rows
              ..._items.map((item) {
                final totalVal = (item.qty * item.rate) * (1 - item.disc / 100) * (1 + item.tax / 100);
                return TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                      child: Text(item.desc, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4),
                      child: _buildItemInput('${item.qty}'),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4),
                      child: _buildItemInput('${item.rate}'),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4),
                      child: _buildItemInput('${item.tax}'),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(4),
                      child: _buildItemInput('${item.disc}'),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
                      child: Text(
                        '\$${totalVal.toStringAsFixed(2)}',
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                        textAlign: TextAlign.right,
                      ),
                    ),
                  ],
                );
              }).toList(),
            ],
          ),

          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () {
                setState(() {
                  _items.add(_InvoiceLineItem(desc: 'New Custom Service', qty: 1, rate: 100, tax: 18, disc: 0));
                });
              },
              icon: const Icon(Icons.add, size: 16, color: Color(0xFF4F46E5)),
              label: const Text('Add Line Item', style: TextStyle(color: Color(0xFF4F46E5), fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 24),

          // Terms and breakdown
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('NOTES / TERMS', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.withOpacity(0.3)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Thank you for your business. Payment is expected within 30 days of invoice date.',
                        style: TextStyle(color: Colors.grey, fontSize: 12, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 48),
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    _buildPricingRow('Subtotal', '\$${subtotal.toStringAsFixed(2)}'),
                    _buildPricingRow('Tax Total (18%)', '\$${totalTax.toStringAsFixed(2)}'),
                    _buildPricingRow('Discount', '-\$${totalDiscount.toStringAsFixed(2)}', valueColor: Colors.red),
                    const SizedBox(height: 12),
                    const Divider(),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('GRAND TOTAL', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            Text('USD CURRENCY', style: TextStyle(color: Colors.grey, fontSize: 9, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        Text(
                          '\$${grandTotal.toStringAsFixed(2)}',
                          style: const TextStyle(fontWeight: FontWeight.w900, color: Color(0xFF4F46E5), fontSize: 24),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildItemInput(String val) {
    return Container(
      height: 32,
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark ? Colors.white10 : const Color(0xFFF9FAFB),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: Colors.grey.withOpacity(0.3)),
      ),
      alignment: Alignment.center,
      child: Text(val, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildPricingRow(String label, String val, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12, fontWeight: FontWeight.w500)),
          Text(val, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: valueColor)),
        ],
      ),
    );
  }

  Widget _buildPaymentConfigCard(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF253649) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white12 : AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Payment Configuration', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),

          // Payment method tabs
          const Text('PAYMENT METHOD', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Row(
            children: [
              _buildMethodTab('BANK', Icons.account_balance_rounded),
              const SizedBox(width: 8),
              _buildMethodTab('CARD', Icons.credit_card_rounded),
              const SizedBox(width: 8),
              _buildMethodTab('CASH', Icons.account_balance_wallet_rounded),
            ],
          ),

          const SizedBox(height: 16),
          // Due date
          const Text('DUE DATE', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: isDark ? Colors.white10 : const Color(0xFFF9FAFB),
              border: Border.all(color: Colors.grey.withOpacity(0.3)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('15-11-2024', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                Icon(Icons.calendar_today_rounded, size: 16, color: Colors.grey),
              ],
            ),
          ),

          const SizedBox(height: 16),
          // Due Amount card
          const Text('DUE AMOUNT', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.02) : const Color(0xFFF9FAFB),
              border: Border.all(color: Colors.grey.withOpacity(0.2)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${grandTotal.toStringAsFixed(2)}',
                      style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(color: const Color(0xFFFEE2E2), borderRadius: BorderRadius.circular(4)),
                      child: const Text('UNPAID', style: TextStyle(color: Color(0xFFEF4444), fontSize: 8, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: 0,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                  backgroundColor: Colors.grey.withOpacity(0.2),
                ),
                const SizedBox(height: 6),
                const Text('0% of invoice paid to date', style: TextStyle(color: Colors.grey, fontSize: 10)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMethodTab(String method, IconData icon) {
    final active = _selectedMethod == method;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _selectedMethod = method),
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            border: Border.all(color: active ? const Color(0xFF4F46E5) : Colors.grey.withOpacity(0.3), width: active ? 2 : 1),
            borderRadius: BorderRadius.circular(8),
            color: active ? const Color(0xFFEEF2FF) : Colors.transparent,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: active ? const Color(0xFF4F46E5) : Colors.grey, size: 18),
              const SizedBox(height: 4),
              Text(
                method,
                style: TextStyle(
                  color: active ? const Color(0xFF4F46E5) : Colors.grey,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildChecklistCard(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF4F46E5), // Indigo blue purple card background
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.checklist_rounded, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text('INVOICE CHECKLIST', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 0.5)),
            ],
          ),
          SizedBox(height: 16),
          _ChecklistItem(text: 'Customer profile linked correctly', checked: true),
          _ChecklistItem(text: 'Worker log hours verified', checked: true),
          _ChecklistItem(text: 'Tax certificate validated', checked: false),
          _ChecklistItem(text: 'Digital signature required', checked: false),
        ],
      ),
    );
  }
}

class _ChecklistItem extends StatelessWidget {
  final String text;
  final bool checked;
  const _ChecklistItem({required this.text, required this.checked});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(
            checked ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
            color: checked ? Colors.white : Colors.white.withOpacity(0.4),
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: checked ? Colors.white : Colors.white.withOpacity(0.7),
                fontSize: 12,
                fontWeight: checked ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InvoiceLineItem {
  final String desc;
  final int qty;
  final double rate;
  final double tax;
  final double disc;

  _InvoiceLineItem({
    required this.desc,
    required this.qty,
    required this.rate,
    required this.tax,
    required this.disc,
  });
}
