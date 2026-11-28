import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

/// Kullanıcı veya ekip kimliğini avatar yüzeyiyle sunar.
///
/// Profil, mesaj, görev atama ve liste satırı senaryolarında kullanılması
/// hedeflenir. Görsel yoksa baş harf fallback'i ve opsiyonel çevrimiçi göstergesi
/// sunar.
enum AppAvatarSize { sm, md, lg, xl }

class AppAvatar extends StatelessWidget {
  const AppAvatar({
    super.key,
    this.imageProvider,
    this.initials,
    this.size = AppAvatarSize.md,
    this.showOnlineIndicator = false,
    this.semanticsLabel,
  });

  final ImageProvider<Object>? imageProvider;
  final String? initials;
  final AppAvatarSize size;
  final bool showOnlineIndicator;
  final String? semanticsLabel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final dimension = switch (size) {
      AppAvatarSize.sm => 32.0,
      AppAvatarSize.md => 44.0,
      AppAvatarSize.lg => 64.0,
      AppAvatarSize.xl => 84.0,
    };

    return Semantics(
      label: semanticsLabel ?? initials ?? 'Avatar',
      image: imageProvider != null,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: dimension,
            height: dimension,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: colors.surfaceRaised,
              image: imageProvider != null
                  ? DecorationImage(image: imageProvider!, fit: BoxFit.cover)
                  : null,
              border: Border.all(color: colors.borderStrong),
            ),
            alignment: Alignment.center,
            child: imageProvider == null
                ? Text(
                    (initials ?? '?').toUpperCase(),
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: colors.textPrimary,
                      fontWeight: FontWeight.w700,
                    ),
                  )
                : null,
          ),
          if (showOnlineIndicator)
            Positioned(
              right: 0,
              bottom: 0,
              child: Semantics(
                label: 'Online',
                excludeSemantics: true,
                child: Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: colors.semanticSuccess,
                    shape: BoxShape.circle,
                    border: Border.all(color: colors.bgSecondary, width: 2),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
