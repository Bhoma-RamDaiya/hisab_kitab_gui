import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/core/common_component/app_date_picker.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/responshive_layout.dart';
import 'package:hisab_kitab/core/constants/drop_down_items.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_event.dart';
import 'package:hisab_kitab/features/auth/login/bloc/login_bloc.dart';
import 'package:hisab_kitab/features/auth/login/bloc/login_event.dart';
import 'package:hisab_kitab/features/auth/login/bloc/login_state.dart';
import 'package:hisab_kitab/model/dropdownresponse.dart';
import 'package:hisab_kitab/theme/theme.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final dobController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final router = GoRouter.of(context);

    print('location = ${router.routeInformationProvider.value.uri}');
    return Scaffold(
      backgroundColor: AppColors.scaffoldBg,
      body: BlocListener<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state.isSuccess&& state.session!=null) {
            context.read<AuthBloc>().add(UserLoggedIn(state.session!));
          }
        },
        child: ResponsiveLayout(
          mobile: buildMobileView(context),
          tablet: buildMobileView(context),
          desktop: buildWebView(context),
        ),
      ),
    );
  }

  buildLeftPanel(BuildContext context) {
    return LeftPanel(
      quote: 'Join thousands of\nbusinesses already growing.',
      subtext:
          'Set up in minutes. No credit card needed.\nEverything you need, right here.',
      stats: const [
        StatItem(number: '10k+', label: 'Users'),
        StatItem(number: '99.9%', label: 'Uptime'),
      ],
    );
  }

  buildRightPanel(BuildContext context) {
    return Container(
      color: AppColors.cardBg,
      padding: AppPadding.page(context),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: AppCard(
            child: SingleChildScrollView(
              child: Form(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Get started on Hisabkitab',
                      style: AppTextStyles.pageTitle,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "Create an account to connect with your colleagues , and friends make and update your day to day hisab kitab ",
                      style: AppTextStyles.statLabel,
                    ),
                    const SizedBox(height: 28),

                    // First + Last name row
                    Row(
                      children: [
                        Expanded(
                          child: AppTextFieldFormWidget(
                            // label: 'First name',
                            hint: 'First name',
                            controller: _firstNameController,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: AppTextFieldFormWidget(
                            // label: 'Last name',
                            hint: 'Last name',
                            controller: _lastNameController,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Email
                    AppTextFieldFormWidget(
                      // label: 'Mobile number or email address',
                      hint: 'Mobile number or email Id',
                      controller: _emailController,
                      // prefixIcon: Icons.mail_outline_rounded,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    BlocBuilder<LoginBloc, LoginState>(
                      builder: (BuildContext context, state) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Date of birth ?',
                              style: AppTextStyles.sectionTitle,
                            ),
                            const SizedBox(height: 5),
                            AppDatePicker(
                              onPressed: () async {
                               final pickedDate= await AppDatePickerHelper.pickDate(context);
                               if(pickedDate!=null){
                                 context.read<LoginBloc>().add(
                                   OnDateOfBirthChange(
                                     pickedDate,
                                   ),
                                 );
                               }
                              },
                              text: state.dateOfBirth != null
                                  ? AppDateFormatter.ddMMMyyyy(state.dateOfBirth!)
                                  : 'Select Date Of Birth',
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    BlocBuilder<LoginBloc, LoginState>(
                      builder: (BuildContext context, state) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Gender ?', style: AppTextStyles.sectionTitle),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                Expanded(
                                  child: AppDropdownCustom<DropDownResponse>(
                                    // label: "Category",
                                    hintText: "Select Category",

                                    items: AppDropdownItems.genderList,

                                    selectedItem: state.selectedGender,

                                    itemLabel: (item) => item.text ?? '',

                                    onChanged: (value) {
                                      context.read<LoginBloc>().add(
                                        OnGenderChange(value),
                                      );
                                    },

                                    isValidator: true,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 20),
                    // Password row
                    BlocBuilder<LoginBloc, LoginState>(
                      builder: (BuildContext context, state) {
                        return Row(
                          children: [
                            Expanded(
                              child: AppTextFieldFormWidget(
                                // label: 'Password',
                                hint: 'Password',
                                controller: _passwordController,
                                prefixIcon: Icon(Icons.lock_outline_rounded),
                                showPasswordType: true,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: AppTextFieldFormWidget(
                                hint: 'Confirm password',
                                controller: _confirmController,
                                prefixIcon: Icon(Icons.lock_outline_rounded),
                                showPasswordType: true,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 24),

                    // CTA
                    BlocBuilder<LoginBloc, LoginState>(
                      builder: (BuildContext context, state) {
                        return SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              context.read<LoginBloc>().add(
                                SignupRequest(
                                  _firstNameController.text.trim(),
                                  _lastNameController.text.trim(),
                                  _emailController.text.trim(),
                                  _passwordController.text,
                                  state.selectedGender,
                                  state.dateOfBirth,
                                ),
                              );
                            },
                            child: const Text('Create account'),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 14),

                    // Terms
                    Center(
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: AppTextStyles.bodySmall,
                          children: [
                            const TextSpan(
                              text: 'By signing up, you agree to our ',
                            ),
                            TextSpan(
                              text: 'Terms of Service',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                            const TextSpan(text: ' and '),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text(
                      GoRouterState.of(context).matchedLocation,
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: RichText(
                        text: TextSpan(
                          style: AppTextStyles.bodySmall,
                          children: [
                            const TextSpan(text: 'Already have an account? '),
                            WidgetSpan(
                              child: InkWell(
                                onTap: () {
                                  context.pop();
                                },
                                child: Text(
                                  'Sign in',
                                  style: AppTextStyles.bodySmall.copyWith(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget buildMobileView(BuildContext context) {
    return buildRightPanel(context);
  }

  Widget buildWebView(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 13, child: buildLeftPanel(context)),
        Expanded(flex: 8, child: buildRightPanel(context)),
      ],
    );
  }
}
