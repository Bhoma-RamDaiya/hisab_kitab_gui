import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';
import 'package:hisab_kitab/core/common_component/app_date_picker.dart';
import 'package:hisab_kitab/core/common_component/app_scaffold_new.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/custom_app_dropdown.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/features/billing/bloc/billing_bloc.dart';
import 'package:hisab_kitab/features/billing/bloc/billing_event.dart';
import 'package:hisab_kitab/features/billing/bloc/billing_state.dart';
import 'package:hisab_kitab/features/billing/model/invoice_model.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:trina_grid/trina_grid.dart';

class BillingView extends StatefulWidget {
  const BillingView({super.key});

  @override
  State<BillingView> createState() => _BillingViewState();
}

class _BillingViewState extends State<BillingView> {
  String _selectedMethod = 'BANK';

  TrinaGridStateManager? _gridStateManager;
  late final List<TrinaColumn> _gridColumns;

  @override
  void initState() {
    super.initState();
    _gridColumns = _buildGridColumns();
  }

  List<TrinaColumn> _buildGridColumns() {
    return [
      TrinaColumn(
        title: 'id',
        field: 'id',
        type: TrinaColumnType.text(),
        enableEditingMode: false,
        hide: true,
        backgroundColor: Colors.blue,
        enableColumnDrag: false,
        frozen: TrinaColumnFrozen.end
      ),
      TrinaColumn(
        title: 'DESCRIPTION',
        field: 'desc',
        type: TrinaColumnType.text(),
        enableEditingMode: true,
        width: 220,
          backgroundColor: Colors.blue,
          enableColumnDrag: false,
          // frozen: TrinaColumnFrozen.end
        enableDropToResize: false,
        enableRowDrag: false,
      ),
      TrinaColumn(
        title: 'QTY',
        field: 'qty',
        type: TrinaColumnType.number(),
        enableEditingMode: true,
        textAlign: TrinaColumnTextAlign.center,
          backgroundColor: Colors.blue
      ),
      TrinaColumn(
        title: 'RATE',
        field: 'rate',
        type: TrinaColumnType.number(),
        enableEditingMode: true,
        textAlign: TrinaColumnTextAlign.center,
          backgroundColor: Colors.blue
      ),
      TrinaColumn(
        title: '',
        field: 'remove',
        type: TrinaColumnType.text(),
        enableEditingMode: false,
        width: 50,
        renderer: (ctx) {
          return IconButton(
            icon: const Icon(Icons.close, size: 16, color: Colors.grey),
            onPressed: () {
              final itemId = ctx.row.cells['id']!.value as int;
              context.read<BillingBloc>().add(RemoveItem(itemId));
            },
          );
        },
          backgroundColor: Colors.blue
      ),
    ];
  }

