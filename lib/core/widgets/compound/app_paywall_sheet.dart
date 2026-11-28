import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:tulpar_mfb/l10n/gen/app_localizations.dart';

import '../../payments/payment_providers.dart';
import '../../theme/design_tokens.dart';
import '../primitive/app_button.dart';
import 'app_bottom_sheet_shell.dart';
import 'app_paywall_plan_card.dart';
import 'app_snackbar.dart';

class AppPaywallSheet extends ConsumerStatefulWidget {
  const AppPaywallSheet({super.key, this.features, this.onPurchased});

  final List<String>? features;
  final VoidCallback? onPurchased;

  static Future<bool?> show(
    BuildContext context, {
    List<String>? features,
    VoidCallback? onPurchased,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) =>
          AppPaywallSheet(features: features, onPurchased: onPurchased),
    );
  }

  @override
  ConsumerState<AppPaywallSheet> createState() => _AppPaywallSheetState();
}

class _AppPaywallSheetState extends ConsumerState<AppPaywallSheet> {
  String? _selectedPlanId;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.tokens;
    final spacing = theme.spacing;
    final l10n = AppLocalizations.of(context)!;
    final plansAsync = ref.watch(availablePaymentPlansProvider);
    final subState = ref.watch(subscriptionControllerProvider);
    final isLoading = subState.isLoading;

    final defaultFeatures =
        widget.features ??
        [
          l10n.paywallFeatureUnlimitedAccess,
          l10n.paywallFeatureCloudSync,
          l10n.paywallFeaturePrioritySupport,
        ];

    return AppBottomSheetShell(
      title: l10n.paywallTitle,
      showHeader: true,
      maxHeightFactor: 0.9,
      expandWhenKeyboardShown: true,
      contentPadding: EdgeInsets.symmetric(horizontal: spacing.s6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: tokens.accentPrimary.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(
                LucideIcons.crown,
                color: tokens.accentPrimary,
                size: 28,
              ),
            ),
          ),
          SizedBox(height: spacing.s4),
          Text(
            l10n.paywallSubtitle,
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: tokens.textSecondary,
            ),
          ),
          SizedBox(height: spacing.s5),
          ...defaultFeatures.map(
            (feat) => Padding(
              padding: EdgeInsets.only(bottom: spacing.s3),
              child: Row(
                children: [
                  Icon(
                    LucideIcons.check,
                    size: 18,
                    color: tokens.semanticSuccess,
                  ),
                  SizedBox(width: spacing.s3),
                  Expanded(
                    child: Text(
                      feat,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: spacing.s4),
          plansAsync.when(
            data: (plans) {
              if (plans.isEmpty) return const SizedBox.shrink();
              final selectedId =
                  _selectedPlanId ??
                  plans
                      .firstWhere((p) => p.isPopular, orElse: () => plans.first)
                      .id;

              return Column(
                children: plans.map((plan) {
                  final isSelected = plan.id == selectedId;
                  return Padding(
                    padding: EdgeInsets.only(bottom: spacing.s3),
                    child: PaywallPlanCard(
                      plan: plan,
                      isSelected: isSelected,
                      onTap: () => setState(() => _selectedPlanId = plan.id),
                    ),
                  );
                }).toList(),
              );
            },
            loading: () => const Center(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: CircularProgressIndicator(),
              ),
            ),
            error: (_, __) => const SizedBox.shrink(),
          ),
          SizedBox(height: spacing.s4),
          AppButton.primary(
            isLoading: isLoading,
            onPressed: () async {
              final plans = plansAsync.asData?.value;
              if (plans == null || plans.isEmpty) return;
              final selectedId =
                  _selectedPlanId ??
                  plans
                      .firstWhere((p) => p.isPopular, orElse: () => plans.first)
                      .id;
              final plan = plans.firstWhere((p) => p.id == selectedId);

              await ref
                  .read(subscriptionControllerProvider.notifier)
                  .purchase(plan);

              if (context.mounted) {
                final state = ref.read(subscriptionControllerProvider);
                if (state.hasError) {
                  AppSnackbar.show(
                    context,
                    message: l10n.paywallPurchaseFailed,
                    variant: AppSnackbarVariant.error,
                  );
                } else {
                  widget.onPurchased?.call();
                  Navigator.of(context).pop(true);
                  AppSnackbar.show(
                    context,
                    message: l10n.paywallPurchaseSuccess,
                    variant: AppSnackbarVariant.success,
                  );
                }
              }
            },
            child: Text(l10n.paywallSubscribeButton),
          ),
          SizedBox(height: spacing.s3),
          Center(
            child: TextButton(
              onPressed: isLoading
                  ? null
                  : () async {
                      await ref
                          .read(subscriptionControllerProvider.notifier)
                          .restorePurchases();
                      if (context.mounted) {
                        final state = ref.read(subscriptionControllerProvider);
                        if (state.hasError) {
                          AppSnackbar.show(
                            context,
                            message: l10n.paywallRestoreFailed,
                            variant: AppSnackbarVariant.error,
                          );
                        } else {
                          AppSnackbar.show(
                            context,
                            message: l10n.paywallRestoreSuccess,
                            variant: AppSnackbarVariant.success,
                          );
                        }
                      }
                    },
              child: Text(
                l10n.paywallRestorePurchases,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ),
          ),
          SizedBox(height: spacing.s2),
          Text(
            l10n.paywallLegalNotice,
            textAlign: TextAlign.center,
            style: theme.textTheme.labelSmall?.copyWith(
              color: tokens.textTertiary,
              fontSize: 10,
            ),
          ),
          SizedBox(height: spacing.s4),
        ],
      ),
    );
  }
}
