// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'version_service.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(versionService)
const versionServiceProvider = VersionServiceProvider._();

final class VersionServiceProvider
    extends $FunctionalProvider<VersionService, VersionService, VersionService>
    with $Provider<VersionService> {
  const VersionServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'versionServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$versionServiceHash();

  @$internal
  @override
  $ProviderElement<VersionService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  VersionService create(Ref ref) {
    return versionService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(VersionService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<VersionService>(value),
    );
  }
}

String _$versionServiceHash() => r'2d696a06459e4c540cdb9a64682d6d3674249709';
