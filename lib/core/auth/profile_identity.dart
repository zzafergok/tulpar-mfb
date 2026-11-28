class ProfileIdentity {
  const ProfileIdentity._();

  static bool usesApplePrivateRelay(String? email) {
    final normalizedEmail = email?.trim().toLowerCase();
    return normalizedEmail?.endsWith('@privaterelay.appleid.com') ?? false;
  }

  static String displayName({
    required String? displayName,
    required String? email,
    required bool isVisible,
    required String fallbackName,
    required String hiddenName,
  }) {
    if (!isVisible) return hiddenName;

    final trimmedName = displayName?.trim();
    if (trimmedName != null && trimmedName.isNotEmpty) {
      return trimmedName;
    }

    if (usesApplePrivateRelay(email)) {
      return fallbackName;
    }

    final emailPrefix = email?.split('@').first.trim();
    if (emailPrefix != null && emailPrefix.isNotEmpty) {
      return emailPrefix;
    }

    return fallbackName;
  }

  static String displayHandle({
    required String? email,
    required bool isVisible,
    required String fallbackHandle,
    required String hiddenHandle,
  }) {
    if (!isVisible) return hiddenHandle;

    final trimmedEmail = email?.trim();
    if (trimmedEmail != null && trimmedEmail.isNotEmpty) {
      return trimmedEmail;
    }

    return fallbackHandle;
  }
}
