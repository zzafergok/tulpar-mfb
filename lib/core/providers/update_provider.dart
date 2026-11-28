import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../services/version_service.dart';

part 'update_provider.freezed.dart';
part 'update_provider.g.dart';

@freezed
abstract class AppUpdateStatus with _$AppUpdateStatus {
  const factory AppUpdateStatus({
    @Default(false) bool isUpdateRequired,
    @Default(false) bool isUpdateAvailable,
    String? storeUrl,
  }) = _AppUpdateStatus;
}

@riverpod
Future<AppUpdateStatus> updateStatus(Ref ref) async {
  final service = ref.watch(versionServiceProvider);
  final remoteConfig = await service.getVersionConfig();
  if (remoteConfig == null) return const AppUpdateStatus();

  final currentVersion = await service.getCurrentVersion();

  return AppUpdateStatus(
    isUpdateRequired: service.isUpdateRequired(
      config: remoteConfig,
      currentVersion: currentVersion,
    ),
    isUpdateAvailable: service.isUpdateAvailable(
      config: remoteConfig,
      currentVersion: currentVersion,
    ),
    storeUrl: remoteConfig.storeUrl,
  );
}

@riverpod
Future<String> appVersionLabel(Ref ref) async {
  return ref.watch(versionServiceProvider).getCurrentVersionLabel();
}
