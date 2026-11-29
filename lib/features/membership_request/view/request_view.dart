import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hisab_kitab/core/common_component/app_scaffold_new.dart';
import 'package:hisab_kitab/core/common_component/common_widget.dart';
import 'package:hisab_kitab/core/design/app_pading.dart';
import 'package:hisab_kitab/features/membership_request/bloc/membership_request_bloc.dart';
import 'package:hisab_kitab/features/membership_request/bloc/membership_request_event.dart';
import 'package:hisab_kitab/features/membership_request/bloc/membership_request_state.dart';
import 'package:hisab_kitab/theme/theme.dart';

class RequestView extends StatelessWidget {
  const RequestView({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(),
      body: BlocConsumer<MembershipRequestBloc, MembershipRequestState>(
        listener: (context, state) {
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error!)),
            );
          }
        },
        builder: (context, state) {
          final isFetchingList = state.isLoading(0) && state.requests.isEmpty;

          return SingleChildScrollView(
            padding:  AppPadding.page(context),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    // IconButton(
                    //   icon: const Icon(Icons.arrow_back),
                    //   onPressed: () {
                    //     if (context.canPop()) {
                    //       context.pop();
                    //     } else {
                    //       context.go(AppRoutes.notifications);
                    //     }
                    //   },
                    // ),
                    // const SizedBox(width: AppSpacing.sm),
                    Text(
                      'Invitation Requests',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                AppCard(
                  child: isFetchingList
                      ? const Padding(
                          padding: EdgeInsets.all(AppSpacing.xl),
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : state.requests.isEmpty
                          ? const Padding(
                              padding: EdgeInsets.all(AppSpacing.xl),
                              child: Center(child: Text('No pending requests')),
                            )
                          : ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: state.requests.length,
                              separatorBuilder: (_, __) => const Divider(height: 24),
                              itemBuilder: (context, index) {
                                final req = state.requests[index];
                                final isRowLoading = state.isLoading(req.requestId);

                                return Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    CircleAvatar(
                                      child: Text(req.senderDisplayName[0].toUpperCase()),
                                    ),
                                    const SizedBox(width: AppSpacing.md),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            req.senderDisplayName,
                                            style: const TextStyle(fontWeight: FontWeight.w600),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            'Status: ${req.status}',
                                            style: Theme.of(context).textTheme.bodySmall,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.md),
                                    if (isRowLoading)
                                      const SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: CircularProgressIndicator(strokeWidth: 2),
                                      )
                                    else ...[
                                      ElevatedButton(
                                        onPressed: () {
                                          context.read<MembershipRequestBloc>().add(
                                                ApproveMembershipRequestEvent(req.requestId),
                                              );
                                        },
                                        child: const Text('Accept'),
                                      ),
                                      const SizedBox(width: AppSpacing.sm),
                                      OutlinedButton(
                                        onPressed: () {
                                          context.read<MembershipRequestBloc>().add(
                                                RejectMembershipRequestEvent(req.requestId),
                                              );
                                        },
                                        child: const Text('Delete'),
                                      ),
                                    ],
                                  ],
                                );
                              },
                            ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
