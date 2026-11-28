enum AuthStatus { unknown, authenticated, unauthenticated }

enum AuthMethod { email, google, apple, signOut, deleteAccount, none }

class AuthUser {
  const AuthUser({
    required this.id,
    required this.providerIds,
    this.email,
    this.displayName,
    this.photoUrl,
    this.role = 'user',
    this.isEmailVerified = false,
  });

  /// Normalizes user JSON from TULPAR-BN or any Node.js/Rust/Go/Python API.
  factory AuthUser.fromJson(Map<String, dynamic> json) {
    final id = (json['id'] ?? json['uuid'] ?? json['sub'] ?? '').toString();
    final email = json['email']?.toString();

    final firstName = json['firstName']?.toString().trim();
    final lastName = json['lastName']?.toString().trim();
    final combined = [
      if (firstName != null && firstName.isNotEmpty) firstName,
      if (lastName != null && lastName.isNotEmpty) lastName,
    ].join(' ');

    final displayName =
        json['displayName']?.toString() ??
        json['name']?.toString() ??
        json['full_name']?.toString() ??
        (combined.isNotEmpty ? combined : null);

    final rawProviders = json['providerIds'];
    final providers = rawProviders is List
        ? rawProviders.map((e) => e.toString()).toList(growable: false)
        : const <String>['password'];

    return AuthUser(
      id: id,
      email: email,
      displayName: displayName,
      photoUrl: (json['photoUrl'] ?? json['avatar'])?.toString(),
      role: (json['role']?.toString() ?? 'user').toLowerCase(),
      isEmailVerified: json['isEmailVerified'] == true,
      providerIds: providers,
    );
  }

  final String id;
  final String? email;
  final String? displayName;
  final String? photoUrl;
  final String role;
  final bool isEmailVerified;
  final List<String> providerIds;

  String get displayLabel {
    final name = displayName?.trim();
    if (name != null && name.isNotEmpty) return name;

    final mail = email?.trim();
    if (mail != null && mail.isNotEmpty) return mail;

    return id;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'displayName': displayName,
      'photoUrl': photoUrl,
      'role': role,
      'isEmailVerified': isEmailVerified,
      'providerIds': providerIds,
    };
  }
}
