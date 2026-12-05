import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';
import 'package:hisab_kitab/core/common_component/app_checkbox.dart';
import 'package:hisab_kitab/core/common_component/app_dialog.dart';
import 'package:hisab_kitab/core/common_component/app_outlined_button.dart';
import 'package:hisab_kitab/core/common_component/app_outlined_button.dart';
import 'package:hisab_kitab/core/common_component/app_switch.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/features/organization/bloc/organization_bloc.dart';
import 'package:hisab_kitab/features/product/bloc/product_bloc.dart';
import 'package:hisab_kitab/features/product/bloc/product_event.dart';
import 'package:hisab_kitab/features/product/bloc/product_state.dart';
import 'package:hisab_kitab/theme/theme.dart';

class ProductDialog {
  ProductDialog._();

  static Future<void> show(BuildContext context) {
    final productBloc = context.read<ProductBloc>();
    final orgId =
        context.read<OrganizationBloc>().state.activeOrganization?.id ?? 0;

    productBloc.add(const ResetProductFormEvent());
    productBloc.add(GetMeasurementsEvent(orgId));

    return AppDialog.show<void>(
      context,
      title: 'Add Product',
      size: AppDialogSize.small,
      content: BlocProvider.value(
        value: productBloc,
        child: _ProductDialogBody(organizationId: orgId),
      ),
      footer: BlocProvider.value(
        value: productBloc,
        child: const _ProductDialogFooter(),
      ),
    );
  }
}

class _ProductDialogBody extends StatelessWidget {
  final int organizationId;
  final TextEditingController measurementController = TextEditingController();
  final TextEditingController measurementUnitController =
      TextEditingController();

  _ProductDialogBody({required this.organizationId});

  String _measurementLabel(dynamic item) {
    if (item is Map<String, dynamic>) {
      return (item['name'] ??
              item['unit'] ??
              item['title'] ??
              item['label'] ??
              item.toString())
          .toString();
    }
    return item.toString();
  }

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return BlocListener<ProductBloc, ProductState>(
      listenWhen: (previous, current) =>
          !previous.isProductSaved && current.isProductSaved,
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Record saved successfully')),
        );
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted && (ModalRoute.of(context)?.isCurrent ?? false)) {
            Navigator.of(context, rootNavigator: true).pop();
          }
        });
      },
      child: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LabelCustomWidget(
              isMobileView: false,
              label: 'Product Name *',
              widget: AppTextFieldFormWidget(
                hint: 'Enter product name',
                onChanged: (value) {
                  context.read<ProductBloc>().add(ProductNameChanged(value));
                },
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            LabelCustomWidget(
              label: 'Product Description',
              isMobileView: false,
              widget: AppTextFieldFormWidget(
                hint: 'Enter product description',
                maxLines: 3,
                onChanged: (value) {
                  context.read<ProductBloc>().add(
                    ProductDescriptionChanged(value),
                  );
                },
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            const Text(
              'Measurement',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: AppSpacing.xs),
            _buildMeasurementSection(context, state),

            const SizedBox(height: AppSpacing.md),
            ExpansionTile(
              title: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Icon(Icons.add),
                  const SizedBox(width: AppSpacing.sm),
                  Text(
                    'Add Another Measurement',
                    style: theme.textTheme.headlineSmall,
                  ),
                ],
              ),
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    LabelCustomWidget(
                      isMobileView: false,
                      label: 'Measurement',
                      widget: AppTextFieldFormWidget(
                        controller: measurementController,
                        hint: 'Enter measurement name',
                        onChanged: (value) {
                          context.read<ProductBloc>().add(
                            MeasurementNameAndUnitChanged(
                              measurementName: value,
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    LabelCustomWidget(
                      isMobileView: false,
                      label: 'Unit',
                      widget: AppTextFieldFormWidget(
                        controller: measurementUnitController,
                        hint: 'Enter Unit name',
                        onChanged: (value) {
                          context.read<ProductBloc>().add(
                            MeasurementNameAndUnitChanged(unitName: value),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppAnimatedButton(
                      width: 100,
                      isFullWidth: false,
                      text: 'Save',
                      onTap: () {
                        if (measurementUnitController.text.isEmpty ||
                            measurementController.text.isEmpty) {
                        } else {
                          context.read<ProductBloc>().add(
                            SaveNewMeasurement(
                              organizationId,
                              measurementName: measurementController.text,
                              unitName: measurementUnitController.text,
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.md),
            AppSwitch(
              label: 'Active Status',
              value: state.isActive,
              onChanged: (value) {
                context.read<ProductBloc>().add(ProductSwitchChanged(value));
              },
            ),
          ],
        );
      },
      ),
    );
  }

  Widget _buildMeasurementSection(BuildContext context, ProductState state) {
    final theme = context.theme;
    switch (state.measurementStatus) {
      case MeasurementStatus.initial:
      case MeasurementStatus.loading:
        return const Padding(
          padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
          child: Center(child: CircularProgressIndicator()),
        );
      case MeasurementStatus.error:
        return Row(
          children: [
            Expanded(
              child: Text(
                state.measurementError ?? 'Failed to load measurements',
                style: const TextStyle(color: Colors.red, fontSize: 13),
              ),
            ),
            TextButton(
              onPressed: () {
                context.read<ProductBloc>().add(
                  GetMeasurementsEvent(organizationId),
                );
              },
              child: const Text('Retry'),
            ),
          ],
        );
      case MeasurementStatus.success:
        if (state.measurements.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Text(
              'No measurements found',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
          );
        }
        return Column(children: [
          for(final item in state.measurements)
            ListTile(
              title: Row(
                children: [
             const   Icon(Icons.view_comfortable_outlined),
                 const SizedBox(width: AppSpacing.md,),
                  Column(
                    children: [
                      Text(item.name??'', style: theme.textTheme.titleMedium),
                      const SizedBox(width: AppSpacing.md,),
                      Text(item.unit??'', style: theme.textTheme.titleMedium),
                    ],
                  ),


                ],
              ),
              trailing: AppCheckbox(
                value: item.isSelect,
                enabled: item.active ?? false,
                onChanged: (_) {
                  context.read<ProductBloc>().add(
                        AddMeasurementToProduct(item),
                      );
                },
              ),
            )
        ],);
    }
  }
}

class _ProductDialogFooter extends StatelessWidget {
  const _ProductDialogFooter();

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProductBloc, ProductState>(
      listenWhen: (previous, current) =>
          !previous.isProductSaved && current.isProductSaved,
      listener: (context, state) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Record saved successfully')),
        );
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted && (ModalRoute.of(context)?.isCurrent ?? false)) {
            Navigator.of(context, rootNavigator: true).pop();
          }
        });
      },
      child: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
        final canSave = state.productName.trim().isNotEmpty &&
            state.measurements.any((m) => m.isSelect);

        return Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            AppOutlinedButton(
              onTap: () => Navigator.of(context).pop(),
              text: 'Cancel',
            ),
            const SizedBox(width: AppSpacing.md),
            AppOutlinedButton(
              onTap: canSave
                  ? () {
                context.read<ProductBloc>().add(AddProduct());
                    }
                  : null,
              text: 'Save Product',
            ),
          ],
        );
      },
    ));
  }
}
