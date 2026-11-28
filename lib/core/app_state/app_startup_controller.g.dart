// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_startup_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AppStartupController)
const appStartupControllerProvider = AppStartupControllerProvider._();

final class AppStartupControllerProvider
    extends $NotifierProvider<AppStartupController, AppStartupStatus> {
  const AppStartupControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appStartupControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appStartupControllerHash();

  @$internal
  @override
  AppStartupController create() => AppStartupController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AppStartupStatus value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AppStartupStatus>(value),
    );
  }
}

String _$appStartupControllerHash() =>
    r'4d4b8b60994fd3a4d781804f655cf6ae1e837955';

abstract class _$AppStartupController extends $Notifier<AppStartupStatus> {
  AppStartupStatus build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AppStartupStatus, AppStartupStatus>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AppStartupStatus, AppStartupStatus>,
              AppStartupStatus,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}

@ProviderFor(OnboardingCompletionController)
const onboardingCompletionControllerProvider =
    OnboardingCompletionControllerProvider._();

final class OnboardingCompletionControllerProvider
    extends $NotifierProvider<OnboardingCompletionController, bool> {
  const OnboardingCompletionControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'onboardingCompletionControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$onboardingCompletionControllerHash();

  @$internal
  @override
  OnboardingCompletionController create() => OnboardingCompletionController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$onboardingCompletionControllerHash() =>
    r'412b62a4a048386dde02ce17c89b8a20a07a0832';

abstract class _$OnboardingCompletionController extends $Notifier<bool> {
  bool build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<bool, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<bool, bool>,
              bool,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
