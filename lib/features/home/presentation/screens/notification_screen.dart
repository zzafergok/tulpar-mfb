import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../../../../core/theme/design_tokens.dart';
import '../../../../core/theme/system_ui_style.dart';
import '../../../../core/widgets/primitive/index.dart';
import '../widgets/notification_empty_state.dart';
import '../widgets/notification_item_widget.dart';
import '../widgets/notification_models.dart';

/// Showcase screen. Uses static/local data intentionally.
/// To connect to a real data source, follow the standard Clean Architecture pattern:
/// provider → use case → repository → data source.
class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int _selectedSegment = 0;
  final Set<int> _readItemIds = {2, 4};

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final notifications = NotificationItemData.getSampleList(l10n, tokens);
    final allRead = notifications.every(
      (item) => _readItemIds.contains(item.id),
    );
    final visibleNotifications = _selectedSegment == 0
        ? notifications
        : notifications
              .where((item) => !_readItemIds.contains(item.id))
              .toList(growable: false);

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        systemOverlayStyle: appSystemUiOverlayStyle(theme),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(LucideIcons.arrowLeft, color: tokens.textSecondary),
        ),
        title: Text(
          l10n.notificationsTitle,
          style: theme.textTheme.headlineSmall?.copyWith(
            color: tokens.accentPrimary,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: allRead
                ? null
                : () {
                    setState(() {
                      _readItemIds.addAll(
                        notifications.map((notification) => notification.id),
                      );
                    });
                  },
            child: Text(
              l10n.notificationsMarkAllRead,
              style: theme.textTheme.labelMedium?.copyWith(
                color: allRead ? tokens.textTertiary : tokens.accentPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          SizedBox(width: spacing.s2),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          spacing.s6,
          spacing.s4,
          spacing.s6,
          spacing.s10,
        ),
        children: [
          Center(
            child: AppSegmentedControl<int>(
              values: const [0, 1],
              labels: {
                0: l10n.notificationsSegmentAll,
                1: l10n.notificationsSegmentUnread,
              },
              selectedValue: _selectedSegment,
              itemWidth: 120,
              onValueChanged: (index) {
                setState(() => _selectedSegment = index);
              },
            ),
          ),
          SizedBox(height: spacing.s6),
          if (visibleNotifications.isEmpty)
            const NotificationEmptyStateWidget()
          else
            ...visibleNotifications.map((item) {
              final isUnread = !_readItemIds.contains(item.id);
              return NotificationItemWidget(
                key: ValueKey(item.id),
                item: item,
                isUnread: isUnread,
              );
            }),
        ],
      ),
    );
  }
}
