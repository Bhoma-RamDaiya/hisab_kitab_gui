import 'package:flutter/cupertino.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/device_type.dart';
import 'package:hisab_kitab/theme/theme.dart';

class OrganisationView extends StatelessWidget {
  OrganisationView({super.key});

  final TextEditingController orgNameController = TextEditingController();
  final TextEditingController panNumController = TextEditingController();
  final TextEditingController gstController = TextEditingController();
  final TextEditingController mobileNumController = TextEditingController();
  final TextEditingController addrLineController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    bool isMobileView = DeviceType.isMobile(context);
    return AppCard(child: buildOrgView(context ,isMobileView));
  }
  Widget buildOrgView(BuildContext context, bool isMobileView) {
    if (isMobileView) {
      return Column(
        children: [
          buildOrgNameField(context, true),
          AppSpacing.sm.height,

          buildMobileNumField(context, true),
          AppSpacing.sm.height,

          buildGstField(context, true),
          AppSpacing.sm.height,

          buildPanNumField(context, true),
          AppSpacing.sm.height,

          buildStateField(context, true),
          AppSpacing.sm.height,

          buildCountryField(context, true),
          AppSpacing.sm.height,

          buildPinCodeField(context, true),
          AppSpacing.sm.height,

          buildAddrLineField(context, true),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Row 1
        Row(
          children: [
            Expanded(
              child: buildOrgNameField(context, false),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: buildMobileNumField(context, false),
            ),
          ],
        ),

        AppSpacing.md.height,

        /// Row 2
        Row(
          children: [
            Expanded(
              child: buildGstField(context, false),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: buildPanNumField(context, false),
            ),
          ],
        ),

        AppSpacing.md.height,

        /// Row 3
        Row(
          children: [
            Expanded(
              child: buildStateField(context, false),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: buildCountryField(context, false),
            ),
          ],
        ),

        AppSpacing.md.height,

        /// Row 4
        Row(
          children: [
            Expanded(
              child: buildPinCodeField(context, false),
            ),
            const Spacer(),
          ],
        ),

        AppSpacing.md.height,

        /// Full Width Address
        buildAddrLineField(context, false),
      ],
    );
  }
  buildPanNumField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Pan Number',
      widget: AppTextFieldFormWidget(
        controller: panNumController,
        isValidator: true,
      ),
    );
  }

  buildGstField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Gst Number',
      widget: AppTextFieldFormWidget(
        controller: gstController,
        isValidator: true,
      ),
    );
  }

  buildAddrLineField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Address Line 1',
      widget: AppTextFieldFormWidget(
        controller: addrLineController,
        isValidator: true,
      ),
    );
  }

  buildStateField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'State',
      widget: AppTextFieldFormWidget(
        controller: stateController,
        isValidator: true,
      ),
    );
  }

  buildCountryField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Country',
      widget: AppTextFieldFormWidget(
        controller: countryController,
        isValidator: true,
      ),
    );
  }

  buildPinCodeField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Country',
      widget: AppTextFieldFormWidget(
        controller: pinCodeController,
        isValidator: true,
      ),
    );
  }
  buildMobileNumField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Mobile Number',
      widget: AppTextFieldFormWidget(
        controller: mobileNumController,
        isValidator: true,
      ),
    );
  }

  buildOrgNameField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Organization Name',
      widget: AppTextFieldFormWidget(
        controller: orgNameController,
        isValidator: true,
      ),
    );
  }
}
