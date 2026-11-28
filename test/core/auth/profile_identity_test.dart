import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/auth/profile_identity.dart';

void main() {
  group('ProfileIdentity', () {
    test('usesApplePrivateRelay detects relay addresses', () {
      expect(
        ProfileIdentity.usesApplePrivateRelay('abc@privaterelay.appleid.com'),
        isTrue,
      );
      expect(
        ProfileIdentity.usesApplePrivateRelay('user@example.com'),
        isFalse,
      );
      expect(ProfileIdentity.usesApplePrivateRelay(null), isFalse);
    });

    test('displayName returns hiddenName when not visible', () {
      final name = ProfileIdentity.displayName(
        displayName: 'John Doe',
        email: 'john@example.com',
        isVisible: false,
        fallbackName: 'User',
        hiddenName: 'Private',
      );
      expect(name, 'Private');
    });

    test('displayName uses explicit name if visible and present', () {
      final name = ProfileIdentity.displayName(
        displayName: 'John Doe',
        email: 'john@example.com',
        isVisible: true,
        fallbackName: 'User',
        hiddenName: 'Private',
      );
      expect(name, 'John Doe');
    });

    test(
      'displayName uses fallback if email is private relay and name is empty',
      () {
        final name = ProfileIdentity.displayName(
          displayName: '',
          email: 'xyz@privaterelay.appleid.com',
          isVisible: true,
          fallbackName: 'User',
          hiddenName: 'Private',
        );
        expect(name, 'User');
      },
    );

    test(
      'displayName extracts email prefix for standard emails if name is empty',
      () {
        final name = ProfileIdentity.displayName(
          displayName: null,
          email: 'janedoe@company.com',
          isVisible: true,
          fallbackName: 'User',
          hiddenName: 'Private',
        );
        expect(name, 'janedoe');
      },
    );

    test('displayHandle handles visibility and fallbacks', () {
      expect(
        ProfileIdentity.displayHandle(
          email: 'janedoe@company.com',
          isVisible: false,
          fallbackHandle: '@user',
          hiddenHandle: '@hidden',
        ),
        '@hidden',
      );

      expect(
        ProfileIdentity.displayHandle(
          email: 'janedoe@company.com',
          isVisible: true,
          fallbackHandle: '@user',
          hiddenHandle: '@hidden',
        ),
        'janedoe@company.com',
      );

      expect(
        ProfileIdentity.displayHandle(
          email: null,
          isVisible: true,
          fallbackHandle: '@user',
          hiddenHandle: '@hidden',
        ),
        '@user',
      );
    });
  });
}
