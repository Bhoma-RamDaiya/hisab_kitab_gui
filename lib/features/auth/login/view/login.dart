import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/core/common_component/app_scaffold_new.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/common_component/responshive_layout.dart';
import 'package:hisab_kitab/core/common_component/app_dialog.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/core/router/routes.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_bloc.dart';
import 'package:hisab_kitab/features/auth/bloc/auth_event.dart';
import 'package:hisab_kitab/features/auth/login/bloc/login_bloc.dart';
import 'package:hisab_kitab/features/auth/login/bloc/login_state.dart';
import 'package:hisab_kitab/theme/theme.dart';

import '../bloc/login_event.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  void _submitLogin(BuildContext context) {
    if (formKey.currentState?.validate() ?? false) {
      context.read<LoginBloc>().add(
        LoginRequested(
          _emailController.text.trim(),
          _passwordController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      // backgroundColor: AppColors.scaffoldBg,
      body: BlocListener<LoginBloc, LoginState>(
        listener: (context, state) {
          if (state.isSuccess && state.session != null) {
            context.read<AuthBloc>().add(UserLoggedIn(state.session!));
          }
          if (state.errorMessage != null) {
            // Show custom premium error dialog
            AppDialog.show(
              context,
              title: 'Login Failed',
              message: state.errorMessage!,
              type: AppDialogType.error,
              confirmText: 'Dismiss',
              onConfirm: () {
                context.read<LoginBloc>().add(ClearLoginError());
              },
            );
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

  Widget buildleftPanel(BuildContext context) {
    return LeftPanel(
      quote: 'Manage your workspace\nwith precision & style.',
      subtext: 'Track clients, orders, and performance\nall from one place.',
      stats: const [
        StatItem(number: '512', label: 'Clients'),
        StatItem(number: '\$7.7k', label: 'Sales'),
        StatItem(number: '256%', label: 'Growth'),
      ],
    );
  }

  Widget buildRightPanel(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      color: Theme.of(context).canvasColor,
      padding: AppPadding.page(context),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: AppCard(

            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Badges
                Row(
                  children: [
                    AppBadge(
                      label: 'Admin Panel',
                      color: AppColors.primaryLight,
                      textColor: AppColors.primary,
                    ),
                    const SizedBox(width: 8),
                    AppBadge(
                      label: 'v2.0',
                      color: AppColors.successLight,
                      textColor: AppColors.success,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Welcome back',
                  style: AppTextStyles.pageTitle.copyWith(
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Sign in to your account to continue',
                  style: AppTextStyles.statLabel.copyWith(
                    color: isDark ? Colors.white54 : AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  'Log in to HisabKitab',
                  style: AppTextStyles.sectionTitle.copyWith(
                    color: isDark ? Colors.white : AppColors.textPrimary,
                  ),
                ),

                const SizedBox(height: 20),
                Form(
                  key: formKey,
                  child: Column(
                    children: [
                      AppTextFieldFormWidget(
                        hint: 'Email or phone no or user name',
                        controller: _emailController,
                        prefixIcon: const Icon(Icons.account_circle),
                        // keyboardType: TextInputType.emailAddress,
                        isValidator: true,
                        validationMessage: 'Please enter your username or email',
                        textInputAction: TextInputAction.next,
                      ),
                      const SizedBox(height: 16),
                      BlocBuilder<LoginBloc, LoginState>(
                        builder: (BuildContext context, state) {
                          return AppTextFieldFormWidget(
                            hint: 'password',
                            controller: _passwordController,
                            showPasswordType: true,
                            prefixIcon: const Icon(Icons.lock_outline_rounded),
                            isValidator: true,
                            validationMessage: 'Please enter your password',
                            textInputAction: TextInputAction.done,
                           onSubmitted: (_) => _submitLogin(context),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: Text(
                      'Forgot password?',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: isDark ? AppColors.primaryAccent : AppColors.primary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 4),

                // Primary CTA
                BlocBuilder<LoginBloc, LoginState>(
                  builder: (BuildContext context, state) {
                    return SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: state.isLoading
                            ? null
                            : () => _submitLogin(context),
                        child: state.isLoading
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : const Text('Sign in'),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 24),

                Center(
                  child: RichText(
                    text: TextSpan(
                      style: AppTextStyles.bodySmall.copyWith(
                        color: isDark ? Colors.white70 : AppColors.textSecondary,
                      ),
                      children: [
                        const TextSpan(text: "Don't have an account? "),
                        WidgetSpan(
                          child: InkWell(
                            onTap: () {
                              print(
                                'Before push => ${GoRouterState.of(context).matchedLocation}',
                              );
                              context.push(AppRoutes.signup);
                            },
                            child: Text(
                              'Sign up',
                              style: AppTextStyles.bodySmall.copyWith(
                                color: isDark ? AppColors.primaryAccent : AppColors.primary,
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
    );
  }

  Widget buildMobileView(BuildContext context) {
    return buildRightPanel(context);
  }

  Widget buildWebView(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 13, child: buildleftPanel(context)),

        // ── RIGHT PANEL — FORM ──────────────────────────────────
        Expanded(flex: 8, child: buildRightPanel(context)),
      ],
    );
  }
}
