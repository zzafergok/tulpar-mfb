import 'package:flutter/foundation.dart';

enum PaymentPlanPeriod { monthly, yearly, lifetime }

@immutable
class PaymentPlan {
  const PaymentPlan({
    required this.id,
    required this.title,
    required this.priceString,
    required this.period,
    this.description,
    this.badge,
    this.isPopular = false,
    this.discountPercent,
    this.trialDays,
  });

  final String id;
  final String title;
  final String priceString;
  final PaymentPlanPeriod period;
  final String? description;
  final String? badge;
  final bool isPopular;
  final int? discountPercent;
  final int? trialDays;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PaymentPlan &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

@immutable
class SubscriptionEntitlement {
  const SubscriptionEntitlement({
    required this.isActive,
    this.activePlanId,
    this.expiresAt,
    this.isTrial = false,
    this.willRenew = true,
  });

  const SubscriptionEntitlement.free()
    : isActive = false,
      activePlanId = null,
      expiresAt = null,
      isTrial = false,
      willRenew = false;

  final bool isActive;
  final String? activePlanId;
  final DateTime? expiresAt;
  final bool isTrial;
  final bool willRenew;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SubscriptionEntitlement &&
          runtimeType == other.runtimeType &&
          isActive == other.isActive &&
          activePlanId == other.activePlanId;

  @override
  int get hashCode => Object.hash(isActive, activePlanId);
}
