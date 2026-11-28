import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/payments/index.dart';

void main() {
  group('PaymentGateway & Providers', () {
    test('getAvailablePlans returns default plans', () async {
      final gateway = DemoPaymentGateway();
      final plans = await gateway.getAvailablePlans();

      expect(plans, isNotEmpty);
      expect(plans.any((p) => p.isPopular), isTrue);
      expect(plans.first.id, 'pro_monthly');
    });

    test('purchasePlan updates entitlement to active', () async {
      final gateway = DemoPaymentGateway();
      final initialEntitlement = await gateway.getEntitlement();
      expect(initialEntitlement.isActive, isFalse);

      final plans = await gateway.getAvailablePlans();
      final updatedEntitlement = await gateway.purchasePlan(plans.first);

      expect(updatedEntitlement.isActive, isTrue);
      expect(updatedEntitlement.activePlanId, 'pro_monthly');
    });

    test('restorePurchases returns current entitlement state', () async {
      final gateway = DemoPaymentGateway();
      final restored = await gateway.restorePurchases();

      expect(restored.isActive, isFalse);
    });

    test('SubscriptionController purchases plan and updates state', () async {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      final sub = container.listen(subscriptionControllerProvider, (_, __) {});
      addTearDown(sub.close);

      final initial = await container.read(
        subscriptionControllerProvider.future,
      );
      expect(initial.isActive, isFalse);

      final plans = await container.read(availablePaymentPlansProvider.future);
      expect(plans, isNotEmpty);

      await container
          .read(subscriptionControllerProvider.notifier)
          .purchase(plans.last);

      final updated = await container.read(
        subscriptionControllerProvider.future,
      );
      expect(updated.isActive, isTrue);
      expect(updated.activePlanId, plans.last.id);
    });
  });
}
