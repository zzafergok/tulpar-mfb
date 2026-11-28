FLUTTER ?= flutter
TARGET ?= lib/main_development.dart
FLAVOR ?= development

.PHONY: bootstrap codegen format analyze test integration quality build-web build-apk outdated clean

bootstrap:
	$(FLUTTER) pub get
	dart run build_runner build --delete-conflicting-outputs

codegen:
	dart run build_runner build --delete-conflicting-outputs

format:
	dart format --set-exit-if-changed lib test integration_test

analyze:
	$(FLUTTER) analyze

test:
	$(FLUTTER) test --coverage

integration:
	$(FLUTTER) test integration_test

quality: codegen format analyze test

build-web:
	$(FLUTTER) build web --release -t lib/main_production.dart

build-apk:
	$(FLUTTER) build apk --debug --flavor $(FLAVOR) -t $(TARGET)

outdated:
	$(FLUTTER) pub outdated

clean:
	$(FLUTTER) clean
	$(FLUTTER) pub get
