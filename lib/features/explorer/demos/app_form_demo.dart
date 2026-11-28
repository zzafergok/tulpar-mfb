import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/index.dart';
import '../../../core/widgets/index.dart';
import '../widgets/explorer_demo_container.dart';
import '../widgets/explorer_demo_scaffold.dart';
import '../widgets/explorer_section_header.dart';

/// Modern Form doğrulaması ve tüm form bileşenlerini içeren vitrin ekranı.
class AppFormDemo extends StatefulWidget {
  const AppFormDemo({super.key});

  @override
  State<AppFormDemo> createState() => _AppFormDemoState();
}

class _AppFormDemoState extends State<AppFormDemo> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _ageController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _bioController = TextEditingController();

  bool _agreeTerms = false;
  bool _newsletter = true;
  String? _termsError;
  bool _isSubmitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _handleSubmit() async {
    final formValid = _formKey.currentState?.validate() ?? false;
    setState(() {
      _termsError = _agreeTerms ? null : 'Kullanım şartlarını onaylamalısınız.';
    });

    if (!formValid || !_agreeTerms) return;

    setState(() => _isSubmitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    setState(() => _isSubmitting = false);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Form başarıyla doğrulandı ve gönderildi!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _handleReset() {
    _formKey.currentState?.reset();
    _nameController.clear();
    _emailController.clear();
    _ageController.clear();
    _passwordController.clear();
    _confirmPasswordController.clear();
    _bioController.clear();
    setState(() {
      _agreeTerms = false;
      _newsletter = true;
      _termsError = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = theme.spacing;

    return ExplorerDemoScaffold(
      title: 'Form Validation Demo',
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const ExplorerSectionHeader(title: 'Hesap Bilgileri'),
            ExplorerDemoContainer(
              child: Column(
                children: [
                  AppTextFormField(
                    controller: _nameController,
                    label: 'Ad Soyad',
                    isRequired: true,
                    hintText: 'Zafer Gök',
                    leading: const Icon(LucideIcons.user, size: 18),
                    validator: FormValidators.compose([
                      FormValidators.required('Ad Soyad boş bırakılamaz.'),
                      FormValidators.minLength(3, 'En az 3 karakter giriniz.'),
                    ]),
                  ),
                  SizedBox(height: spacing.s4),
                  AppTextFormField.email(
                    controller: _emailController,
                    isRequired: true,
                    validator: FormValidators.compose([
                      FormValidators.required('E-posta adresi zorunludur.'),
                      FormValidators.email(
                        'Geçerli bir e-posta adresi giriniz.',
                      ),
                    ]),
                  ),
                  SizedBox(height: spacing.s4),
                  AppTextFormField(
                    controller: _ageController,
                    label: 'Yaş',
                    isRequired: true,
                    hintText: '25',
                    keyboardType: TextInputType.number,
                    leading: const Icon(LucideIcons.calendar, size: 18),
                    validator: FormValidators.compose([
                      FormValidators.required('Yaş bilgisi zorunludur.'),
                      FormValidators.number('Lütfen sayı giriniz.'),
                      FormValidators.min(18, 'En az 18 yaşında olmalısınız.'),
                    ]),
                  ),
                ],
              ),
            ),
            const ExplorerSectionHeader(title: 'Güvenlik'),
            ExplorerDemoContainer(
              child: Column(
                children: [
                  AppTextFormField.password(
                    controller: _passwordController,
                    label: 'Şifre',
                    isRequired: true,
                    validator: FormValidators.compose([
                      FormValidators.required('Şifre zorunludur.'),
                      FormValidators.minLength(
                        6,
                        'Şifre en az 6 karakter olmalıdır.',
                      ),
                    ]),
                  ),
                  SizedBox(height: spacing.s4),
                  AppTextFormField.password(
                    controller: _confirmPasswordController,
                    label: 'Şifre Tekrar',
                    isRequired: true,
                    validator: FormValidators.compose([
                      FormValidators.required('Şifre tekrarı zorunludur.'),
                      FormValidators.match(
                        () => _passwordController.text,
                        'Şifreler eşleşmiyor.',
                      ),
                    ]),
                  ),
                ],
              ),
            ),
            const ExplorerSectionHeader(title: 'Ek Bilgiler & Onaylar'),
            ExplorerDemoContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppFormFieldWrapper(
                    label: 'Biyografi',
                    helperText: 'Kendinizi kısaca tanıtın.',
                    child: AppTextareaField(
                      controller: _bioController,
                      hintText: 'Hakkımda...',
                      minLines: 2,
                      maxLines: 3,
                    ),
                  ),
                  SizedBox(height: spacing.s4),
                  AppFormFieldWrapper(
                    errorText: _termsError,
                    child: AppCheckbox(
                      value: _agreeTerms,
                      label: const Text(
                        'Kullanım Koşullarını ve Gizlilik Politikasını okudum, kabul ediyorum.',
                      ),
                      onChanged: (val) {
                        setState(() {
                          _agreeTerms = val ?? false;
                          if (_agreeTerms) _termsError = null;
                        });
                      },
                    ),
                  ),
                  SizedBox(height: spacing.s3),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Expanded(
                        child: Text(
                          'Yeniliklerden e-posta ile haberdar olmak istiyorum.',
                        ),
                      ),
                      AppSwitch(
                        value: _newsletter,
                        onChanged: (val) => setState(() => _newsletter = val),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: spacing.s4),
            Row(
              children: [
                Expanded(
                  child: AppButton.secondary(
                    onPressed: _handleReset,
                    child: const Text('Temizle'),
                  ),
                ),
                SizedBox(width: spacing.s3),
                Expanded(
                  child: AppButton.primary(
                    isLoading: _isSubmitting,
                    onPressed: _handleSubmit,
                    child: Text(
                      _isSubmitting ? 'Doğrulanıyor...' : 'Kaydı Tamamla',
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
