import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/theme/design_tokens.dart';

class SocialSignInButton extends StatelessWidget {
  const SocialSignInButton({
    required this.onPressed,
    required this.label,
    required this.icon,
    super.key,
    this.isLoading = false,
    this.isSecondary = false,
  });

  final VoidCallback onPressed;
  final String label;
  final IconData icon;
  final bool isLoading;
  final bool isSecondary;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colors;
    final textTheme = theme.textTheme;
    final spacing = theme.spacing;

    final background = isSecondary
        ? colors.bgSecondary.withValues(alpha: 0.8)
        : colors.surfaceInverse;
    final textColor = isSecondary ? colors.textPrimary : colors.textInverse;
    final borderColor = isSecondary ? colors.borderDefault : Colors.transparent;

    return Semantics(
      button: true,
      enabled: !isLoading,
      label: label,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(spacing.radiusXl),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: isLoading ? null : onPressed,
              child: Container(
                height: 56,
                padding: EdgeInsets.symmetric(horizontal: spacing.s4),
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(spacing.radiusXl),
                  border: Border.all(color: borderColor),
                ),
                child: Center(
                  child: isLoading
                      ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              textColor,
                            ),
                          ),
                        )
                      : Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(icon, color: textColor, size: 20),
                            Gap(spacing.s3),
                            Text(
                              label,
                              style: textTheme.labelLarge?.copyWith(
                                color: textColor,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
