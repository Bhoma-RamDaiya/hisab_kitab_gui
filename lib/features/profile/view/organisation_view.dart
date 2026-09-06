import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/core/common_component/app_animated_button.dart';
import 'package:hisab_kitab/core/common_component/app_scaffold_new.dart';
import 'package:hisab_kitab/core/common_component/app_utility/app_validators.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/custom_app_dropdown.dart';
import 'package:hisab_kitab/core/common_component/device_type.dart';
import 'package:hisab_kitab/core/di/injector.dart';
import 'package:hisab_kitab/features/location/bloc/location_bloc.dart';
import 'package:hisab_kitab/features/location/bloc/location_event.dart';
import 'package:hisab_kitab/features/location/bloc/location_state.dart';
import 'package:hisab_kitab/features/profile/bloc/profile_bloc.dart';
import 'package:hisab_kitab/features/profile/bloc/profile_event.dart';
import 'package:hisab_kitab/features/profile/bloc/profile_state.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';
import 'package:hisab_kitab/theme/theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:collection/collection.dart';

class OrganisationView extends StatefulWidget {
  OrganisationView({super.key});

  @override
  State<OrganisationView> createState() => _OrganisationViewState();
}

class _OrganisationViewState extends State<OrganisationView> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  OrganizationResponse? selectedOrg;
  final TextEditingController orgNameController = TextEditingController();
  final TextEditingController panNumController = TextEditingController();
  final TextEditingController gstController = TextEditingController();
  final TextEditingController registrationNumController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mobileNumController = TextEditingController();
  final TextEditingController altMobileController = TextEditingController();
  final TextEditingController landlineController = TextEditingController();
  final TextEditingController websiteController = TextEditingController();
  final TextEditingController supportEmailController = TextEditingController();
  final TextEditingController addrLine1Controller = TextEditingController();
  final TextEditingController addrLine2Controller = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();
  late final LocationBloc _locationBloc;
  @override
  void initState() {
    super.initState();
    // Read selected organization if coming from profile list
    selectedOrg = context.read<ProfileBloc>().state.selectedOrganization;
    if (selectedOrg != null) {
      orgNameController.text = selectedOrg!.organizationName ?? '';
      mobileNumController.text = selectedOrg!.mobileNumber ?? '';
    }

    _locationBloc = getIt<LocationBloc>();
    _locationBloc.add(CountryEvent()); //
  }

  void stopEditing() {
     context.pop();
  }
  @override
  void dispose() {
    orgNameController.dispose();
    panNumController.dispose();
    gstController.dispose();
    registrationNumController.dispose();
    emailController.dispose();
    mobileNumController.dispose();
    altMobileController.dispose();
    landlineController.dispose();
    websiteController.dispose();
    supportEmailController.dispose();
    addrLine1Controller.dispose();
    addrLine2Controller.dispose();
    cityController.dispose();
    pinCodeController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    bool isMobileView = DeviceType.isMobile(context);
    
    return BlocProvider.value(
      value: _locationBloc,
        // ..add(ClearStates()),
      child: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (!state.isLoading && state.error != null) {
             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.error!)));
          }
        },
        builder: (context, state) {
          return AppScaffold(
            appBar: AppBar(
              title: Text(selectedOrg != null ? 'Edit Organization' : 'Add Organization', style: theme.textTheme.titleMedium,),
              actions: [
                AppAnimatedButton(
                  onTap: () {
                    if (selectedOrg != null) {
                      final updatedOrg = selectedOrg!.copyWith(
                        organizationName: orgNameController.text,
                        mobileNumber: mobileNumController.text,
                      );
                      context.read<ProfileBloc>().add(UpdateOrganizationEvent(updatedOrg));
                      stopEditing();
                    } else {
                      if (formKey.currentState?.validate() ?? false)  {
                        context.read<ProfileBloc>().add(AddOrganizationEvent(
                            OrganizationRegistration(
                              organizationName: orgNameController.text,
                              ownerName: 'Ram Dahiya',
                              aadhaarNumber: panNumController.text,
                              panNumber: panNumController.text,
                              address: '${addrLine1Controller
                                  .text} ${addrLine2Controller.text} ',
                              gstNumber: gstController.text,
                              mobileNumber: mobileNumController.text,
                              city: cityController.text,
                              alterMobileNumber: altMobileController.text,
                              alterEmail: supportEmailController.text,
                              stateId: state.selectedState?.value,
                              countryId: state.selectedCountry?.value,
                              email : emailController.text,
                            )
                        ));
                        stopEditing();
                      }
                    }
                  },
                  text: 'Save Changes',
                ),
                AppSpacing.sm.width,
                AppAnimatedButton(
                  onTap: stopEditing,
                  text: 'Cancel',
                  isPrimaryButton: false,
                ),
                AppSpacing.lg.width
              ],
            ),
            scaffoldKey: _scaffoldKey,
            body: _buildEditForm(context, isMobileView),
          );
        }
      ),
    );
  }

  Widget _buildEditForm(BuildContext context, bool isMobileView) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            buildOverviewSection(context, isMobileView),
            AppSpacing.lg.height,
            buildContactSection(context, isMobileView),
            AppSpacing.lg.height,
            buildAddressSection(context, isMobileView),
            // As of now not needed will think in future
            // AppSpacing.lg.height,
            // buildBusinessSection(context, isMobileView),
          ],
        ),
      ),
    );
  }

  Widget buildOverviewSection(BuildContext context, bool isMobileView) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            icon: Icons.apartment,
            iconColor: context.appColors.primaryAction,
            iconBg: context.appColors.primaryAction.withValues(alpha: 0.12),
            title: 'Organization Overview',
            description: 'Enter the basic information about your organization',
          ),
          AppSpacing.lg.height,
          ResponsiveFieldGrid(
            desktopColumns: 2,
            children: [
              buildOrgNameField(context, isMobileView),
              // commented currenty will think in future
              // buildOrgTypeField(context, isMobileView),
              buildGstField(context, isMobileView),
              buildPanNumField(context, isMobileView),
            ],
          ),
          // AppSpacing.md.height,
          // ResponsiveFieldGrid(
          //   desktopColumns: 4,
          //   children: [
          //
          //
          //     buildRegistrationNumField(context, isMobileView),
          //     buildStatusField(context, isMobileView),
          //   ],
          // ),
        ],
      ),
    );
  }

  Widget buildContactSection(BuildContext context, bool isMobileView) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            icon: Icons.phone,
            iconColor: AppColors.success,
            iconBg: AppColors.success.withValues(alpha: 0.12),
            title: 'Contact Information',
            description: 'Enter the contact details of your organization',
          ),
          AppSpacing.lg.height,
          ResponsiveFieldGrid(
            desktopColumns: 3,
            children: [
              buildEmailField(context, isMobileView),
              buildMobileNumField(context, isMobileView),
              buildAltMobileField(context, isMobileView),
            ],
          ),
          AppSpacing.md.height,
          ResponsiveFieldGrid(
            desktopColumns: 3,
            children: [
              //not needed as of now and in future as well
              // buildLandlineField(context, isMobileView),
              buildWebsiteField(context, isMobileView),
              buildSupportEmailField(context, isMobileView),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildAddressSection(BuildContext context, bool isMobileView) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            icon: Icons.location_on,
            iconColor: AppColors.warning,
            iconBg: AppColors.warning.withValues(alpha: 0.12),
            title: 'Address Information',
            description: 'Enter the address details of your organization',
          ),
          AppSpacing.lg.height,
          ResponsiveFieldGrid(
            desktopColumns: 2,
            children: [
              buildAddrLine1Field(context, isMobileView),
              buildAddrLine2Field(context, isMobileView),
            ],
          ),
          AppSpacing.md.height,
          ResponsiveFieldGrid(
            desktopColumns: 4,
            children: [
              buildCityField(context, isMobileView),
              buildStateField(context, isMobileView),
              buildCountryField(context, isMobileView),
              buildPinCodeField(context, isMobileView),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildBusinessSection(BuildContext context, bool isMobileView) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            icon: Icons.work,
            iconColor: context.appColors.primaryAction,
            iconBg: context.appColors.primaryAction.withValues(alpha: 0.12),
            title: 'Business Information',
            description: 'Enter additional business details',
          ),
          AppSpacing.lg.height,
          ResponsiveFieldGrid(
            desktopColumns: 3,
            children: [
              buildCurrencyField(context, isMobileView),
              buildFinancialYearField(context, isMobileView),
              buildTimeZoneField(context, isMobileView),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildOrgNameField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Organization Name',
      widget: AppTextFieldFormWidget(
        controller: orgNameController,
        isValidator: true,
      ),
    );
  }

  Widget buildGstField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'GST Number',
      widget: AppTextFieldFormWidget(
        controller: gstController,
        isValidator: true,
        customValidator:(value) =>AppValidators.gst(value),
      ),
    );
  }

  Widget buildPanNumField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'PAN Number',
      widget: AppTextFieldFormWidget(
        controller: panNumController,
        isValidator: true,
        customValidator:(value) =>AppValidators.pan(value),
      ),
    );
  }

  Widget buildRegistrationNumField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Registration Number',
      widget: AppTextFieldFormWidget(
        controller: registrationNumController,
        isValidator: false,
      ),
    );
  }

  Widget buildEmailField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Email Address',
      widget: AppTextFieldFormWidget(
        controller: emailController,
        isValidator: true,
        customValidator:(value) =>AppValidators.email(value),
      ),
    );
  }

  Widget buildMobileNumField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Mobile Number',
      widget: AppTextFieldFormWidget(
        controller: mobileNumController,
        isValidator: true,
        customValidator:(value) =>AppValidators.phone(value),
      ),
    );
  }

  Widget buildAltMobileField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Alternate Mobile',
      widget: AppTextFieldFormWidget(
        controller: altMobileController,
        isValidator: false,
        customValidator:(value) =>AppValidators.phone(value),
      ),
    );
  }

  Widget buildLandlineField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Landline Number',
      widget: AppTextFieldFormWidget(
        controller: landlineController,
        isValidator: false,
      ),
    );
  }

  Widget buildWebsiteField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Website',
      widget: AppTextFieldFormWidget(
        controller: websiteController,
        isValidator: false,
        customValidator:(value) =>AppValidators.websiteOptional(value),
      ),
    );
  }

  Widget buildSupportEmailField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Alternate Email',
      widget: AppTextFieldFormWidget(
        controller: supportEmailController,
        isValidator: false,
      ),
    );
  }

  Widget buildAddrLine1Field(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Address Line 1',
      widget: AppTextFieldFormWidget(
        controller: addrLine1Controller,
        isValidator: true,
      ),
    );
  }

  Widget buildAddrLine2Field(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Address Line 2',
      widget: AppTextFieldFormWidget(
        controller: addrLine2Controller,
        isValidator: false,
      ),
    );
  }

  Widget buildOrgTypeField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Organization Type',
      widget:  AppSearchDropdown(
          hintText: 'Select organization type',
          items: [],
          selectedItem: DropDownResponse(),
          isValidator: true,
          onChanged: (item) {},
        ),
    );
  }

  Widget buildStatusField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Status',
      widget:  AppSearchDropdown(
          hintText: 'Select status',
          items: [],
          selectedItem: DropDownResponse(),
          isValidator: true,
          onChanged: (item) {},
        ),
    );
  }

  Widget buildStateField(BuildContext context, bool isMobileView) {
    return BlocBuilder<LocationBloc,LocationState>(
      builder: (context , locationState) {
        return LabelCustomWidget(
          isMobileView: isMobileView,
          label: 'State',
          widget: AppSearchDropdown(
              hintText: 'Select state',
              items: locationState.states,
              selectedItem: context.watch<ProfileBloc>().state.selectedState,
              isValidator: true,
              onChanged: (value){
                final selectedState = locationState.states.firstWhereOrNull((e)=>e.value== value?.value);
                context.read<ProfileBloc>().add(OnStateChanged(selectedState));
              },
            ),
        );
      }
    );
  }

  Widget buildCityField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'City',
      widget: AppTextFieldFormWidget(
        controller: cityController,
        isValidator: true,
      ),
    );
  }

  Widget buildPinCodeField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'PinCode',
      widget: AppTextFieldFormWidget(
        controller: pinCodeController,
        isValidator: true,
      ),
    );
  }

  Widget buildCountryField(BuildContext context, bool isMobileView) {
    return BlocBuilder<LocationBloc, LocationState>(
        builder: (context, locationState) {
        return LabelCustomWidget(
          isMobileView: isMobileView,
          label: 'Country',
          widget:  AppSearchDropdown(
              hintText: 'Select country',
              items: locationState.countries,
              selectedItem: context.watch<ProfileBloc>().state.selectedCountry,
              isValidator: true,
              onChanged: (value) {
                final selectedCountry = locationState.countries
                    .firstWhereOrNull((s) => s.value == value?.value);
                if(selectedCountry != null){
                  context.read<LocationBloc>().add(
                      StateEvent(selectedCountry.value));
                }
                context.read<ProfileBloc>().add(OnCountryChanged(selectedCountry));
              },
            ),
        );
      }
    );
  }

  Widget buildCurrencyField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Currency',
      widget:  AppSearchDropdown(
          hintText: 'Select currency',
          items: [],
          selectedItem: DropDownResponse(),
          isValidator: true,
          onChanged: (item) {},
        ),
    );
  }

  Widget buildFinancialYearField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Financial Year',
      widget: AppSearchDropdown(
          hintText: 'Select financial year',
          items: [],
          selectedItem: DropDownResponse(),
          isValidator: true,
          onChanged: (item) {},
        ),
    );
  }

  Widget buildTimeZoneField(BuildContext context, bool isMobileView) {
    return LabelCustomWidget(
      isMobileView: isMobileView,
      label: 'Time Zone',
      widget: AppSearchDropdown(
          hintText: 'Select time zone',
          items: [],
          selectedItem: DropDownResponse(),
          isValidator: true,
          onChanged: (item) {},
        ),
    );
  }
}

class OrganizationViewWidget extends StatelessWidget {
  const OrganizationViewWidget({super.key});
  @override
  Widget build(BuildContext context) {
    throw UnimplementedError();
  }
}