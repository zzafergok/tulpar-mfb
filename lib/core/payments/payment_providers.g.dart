// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(paymentGateway)
const paymentGatewayProvider = PaymentGatewayProvider._();

final class PaymentGatewayProvider
    extends $FunctionalProvider<PaymentGateway, PaymentGateway, PaymentGateway>
    with $Provider<PaymentGateway> {
  const PaymentGatewayProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'paymentGatewayProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$paymentGatewayHash();

  @$internal
  @override
  $ProviderElement<PaymentGateway> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PaymentGateway create(Ref ref) {
    return paymentGateway(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PaymentGateway value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PaymentGateway>(value),
    );
  }
}

String _$paymentGatewayHash() => r'85e88bcd14bc8a49e070b8554ee26426be82f1f3';

@ProviderFor(availablePaymentPlans)
const availablePaymentPlansProvider = AvailablePaymentPlansProvider._();

final class AvailablePaymentPlansProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<PaymentPlan>>,
          List<PaymentPlan>,
          FutureOr<List<PaymentPlan>>
        >
    with
        $FutureModifier<List<PaymentPlan>>,
        $FutureProvider<List<PaymentPlan>> {
  const AvailablePaymentPlansProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'availablePaymentPlansProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$availablePaymentPlansHash();

  @$internal
  @override
  $FutureProviderElement<List<PaymentPlan>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<List<PaymentPlan>> create(Ref ref) {
    return availablePaymentPlans(ref);
  }
}

String _$availablePaymentPlansHash() =>
    r'78134937cd26ef282ce701b2ac3896c2e5639a93';

@ProviderFor(SubscriptionController)
const subscriptionControllerProvider = SubscriptionControllerProvider._();

final class SubscriptionControllerProvider
    extends
        $AsyncNotifierProvider<
          SubscriptionController,
          SubscriptionEntitlement
        > {
  const SubscriptionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'subscriptionControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$subscriptionControllerHash();

  @$internal
  @override
  SubscriptionController create() => SubscriptionController();
}

String _$subscriptionControllerHash() =>
    r'c39285da03f1af9462b98ef9d22399956badaf75';

abstract class _$SubscriptionController
    extends $AsyncNotifier<SubscriptionEntitlement> {
  FutureOr<SubscriptionEntitlement> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref
            as $Ref<
              AsyncValue<SubscriptionEntitlement>,
              SubscriptionEntitlement
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<SubscriptionEntitlement>,
                SubscriptionEntitlement
              >,
              AsyncValue<SubscriptionEntitlement>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
