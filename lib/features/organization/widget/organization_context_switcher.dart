import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hisab_kitab/features/profile/data/organization_registration.dart';
import 'package:hisab_kitab/theme/theme.dart';

import '../bloc/organization_bloc.dart';
import '../bloc/organization_event.dart';
import '../bloc/organization_global_state.dart';

const _kBrandIndigo = Color(0xFF4F46E5);

/// THE global context switcher — "Personal" vs one of the user's
/// organizations. Place in the sidebar header, below the logo.
/// Renders nothing for a user with zero organizations.
class OrganizationContextSwitcher extends StatelessWidget {
  const OrganizationContextSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final colors = context.appColors;

    return BlocBuilder<OrganizationBloc, OrganizationGlobalState>(
      builder: (context, state) {
        if (!state.hasOrganization) return const SizedBox.shrink();

        final isOrgMode = state.mode == AppMode.organization && state.activeOrganization != null;
        final label =
        isOrgMode ? (state.activeOrganization!.organizationName ?? 'Organization') : 'Personal';
        final initial = label.isNotEmpty ? label[0].toUpperCase() : '?';

        return SizedBox(
          width: double.infinity,
          child: PopupMenuButton<_SwitchTarget>(
            tooltip: 'Switch context',
            offset: const Offset(0, 52),
            elevation: 6,
            color: Theme.of(context).cardColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.md),
              side: BorderSide(color: colors.border),
            ),
            constraints: const BoxConstraints(minWidth: 230, maxWidth: 260),
            padding: EdgeInsets.zero,
            onSelected: (target) {
              if (target.isPersonal) {
                context.read<OrganizationBloc>().add(const SwitchToPersonalModeEvent());
              } else if (target.organization != null) {
                context.read<OrganizationBloc>().add(OrganizationSelectEvent(target.organization!));
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                enabled: false,
                height: 30,
                child: Text(
                  'SWITCH CONTEXT',
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colors.textSecondary,
                    letterSpacing: 0.6,
                    fontWeight: FontWeight.w700,
                    fontSize: 10,
                  ),
                ),
              ),
              PopupMenuItem(
                value: const _SwitchTarget.personal(),
                child: _SwitchRow(
                  icon: Icons.person_rounded,
                  avatarLabel: null,
                  label: 'Personal',
                  selected: state.mode == AppMode.personal,
                ),
              ),
              const PopupMenuDivider(height: 12),
              for (final org in state.organizations)
                PopupMenuItem(
                  value: _SwitchTarget.org(org),
                  child: _SwitchRow(
                    icon: Icons.apartment_rounded,
                    avatarLabel: (org.organizationName?.isNotEmpty ?? false)
                        ? org.organizationName![0].toUpperCase()
                        : null,
                    label: org.organizationName ?? 'Unnamed organization',
                    selected: isOrgMode && state.activeOrganization?.id == org.id,
                  ),
                ),
            ],
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: colors.activeSurface,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(color: colors.border),
              ),
              child: Row(
                children: [
                  _Avatar(icon: isOrgMode ? Icons.apartment_rounded : Icons.person_rounded,
                      label: isOrgMode ? initial : null),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          isOrgMode ? 'ORGANIZATION' : 'PERSONAL',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.4,
                            color: colors.textSecondary,
                          ),
                        ),
                        Text(
                          label,
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: colors.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.unfold_more_rounded, size: 18, color: colors.textSecondary),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Avatar extends StatelessWidget {
  final IconData icon;
  final String? label;
  const _Avatar({required this.icon, this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 28,
      height: 28,
      alignment: Alignment.center,
      decoration: const BoxDecoration(color: _kBrandIndigo, shape: BoxShape.circle),
      child: label != null
          ? Text(label!,
          style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700))
          : Icon(icon, size: 14, color: Colors.white),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  final IconData icon;
  final String? avatarLabel;
  final String label;
  final bool selected;
  const _SwitchRow({
    required this.icon,
    required this.avatarLabel,
    required this.label,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    return Row(
      children: [
        _Avatar(icon: icon, label: avatarLabel),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            style: TextStyle(fontWeight: selected ? FontWeight.w600 : FontWeight.w500),
          ),
        ),
        if (selected) Icon(Icons.check_rounded, size: 16, color: colors.primaryAction),
      ],
    );
  }
}

class _SwitchTarget {
  final bool isPersonal;
  final OrganizationResponse? organization;
  const _SwitchTarget.personal()
      : isPersonal = true,
        organization = null;
  const _SwitchTarget.org(this.organization) : isPersonal = false;
}