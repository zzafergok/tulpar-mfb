import 'package:flutter/material.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/design_tokens.dart';

class NotificationItemData {
  const NotificationItemData({
    required this.id,
    required this.title,
    required this.action,
    required this.time,
    required this.subtext,
    this.avatarLabel,
    this.icon,
    this.iconColor,
  });

  final int id;
  final String? avatarLabel;
  final IconData? icon;
  final Color? iconColor;
  final String title;
  final String action;
  final String time;
  final String subtext;

  static List<NotificationItemData> getSampleList(
    AppLocalizations l10n,
    AppColors tokens,
  ) {
    return [
      NotificationItemData(
        id: 1,
        avatarLabel: l10n.notificationsPersonAlex,
        title: l10n.notificationsPersonAlex,
        action: l10n.notificationsItemOneAction,
        time: l10n.notificationsItemOneTime,
        subtext: l10n.notificationsItemOneSubtext,
      ),
      NotificationItemData(
        id: 2,
        avatarLabel: l10n.notificationsPersonSarah,
        title: l10n.notificationsPersonSarah,
        action: l10n.notificationsItemTwoAction,
        time: l10n.notificationsItemTwoTime,
        subtext: l10n.notificationsItemTwoSubtext,
      ),
      NotificationItemData(
        id: 3,
        icon: LucideIcons.shieldCheck,
        iconColor: tokens.accentPrimary,
        title: l10n.notificationsItemThreeTitle,
        action: l10n.notificationsItemThreeAction,
        time: l10n.notificationsItemThreeTime,
        subtext: l10n.notificationsItemThreeSubtext,
      ),
      NotificationItemData(
        id: 4,
        avatarLabel: l10n.notificationsPersonMarcus,
        title: l10n.notificationsPersonMarcus,
        action: l10n.notificationsItemFourAction,
        time: l10n.notificationsItemFourTime,
        subtext: l10n.notificationsItemFourSubtext,
      ),
    ];
  }
}
