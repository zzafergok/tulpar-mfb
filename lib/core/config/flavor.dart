enum Flavor { development, staging, production }

extension FlavorX on Flavor {
  String get name => switch (this) {
    Flavor.development => 'development',
    Flavor.staging => 'staging',
    Flavor.production => 'production',
  };

  bool get isDevelopment => this == Flavor.development;
}
