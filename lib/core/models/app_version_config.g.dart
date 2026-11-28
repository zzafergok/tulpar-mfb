// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_version_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppVersionConfig _$AppVersionConfigFromJson(Map<String, dynamic> json) =>
    _AppVersionConfig(
      minVersion: json['minVersion'] as String,
      latestVersion: json['latestVersion'] as String,
      storeUrl: json['storeUrl'] as String,
      forceUpdate: json['forceUpdate'] as bool? ?? false,
    );

Map<String, dynamic> _$AppVersionConfigToJson(_AppVersionConfig instance) =>
    <String, dynamic>{
      'minVersion': instance.minVersion,
      'latestVersion': instance.latestVersion,
      'storeUrl': instance.storeUrl,
      'forceUpdate': instance.forceUpdate,
    };
