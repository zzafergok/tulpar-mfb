import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tulpar_mfb/core/theme/index.dart';
import 'package:tulpar_mfb/core/widgets/form/app_form_field_wrapper.dart';
import 'package:tulpar_mfb/core/widgets/form/app_text_form_field.dart';
import 'package:tulpar_mfb/core/widgets/form/form_validators.dart';
import 'package:tulpar_mfb/core/widgets/primitive/app_email_field.dart';
import 'package:tulpar_mfb/core/widgets/primitive/app_number_field.dart';
import 'package:tulpar_mfb/core/widgets/primitive/app_password_field.dart';
import 'package:tulpar_mfb/core/widgets/primitive/app_search_field.dart';
import 'package:tulpar_mfb/core/widgets/primitive/app_textarea_field.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    theme: AppTheme.light(),
    home: Scaffold(
      body: Padding(padding: const EdgeInsets.all(16), child: child),
    ),
  );
}

void main() {
  group('Customized Input Fields', () {
    testWidgets('AppEmailField renders with email icon and label', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const AppEmailField(
            label: 'E-posta',
            isRequired: true,
            hintText: 'test@email.com',
          ),
        ),
      );

      expect(find.textContaining('E-posta'), findsOneWidget);
      expect(find.text('test@email.com'), findsOneWidget);
      expect(find.byIcon(LucideIcons.mail), findsOneWidget);
    });

    testWidgets('AppNumberField filters numeric inputs correctly', (
      tester,
    ) async {
      final controller = TextEditingController();
      await tester.pumpWidget(
        _wrap(
          AppNumberField(
            controller: controller,
            label: 'Miktar',
            prefixText: '₺ ',
          ),
        ),
      );

      expect(find.text('Miktar'), findsOneWidget);
      expect(find.text('₺ '), findsOneWidget);
      expect(find.byIcon(LucideIcons.hash), findsOneWidget);

      await tester.enterText(find.byType(TextField), '1234');
      await tester.pump();
      expect(controller.text, '1234');
    });

    testWidgets('AppPasswordField toggles obscureText with eye button', (
      tester,
    ) async {
      final controller = TextEditingController(text: 'secret123');
      await tester.pumpWidget(
        _wrap(AppPasswordField(controller: controller, label: 'Şifre')),
      );

      expect(find.byIcon(LucideIcons.lock), findsOneWidget);
      expect(find.byIcon(LucideIcons.eye), findsOneWidget);

      final tfBefore = tester.widget<TextField>(find.byType(TextField));
      expect(tfBefore.obscureText, isTrue);

      // Tap eye button to show password
      await tester.tap(find.byIcon(LucideIcons.eye));
      await tester.pump();

      expect(find.byIcon(LucideIcons.eyeOff), findsOneWidget);
      final tfAfter = tester.widget<TextField>(find.byType(TextField));
      expect(tfAfter.obscureText, isFalse);
    });

    testWidgets('AppTextareaField supports multiline text', (tester) async {
      await tester.pumpWidget(
        _wrap(
          const AppTextareaField(label: 'Açıklama', hintText: 'Detaylar...'),
        ),
      );

      expect(find.text('Açıklama'), findsOneWidget);
      final tf = tester.widget<TextField>(find.byType(TextField));
      expect(tf.maxLines, 5);
      expect(tf.minLines, 3);
    });

    testWidgets('AppSearchField renders with search icon and clear action', (
      tester,
    ) async {
      final controller = TextEditingController(text: 'arama metni');
      await tester.pumpWidget(_wrap(AppSearchField(controller: controller)));

      expect(find.byIcon(LucideIcons.search), findsOneWidget);
      expect(find.byIcon(LucideIcons.x), findsOneWidget);

      await tester.tap(find.byIcon(LucideIcons.x));
      await tester.pump();
      expect(controller.text, '');
    });

    testWidgets('AppTextFormField validates correctly inside Form', (
      tester,
    ) async {
      final formKey = GlobalKey<FormState>();
      final controller = TextEditingController();

      await tester.pumpWidget(
        _wrap(
          Form(
            key: formKey,
            child: AppTextFormField(
              controller: controller,
              label: 'Kullanıcı Adı',
              isRequired: true,
              validator: FormValidators.required('Zorunlu alan'),
            ),
          ),
        ),
      );

      expect(find.textContaining('Kullanıcı Adı'), findsOneWidget);

      formKey.currentState!.validate();
      await tester.pump();

      expect(find.text('Zorunlu alan'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'zafer');
      formKey.currentState!.validate();
      await tester.pump();

      expect(find.text('Zorunlu alan'), findsNothing);
    });

    testWidgets('AppFormFieldWrapper renders label, asterisk and helperText', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const AppFormFieldWrapper(
            label: 'Seçim Alanı',
            isRequired: true,
            helperText: 'Bir opsiyon seçiniz',
            child: SizedBox(height: 40),
          ),
        ),
      );

      expect(find.textContaining('Seçim Alanı'), findsOneWidget);
      expect(find.text('Bir opsiyon seçiniz'), findsOneWidget);
    });
  });
}
