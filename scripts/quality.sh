#!/bin/sh
set -eu

dart run build_runner build --delete-conflicting-outputs
dart format --set-exit-if-changed lib test integration_test
flutter analyze
flutter test --coverage