  List<TrinaRow> _buildGridRows(List<InvoiceModel> items) {
    return items.map((item) {
      return TrinaRow(
        cells: {
          'id': TrinaCell(value: item.id),
          'desc': TrinaCell(value: item.productName),
          'qty': TrinaCell(value: item.qty),
          'rate': TrinaCell(value: item.rate),
          'remove': TrinaCell(value: ''),
        },
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = context.appColors;

    return AppScaffold(
      appBar: AppBar(),
      body: BlocConsumer<BillingBloc, BillingState>(
        listenWhen: (previous, current) => previous.items != current.items,
        listener: (context, state) {
          final manager = _gridStateManager;
          if (manager == null) return;
          manager.removeAllRows(notify: false);
          manager.appendRows(_buildGridRows(state.items));
          manager.notifyListeners();
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: AppPadding.page(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('Billing', style: TextStyle(color: Colors.grey, fontSize: 13)),
                    Icon(Icons.chevron_right, size: 14, color: Colors.grey.withValues(alpha: 0.5)),
                    const Text('Create New Bill', style: TextStyle(color: Colors.grey, fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Generate Invoice',
                      style: AppTextStyles.pageTitle.copyWith(color: colors.textPrimary),
                    ),
                    Row(
                      children: [
                        AppAnimatedButton(
                          onTap: () {},
                          isPrimaryButton: false,
                          side: BorderSide(color: colors.border),
                          icon: Icons.print_outlined,
                          text: 'Print',
                        ),
                        const SizedBox(width: 8),
                        AppAnimatedButton(onTap: () {}, icon: Icons.visibility_outlined, text: 'Preview'),
                        const SizedBox(width: 8),
                        AppAnimatedButton(
                          onTap: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Invoice saved successfully!')),
                            );
                          },
                          icon: Icons.save_rounded,
                          text: 'Save Invoice',
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    Text('Select old Customer :', style: theme.textTheme.headlineSmall),
                    const SizedBox(width: AppSpacing.lg),
                    AppSearchDropdown(
                      hintText: 'Select  Customer ',
                      items: const [
                        DropDownResponse(value: 1, text: 'Old Customer 1'),
                        DropDownResponse(value: 2, text: 'Old Customer 2'),
                        DropDownResponse(value: 3, text: 'Old Customer 3'),
                        DropDownResponse(value: 4, text: 'Old Customer 4'),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(children: [_buildInvoiceFormCard(context, colors, theme, state)]),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      flex: 1,
                      child: Column(
                        children: [
                          _buildPaymentConfigCard(context, colors, state),
                          const SizedBox(height: AppSpacing.lg),
                          _buildChecklistCard(context, colors),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInvoiceFormCard(
      BuildContext context,
      AppThemeColors colors,
      ThemeData theme,
      BillingState state,
      ) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colors.cardSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: LabelCustomWidget(
                  isMobileView: true,
                  label: 'Billing Person name',
                  widget: AppTextFieldFormWidget(),
                ),
              ),
              AppSpacing.md.width,
              Expanded(
                child: LabelCustomWidget(
                  isMobileView: true,
                  label: 'Billing Date',
                  widget: SizedBox(
                    width: 350,
                    child: AppDatePicker(
                      onPressed: () async {
                        final pickedDate = await AppDatePickerHelper.pickDate(context);
                        if (pickedDate != null) {
                          context.read<BillingBloc>().add(BillingDateChanged(pickedDate));
                        }
                      },
                      text: state.billingDate == null
                          ? 'select Date'
                          : '${state.billingDate!.day}-${state.billingDate!.month}-${state.billingDate!.year}',
                    ),
                  ),
                ),
              ),
            ],
          ),
          AppSpacing.md.height,
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LabelCustomWidget(
                      isMobileView: true,
                      label: 'Select product',
                      widget: AppSearchDropdown(
                        hintText: 'Select Customer',
                        selectedItem: state.selectedProduct,
                        items: const [
                          DropDownResponse(text: 'Item 1', value: 4),
                          DropDownResponse(text: 'Item 2', value: 1),
                          DropDownResponse(text: 'Item 3', value: 2),
                          DropDownResponse(text: 'Item 4', value: 3),
                        ],
                        onChanged: (product) =>
                            context.read<BillingBloc>().add(SelectedProductChanged(product)),
                      ),
                    ),
                  ],
                ),
              ),
              AppSpacing.md.width,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LabelCustomWidget(
                      isMobileView: true,
                      label: 'Qty',
                      widget: AppTextFieldFormWidget(
                        keyboardType: TextInputType.number,
                        onChanged: (val) => context.read<BillingBloc>().add(FormQtyChanged(val)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (state.formError != null) ...[
            const SizedBox(height: 8),
            Text(state.formError!, style: const TextStyle(color: Colors.red, fontSize: 12)),
          ],
          AppSpacing.md.height,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              AppAnimatedButton(
                onTap: () => context.read<BillingBloc>().add(const AddItemRequested()),
                text: 'Add Item',
              ),
            ],
          ),
          AppSpacing.md.height,
          const Divider(),
          const SizedBox(height: 24),
          const Text(
            'LINE ITEMS',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey),
          ),
          AppSpacing.md.height,
          _buildLineItemsGrid(state),
          const SizedBox(height: 24),
          const Divider(),
          const SizedBox(height: 24),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'NOTES / TERMS',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: Colors.grey),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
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
                    _buildPricingRow('Subtotal', '\$${state.subtotal.toStringAsFixed(2)}'),
                    _buildPricingRow('Tax Total (18%)', '\$${state.totalTax.toStringAsFixed(2)}'),
                    _buildPricingRow(
                      'Discount',
                      '-\$${state.totalDiscount.toStringAsFixed(2)}',
                      valueColor: Colors.red,
                    ),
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
                            Text(
                              'USD CURRENCY',
                              style: TextStyle(color: Colors.grey, fontSize: 9, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                        Text(
                          '\$${state.grandTotal.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF4F46E5),
                            fontSize: 24,
                          ),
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

  Widget _buildLineItemsGrid(BillingState state) {
    return SizedBox(
      height: state.items.length*50+50,
      child:state.items.isNotEmpty? TrinaGrid(
        configuration: TrinaGridConfiguration(
          style: TrinaGridStyleConfig(
            // Header row
            filterHeaderColor: Colors.blue,
            columnTextStyle: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 11,
              color: AppColors.textSecondary, // adjust to your actual AppThemeColors field name
            ),
            // Grid body
            // gridBackgroundColor: Colors.white,
            borderColor: AppColors.border,
            gridBorderColor: AppColors.border,

            // Selected cell
            activatedColor: const Color(0xFFEEF2FF),
            activatedBorderColor: const Color(0xFF4F46E5),

            // Row text
            cellTextStyle: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.textPrimary, // adjust to your actual field name
            ),
          ),
        ),
        columns: _gridColumns,
        rows: _buildGridRows(state.items),
        onLoaded: (event) {
          _gridStateManager = event.stateManager;
        },
        onChanged: (event) {
          final itemId = event.row.cells['id']!.value as int;
          context.read<BillingBloc>().add(
            UpdateItemField(
              itemId: itemId,
              field: event.column.field,
              value: event.value.toString(),
            ),
          );
        },
      ):SizedBox.shrink(),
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

  Widget _buildPaymentConfigCard(BuildContext context, AppThemeColors colors, BillingState state) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.cardSurface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Payment Configuration', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          const Text(
            'PAYMENT METHOD',
            style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold),
          ),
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
          const Text('DUE DATE', style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.warning,
              border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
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
          const Text(
            'DUE AMOUNT',
            style: TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF9FAFB),
              border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '\$${state.grandTotal.toStringAsFixed(2)}',
                      style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEE2E2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'UNPAID',
                        style: TextStyle(color: Color(0xFFEF4444), fontSize: 8, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                LinearProgressIndicator(
                  value: 0,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                  backgroundColor: Colors.grey.withValues(alpha: 0.2),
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
            border: Border.all(
              color: active ? const Color(0xFF4F46E5) : Colors.grey.withValues(alpha: 0.3),
              width: active ? 2 : 1,
            ),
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

  Widget _buildChecklistCard(BuildContext context, AppThemeColors colors) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: const Color(0xFF4F46E5), borderRadius: BorderRadius.circular(12)),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.checklist_rounded, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text(
                'INVOICE CHECKLIST',
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13, letterSpacing: 0.5),
              ),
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
            color: checked ? Colors.white : Colors.white.withValues(alpha: 0.4),
            size: 18,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: checked ? Colors.white : Colors.white.withValues(alpha: 0.7),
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