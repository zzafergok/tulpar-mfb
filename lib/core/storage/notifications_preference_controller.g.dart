// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifications_preference_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(NotificationsPreferenceController)
const notificationsPreferenceControllerProvider =
    NotificationsPreferenceControllerProvider._();

final class NotificationsPreferenceControllerProvider
    extends $NotifierProvider<NotificationsPreferenceController, bool> {
  const NotificationsPreferenceControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'notificationsPreferenceControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() =>
      _$notificationsPreferenceControllerHash();

  @$internal
  @override
  NotificationsPreferenceController create() =>
      NotificationsPreferenceController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$notificationsPreferenceControllerHash() =>
    r'c3e8ad089090ec7482d7e5c7b2544006fc318568';

abstract class _$NotificationsPreferenceController extends $Notifier<bool> {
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
