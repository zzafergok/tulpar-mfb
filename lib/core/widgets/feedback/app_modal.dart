import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import 'app_modal_action_button.dart';
import 'app_modal_route.dart';

export 'app_modal_action_button.dart' show AppModalAction;

/// Karar gerektiren akışlar için merkezde açılan modal overlay bileşenidir.
///
/// Silme onayı, kritik tercihler ve kullanıcıdan net bir karar bekleyen
/// akışlarda kullanılır. Bottom sheet'ten farklı olarak ekranın merkezinde
/// görünür ve kullanıcının devam etmeden seçim yapmasını ister.
class AppModal extends StatelessWidget {
  const AppModal({
    required this.title,
    required this.content,
    required this.actions,
    super.key,
    this.barrierDismissible = true,
    this.icon,
  });

  final String title;
  final Widget content;
  final List<AppModalAction> actions;
  final bool barrierDismissible;
  final Widget? icon;

  static Future<T?> show<T>(
    BuildContext context, {
    required String title,
    required Widget content,
    required List<AppModalAction> actions,
    bool barrierDismissible = true,
    Widget? icon,
  }) {
    final colors = Theme.of(context).colors;

    return Navigator.of(context, rootNavigator: true).push<T>(
      AppModalRoute<T>(
        barrierDismissible: barrierDismissible,
        barrierTint: colors.bgScrim.withValues(alpha: 0.65),
        builder: (routeContext) => AppModal(
          title: title,
          content: content,
          actions: actions,
          barrierDismissible: barrierDismissible,
          icon: icon,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final spacing = theme.spacing;
    final width = (MediaQuery.sizeOf(context).width - spacing.s6 * 2).clamp(
      0,
      340,
    );

    return Center(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: width.toDouble(),
          padding: EdgeInsets.all(spacing.s6),
          decoration: BoxDecoration(
            color: colors.surfaceRaised,
            borderRadius: BorderRadius.circular(spacing.radiusXl),
            border: Border.all(color: colors.borderDefault),
            boxShadow: [
              BoxShadow(
                color: colors.shadow.withValues(alpha: 0.26),
                blurRadius: 28,
                offset: const Offset(0, 18),
              ),
            ],
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(context).height * 0.85,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[icon!, SizedBox(height: spacing.s4)],
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: spacing.s3),
                  DefaultTextStyle.merge(
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.textSecondary,
                    ),
                    textAlign: TextAlign.center,
                    child: content,
                  ),
                  SizedBox(height: spacing.s6),
                  if (actions.length == 2)
                    Row(
                      children: [
                        for (var i = 0; i < actions.length; i++) ...[
                          Expanded(
                            child: AppModalActionButton(action: actions[i]),
                          ),
                          if (i == 0) SizedBox(width: spacing.s3),
                        ],
                      ],
                    )
                  else
                    Column(
                      children: [
                        for (var i = 0; i < actions.length; i++) ...[
                          AppModalActionButton(action: actions[i]),
                          if (i != actions.length - 1)
                            SizedBox(height: spacing.s3),
                        ],
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
