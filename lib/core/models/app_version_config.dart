import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_version_config.freezed.dart';
part 'app_version_config.g.dart';

@freezed
abstract class AppVersionConfig with _$AppVersionConfig {
  const factory AppVersionConfig({
    required String minVersion,
    required String latestVersion,
    required String storeUrl,
    @Default(false) bool forceUpdate,
  }) = _AppVersionConfig;

  factory AppVersionConfig.fromJson(Map<String, dynamic> json) =>
      _$AppVersionConfigFromJson(json);
}
