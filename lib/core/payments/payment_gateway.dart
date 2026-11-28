import 'payment_plan.dart';

abstract interface class PaymentGateway {
  Future<List<PaymentPlan>> getAvailablePlans();

  Future<SubscriptionEntitlement> getEntitlement();

  Future<SubscriptionEntitlement> purchasePlan(PaymentPlan plan);

  Future<SubscriptionEntitlement> restorePurchases();
}

class DemoPaymentGateway implements PaymentGateway {
  DemoPaymentGateway();

  SubscriptionEntitlement _currentEntitlement =
      const SubscriptionEntitlement.free();

  static const List<PaymentPlan> defaultPlans = [
    PaymentPlan(
      id: 'pro_monthly',
      title: 'Monthly',
      priceString: r'$4.99 / mo',
      period: PaymentPlanPeriod.monthly,
      description: 'Cancel anytime. Billed monthly.',
    ),
    PaymentPlan(
      id: 'pro_yearly',
      title: 'Annual Pro',
      priceString: r'$39.99 / yr',
      period: PaymentPlanPeriod.yearly,
      description: 'Save 33% compared to monthly. 7-day free trial.',
      badge: 'BEST VALUE',
      isPopular: true,
      discountPercent: 33,
      trialDays: 7,
    ),
  ];

  @override
  Future<List<PaymentPlan>> getAvailablePlans() async {
    await Future<void>.delayed(const Duration(milliseconds: 150));
    return defaultPlans;
  }

  @override
  Future<SubscriptionEntitlement> getEntitlement() async {
    await Future<void>.delayed(const Duration(milliseconds: 100));
    return _currentEntitlement;
  }

  @override
  Future<SubscriptionEntitlement> purchasePlan(PaymentPlan plan) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return _currentEntitlement = SubscriptionEntitlement(
      isActive: true,
      activePlanId: plan.id,
      expiresAt: DateTime.now().add(
        plan.period == PaymentPlanPeriod.yearly
            ? const Duration(days: 365)
            : const Duration(days: 30),
      ),
      isTrial: plan.trialDays != null && plan.trialDays! > 0,
    );
  }

  @override
  Future<SubscriptionEntitlement> restorePurchases() async {
    await Future<void>.delayed(const Duration(milliseconds: 350));
    return _currentEntitlement;
  }
}
