import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'payment_gateway.dart';
import 'payment_plan.dart';

part 'payment_providers.g.dart';

@Riverpod(keepAlive: true)
PaymentGateway paymentGateway(Ref ref) {
  return DemoPaymentGateway();
}

@Riverpod(keepAlive: true)
Future<List<PaymentPlan>> availablePaymentPlans(Ref ref) async {
  final gateway = ref.watch(paymentGatewayProvider);
  return gateway.getAvailablePlans();
}

@Riverpod(keepAlive: true)
class SubscriptionController extends _$SubscriptionController {
  @override
  FutureOr<SubscriptionEntitlement> build() async {
    final gateway = ref.watch(paymentGatewayProvider);
    return gateway.getEntitlement();
  }

  Future<void> purchase(PaymentPlan plan) async {
    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(() async {
      final gateway = ref.read(paymentGatewayProvider);
      return gateway.purchasePlan(plan);
    });
    if (ref.mounted) {
      state = result;
    }
  }

  Future<void> restorePurchases() async {
    state = const AsyncValue.loading();
    final result = await AsyncValue.guard(() async {
      final gateway = ref.read(paymentGatewayProvider);
      return gateway.restorePurchases();
    });
    if (ref.mounted) {
      state = result;
    }
  }
}
