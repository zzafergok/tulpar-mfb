import 'package:dio/dio.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../config/app_config.dart';
import '../models/app_version_config.dart';
import '../network/network_providers.dart';

part 'version_service.g.dart';

@riverpod
VersionService versionService(Ref ref) {
  return VersionService(ref.watch(dioProvider), ref.watch(appConfigProvider));
}

class VersionService {
  VersionService(this._dio, this._config);

  final Dio _dio;
  final AppConfig _config;

  Future<AppVersionConfig?> getVersionConfig() async {
    final url = _config.versionConfigUrl.trim();
    if (url.isEmpty) return null;

    try {
      final response = await _dio.get<dynamic>(url);
      final data = response.data;

      if (data is Map<String, dynamic>) {
        return AppVersionConfig.fromJson(data);
      }

      if (data is Map) {
        return AppVersionConfig.fromJson(Map<String, dynamic>.from(data));
      }

      return null;
    } catch (_) {
      return null;
    }
  }

  Future<String> getCurrentVersion() async {
    final packageInfo = await PackageInfo.fromPlatform();
    return packageInfo.version;
  }

  Future<String> getCurrentVersionLabel() async {
    final packageInfo = await PackageInfo.fromPlatform();
    return buildVersionLabel(
      version: packageInfo.version,
      buildNumber: packageInfo.buildNumber,
    );
  }

  String buildVersionLabel({
    required String version,
    required String buildNumber,
  }) {
    final normalizedVersion = version.trim();
    final normalizedBuildNumber = buildNumber.trim();

    if (normalizedBuildNumber.isEmpty ||
        normalizedVersion.endsWith('+$normalizedBuildNumber')) {
      return normalizedVersion;
    }

    return '$normalizedVersion+$normalizedBuildNumber';
  }

  bool isUpdateRequired({
    required AppVersionConfig config,
    required String currentVersion,
  }) {
    return config.forceUpdate ||
        compareVersions(config.minVersion, currentVersion) > 0;
  }

  bool isUpdateAvailable({
    required AppVersionConfig config,
    required String currentVersion,
  }) {
    return compareVersions(config.latestVersion, currentVersion) > 0;
  }

  /// Compares semantic version strings.
  ///
  /// Returns 1 when [v1] is newer than [v2], -1 when older, and 0 when equal.
  int compareVersions(String v1, String v2) {
    final left = _ParsedVersion.parse(v1);
    final right = _ParsedVersion.parse(v2);

    for (var index = 0; index < 3; index++) {
      final leftPart = left.core[index];
      final rightPart = right.core[index];

      if (leftPart > rightPart) return 1;
      if (leftPart < rightPart) return -1;
    }

    return _comparePrerelease(left.prerelease, right.prerelease);
  }

  int _comparePrerelease(List<String> left, List<String> right) {
    if (left.isEmpty && right.isEmpty) return 0;
    if (left.isEmpty) return 1;
    if (right.isEmpty) return -1;

    final segmentCount = left.length > right.length
        ? left.length
        : right.length;

    for (var index = 0; index < segmentCount; index++) {
      if (index >= left.length) return -1;
      if (index >= right.length) return 1;

      final leftPart = left[index];
      final rightPart = right[index];
      final leftNumber = int.tryParse(leftPart);
      final rightNumber = int.tryParse(rightPart);

      if (leftNumber != null && rightNumber != null) {
        if (leftNumber > rightNumber) return 1;
        if (leftNumber < rightNumber) return -1;
        continue;
      }

      if (leftNumber != null) return -1;
      if (rightNumber != null) return 1;

      final textComparison = leftPart.compareTo(rightPart);
      if (textComparison > 0) return 1;
      if (textComparison < 0) return -1;
    }

    return 0;
  }
}

class _ParsedVersion {
  const _ParsedVersion({required this.core, required this.prerelease});

  factory _ParsedVersion.parse(String version) {
    final normalized = version.trim().replaceFirst(RegExp('^v'), '');
    final withoutBuild = normalized.split('+').first;
    final prereleaseSplit = withoutBuild.split('-');
    final coreSegments = prereleaseSplit.first
        .split('.')
        .map((segment) => int.tryParse(segment) ?? 0)
        .take(3)
        .toList();

    while (coreSegments.length < 3) {
      coreSegments.add(0);
    }

    final prerelease = prereleaseSplit.length > 1
        ? prereleaseSplit
              .skip(1)
              .join('-')
              .split('.')
              .where((segment) => segment.isNotEmpty)
              .toList(growable: false)
        : const <String>[];

    return _ParsedVersion(
      core: coreSegments.toList(growable: false),
      prerelease: prerelease,
    );
  }

  final List<int> core;
  final List<String> prerelease;
}
