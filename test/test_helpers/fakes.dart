import 'dart:async';

import 'package:flutter/material.dart';
import 'package:tulpar_mfb/core/auth/auth_providers.dart';
import 'package:tulpar_mfb/core/config/app_config.dart';
import 'package:tulpar_mfb/core/config/flavor.dart';
import 'package:tulpar_mfb/core/config/app_preference_keys.dart';
import 'package:tulpar_mfb/core/errors/app_exception.dart';
import 'package:tulpar_mfb/core/errors/failure.dart';
import 'package:tulpar_mfb/core/models/app_version_config.dart';
import 'package:tulpar_mfb/core/services/version_service.dart';
import 'package:tulpar_mfb/core/storage/app_preferences.dart';
import 'package:dio/dio.dart';

class FakeAppPreferences implements AppPreferences {
  FakeAppPreferences({
    this.initialLocaleCode,
    this.initialThemeMode = ThemeMode.system,
    Map<String, String>? initialValues,
    Map<String, bool>? initialBools,
  }) : _values = {...?initialValues},
       _boolValues = {...?initialBools};

  final Map<String, String> _values;
  final Map<String, bool> _boolValues;
  String? initialLocaleCode;
  ThemeMode initialThemeMode;

  @override
  String? get localeCode => _values['locale'] ?? initialLocaleCode;

  @override
  ThemeMode get themeMode {
    final value = _values['theme'];
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      'system' => ThemeMode.system,
      _ => initialThemeMode,
    };
  }

  @override
  bool? getBool(String key) => _boolValues[key];

  @override
  String? getString(String key) => _values[key];

  @override
  Future<void> remove(String key) async {
    _values.remove(key);
    _boolValues.remove(key);
    if (key == AppPreferenceKeys.localeCode || key == 'locale') {
      initialLocaleCode = null;
    }
    if (key == AppPreferenceKeys.themeMode || key == 'theme') {
      initialThemeMode = ThemeMode.system;
    }
  }

  @override
  Future<void> setBool(String key, bool value) async {
    _boolValues[key] = value;
  }

  @override
  Future<void> setLocaleCode(String? value) async {
    if (value == null) {
      _values.remove('locale');
      initialLocaleCode = null;
      return;
    }
    initialLocaleCode = value;
    _values['locale'] = value;
  }

  @override
  Future<void> setString(String key, String value) async {
    _values[key] = value;
  }

  @override
  Future<void> setThemeMode(ThemeMode themeMode) async {
    initialThemeMode = themeMode;
    _values['theme'] = switch (themeMode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
  }
}

AppConfig fakeConfig() => AppConfig.forFlavor(Flavor.development);

Failure networkFailure([String message = 'Network failed']) =>
    Failure.network(message: message);

NetworkException networkException([String message = 'Network failed']) =>
    NetworkException(message);

class FakeVersionService extends VersionService {
  FakeVersionService({
    this.versionConfig,
    this.currentVersion = '1.0.0',
    String? currentVersionLabel,
  }) : _currentVersionLabel = currentVersionLabel ?? '$currentVersion+1',
       super(Dio(), fakeConfig());

  final AppVersionConfig? versionConfig;
  final String currentVersion;
  final String _currentVersionLabel;

  @override
  Future<AppVersionConfig?> getVersionConfig() async => versionConfig;

  @override
  Future<String> getCurrentVersion() async => currentVersion;

  @override
  Future<String> getCurrentVersionLabel() async => _currentVersionLabel;
}

class FakeAuthGateway implements AuthGateway {
  FakeAuthGateway({AuthUser? initialUser}) : _currentUser = initialUser {
    _controller.add(_currentUser);
  }

  final StreamController<AuthUser?> _controller =
      StreamController<AuthUser?>.broadcast(sync: true);
  AuthUser? _currentUser;

  @override
  AuthUser? get currentUser => _currentUser;

  @override
  Stream<AuthUser?> authStateChanges() {
    return Stream<AuthUser?>.multi((controller) {
      controller.add(_currentUser);
      final subscription = _controller.stream.listen(
        controller.add,
        onError: controller.addError,
        onDone: controller.close,
      );
      controller.onCancel = subscription.cancel;
    });
  }

  @override
  Future<AuthUser?> signInWithEmail({
    required String email,
    required String password,
  }) async {
    return _setUser(
      AuthUser(
        id: 'rest-email-user',
        email: email,
        displayName: email.split('@').first,
        providerIds: const ['password'],
      ),
    );
  }

  @override
  Future<AuthUser?> registerWithEmail({
    required String email,
    required String password,
    String? name,
  }) async {
    return _setUser(
      AuthUser(
        id: 'rest-registered-user',
        email: email,
        displayName: name ?? email.split('@').first,
        providerIds: const ['password'],
      ),
    );
  }

  @override
  Future<String?> refreshSession() async {
    return _currentUser == null ? null : 'fake-refreshed-access-token';
  }

  @override
  Future<AuthUser?> signInWithApple() async {
    return _setUser(
      const AuthUser(
        id: 'rest-apple-user',
        email: 'apple@example.com',
        displayName: 'Apple User',
        providerIds: ['apple.com'],
      ),
    );
  }

  @override
  Future<AuthUser?> signInWithGoogle() async {
    return _setUser(
      const AuthUser(
        id: 'rest-google-user',
        email: 'google@example.com',
        displayName: 'Google User',
        photoUrl: 'https://example.com/avatar.png',
        providerIds: ['google.com'],
      ),
    );
  }

  @override
  Future<void> signOut() async {
    _setUser(null);
  }

  @override
  Future<void> deleteAccount() async {
    _setUser(null);
  }

  AuthUser? _setUser(AuthUser? user) {
    _currentUser = user;
    _controller.add(_currentUser);
    return _currentUser;
  }

  Future<void> close() => _controller.close();
}
