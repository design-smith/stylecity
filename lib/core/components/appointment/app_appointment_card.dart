import 'package:flutter/material.dart';
import 'package:stylecity/core/components/buttons/app_button.dart';
import 'package:stylecity/core/components/form/app_switch.dart';
import 'package:stylecity/core/components/icons/app_icons.dart';
import 'package:stylecity/core/theme/app_colors.dart';
import 'package:stylecity/core/theme/app_shadows.dart';
import 'package:stylecity/core/theme/app_text_styles.dart';

/// Appointment card — aligned with StyleCity Figma Appointment - Light Mode (node 444-3967).
/// Supports: full-width with map header, or compact with avatar + details. Reminder row + configurable actions.
class AppAppointmentCard extends StatelessWidget {
  const AppAppointmentCard({
    super.key,
    required this.dateTime,
    required this.address,
    required this.services,
    this.header,
    this.avatar,
    this.providerName,
    this.remindMe = true,
    this.onRemindMeChanged,
    this.showReminderRow = true,
    this.actions = const [],
  });

  /// Full-width header (e.g. map). When set, card uses map layout; otherwise use [avatar] for compact layout.
  final Widget? header;

  /// For compact layout: circular avatar on the left.
  final Widget? avatar;

  /// For compact layout: provider name below date/time.
  final String? providerName;

  final String dateTime;
  final String address;
  final String services;

  final bool remindMe;
  final ValueChanged<bool>? onRemindMeChanged;

  /// When false, the "Remind me" switch row is hidden (e.g. for completed appointment with Review/Reschedule).
  final bool showReminderRow;

  /// Action buttons at bottom (e.g. [Cancel] or [Review, Reschedule]).
  final List<AppAppointmentCardAction> actions;

  static const double _radius = 12;
  static const double _padding = 16;
  static const double _avatarSize = 56;
  static const double _headerRadius = 12;
  static const double _iconSize = 20;

  @override
  Widget build(BuildContext context) {
    final isCompact = avatar != null && header == null;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(_radius),
        boxShadow: AppShadows.softDropShadow,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (header != null)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(_headerRadius)),
              child: header,
            ),
          Padding(
            padding: const EdgeInsets.all(_padding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isCompact) _buildCompactRow() else _buildDetailsColumn(showProviderName: false),
                const SizedBox(height: 12),
                _buildServicesRow(),
                if (showReminderRow) ...[
                  const SizedBox(height: 12),
                  _buildReminderRow(),
                ],
                if (actions.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  _buildActionsRow(),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipOval(
          child: SizedBox(
            width: _avatarSize,
            height: _avatarSize,
            child: avatar,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(child: _buildDetailsColumn(showProviderName: true)),
      ],
    );
  }

  Widget _buildDetailsColumn({bool showProviderName = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          dateTime,
          style: AppTextStyles.textT1SemiBold.copyWith(color: AppColors.text900),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        if (showProviderName && providerName != null && providerName!.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            providerName!,
            style: AppTextStyles.textT2SemiBold.copyWith(color: AppColors.text900),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
        const SizedBox(height: 4),
        Text(
          address,
          style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text500),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildServicesRow() {
    return RichText(
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      text: TextSpan(
        style: AppTextStyles.textT3Regular.copyWith(color: AppColors.text900),
        children: [
          const TextSpan(text: 'Services: '),
          TextSpan(
            text: services,
            style: AppTextStyles.textT3Regular.copyWith(color: AppColors.primary500),
          ),
        ],
      ),
    );
  }

  Widget _buildReminderRow() {
    return Row(
      children: [
        AppSwitch(
          value: remindMe,
          onChanged: onRemindMeChanged,
        ),
        const SizedBox(width: 8),
        Text(
          'Remind me',
          style: AppTextStyles.textT2SemiBold.copyWith(color: AppColors.text900),
        ),
        const SizedBox(width: 4),
        Icon(AppIcons.strokeArrowDown, size: _iconSize, color: AppColors.text500),
      ],
    );
  }

  Widget _buildActionsRow() {
    return Wrap(
      alignment: WrapAlignment.end,
      spacing: 8,
      runSpacing: 8,
      children: actions
          .map(
            (a) => AppButton(
              variant: a.isPrimary ? AppButtonVariant.primary : AppButtonVariant.outline,
              size: AppButtonSize.small,
              label: a.label,
              onPressed: a.onPressed,
            ),
          )
          .toList(),
    );
  }
}

/// Action button for [AppAppointmentCard].
class AppAppointmentCardAction {
  const AppAppointmentCardAction({
    required this.label,
    required this.onPressed,
    this.isPrimary = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isPrimary;
}
