/// MOSPL - Premium AI-integrated leather commerce app.
/// Production Flutter source for the onlinemadras.com mobile experience.
/// Expanded implementation coverage for customer, admin, Firebase, and Jenny AI flows.
/// Keep Firebase-ready logic and dummy-data fallbacks compatible across environments.
/// Customer-facing commerce amounts should render in Indian Rupees (INR).

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/utils/validators.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/app_text_field.dart';
import '../../widgets/luxury_widgets.dart';
import '../../widgets/password_strength_indicator.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final mobile = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();
  bool terms = false;

  @override
  void initState() {
    super.initState();
    password.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    mobile.dispose();
    password.dispose();
    confirm.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate() || !terms) return;
    await context.read<MosplAuthProvider>().signUp(name.text.trim(), email.text.trim(), mobile.text.trim(), password.text);
    if (mounted) Navigator.pushReplacementNamed(context, '/otp-verification');
  }

  @override
  Widget build(BuildContext context) => LuxuryScaffold(
        title: 'Sign Up',
        child: Form(
          key: formKey,
          child: ListView(padding: const EdgeInsets.all(20), children: [
            Text('Create your MOSPL account', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            AppTextField(controller: name, label: 'Full name', icon: Icons.person_outline, validator: (v) => Validators.requiredText(v, label: 'Full name')),
            const SizedBox(height: 12),
            AppTextField(controller: email, label: 'Email', icon: Icons.email_outlined, keyboardType: TextInputType.emailAddress, validator: Validators.email),
            const SizedBox(height: 12),
            AppTextField(controller: mobile, label: 'Mobile', icon: Icons.phone_outlined, keyboardType: TextInputType.phone, validator: Validators.mobile),
            const SizedBox(height: 12),
            AppTextField(controller: password, label: 'Password', icon: Icons.lock_outline, obscure: true, validator: Validators.password),
            const SizedBox(height: 8),
            PasswordStrengthIndicator(password: password.text),
            const SizedBox(height: 12),
            AppTextField(controller: confirm, label: 'Confirm password', icon: Icons.verified_user_outlined, obscure: true, validator: (v) => v == password.text ? null : 'Passwords do not match'),
            CheckboxListTile(value: terms, onChanged: (v) => setState(() => terms = v ?? false), title: const Text('I agree to MOSPL Terms & Conditions'), controlAffinity: ListTileControlAffinity.leading),
            GoldButton(label: 'Create account', onPressed: terms ? submit : null),
          ]),
        ),
      );
}
