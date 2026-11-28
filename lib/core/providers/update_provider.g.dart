// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(updateStatus)
const updateStatusProvider = UpdateStatusProvider._();

final class UpdateStatusProvider
    extends
        $FunctionalProvider<
          AsyncValue<AppUpdateStatus>,
          AppUpdateStatus,
          FutureOr<AppUpdateStatus>
        >
    with $FutureModifier<AppUpdateStatus>, $FutureProvider<AppUpdateStatus> {
  const UpdateStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateStatusProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateStatusHash();

  @$internal
  @override
  $FutureProviderElement<AppUpdateStatus> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<AppUpdateStatus> create(Ref ref) {
    return updateStatus(ref);
  }
}

String _$updateStatusHash() => r'8300ba9391a24b8268e4e7826b28c454678a97da';

@ProviderFor(appVersionLabel)
const appVersionLabelProvider = AppVersionLabelProvider._();

final class AppVersionLabelProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  const AppVersionLabelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appVersionLabelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appVersionLabelHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return appVersionLabel(ref);
  }
}

String _$appVersionLabelHash() => r'c4c9ca8c901ae2785f2aab5ecef35fbf69c1f992';
