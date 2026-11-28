// ignore_for_file: depend_on_referenced_packages
/*
  STOP! DO NOT USE THIS FILE DIRECTLY.
  
  This project uses flavor-specific entrypoints. Running or building 
  from lib/main.dart will default to a development environment 
  which is NOT suitable for staging or production.
  
  TO RUN THE APP, USE ONE OF THE FOLLOWING COMMANDS:
  
  Development:
  flutter run -t lib/main_development.dart
  
  Staging:
  flutter run -t lib/main_staging.dart
  
  Production:
  flutter run -t lib/main_production.dart
  
  For more information, see the "Run by environment" section in README.md.
*/

void main() {
  throw UnsupportedError(
    'Direct use of lib/main.dart is not supported. '
    'Please use a flavor-specific entrypoint instead (e.g., lib/main_development.dart). '
    'See README.md for the correct run and build commands.',
  );
}
