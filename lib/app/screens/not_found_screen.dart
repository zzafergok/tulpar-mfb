import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/design_tokens.dart';
import '../../core/widgets/index.dart';
import '../router/app_routes.dart';

class NotFoundScreen extends StatelessWidget {
  const NotFoundScreen({super.key, this.location});

  final String? location;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;

    return Scaffold(
      backgroundColor: tokens.bgPrimary,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(spacing.s6),
            child: AppEmptyState(
              icon: LucideIcons.routeOff,
              title: 'Page not found',
              message: location == null || location!.isEmpty
                  ? 'The route you opened is not registered in this app.'
                  : 'No screen is registered for "$location".',
              action: AppButton.primary(
                onPressed: () => context.go(RoutePaths.home),
                child: const Text('Go home'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
