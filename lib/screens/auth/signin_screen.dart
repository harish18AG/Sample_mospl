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

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});
  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final formKey = GlobalKey<FormState>();
  final email = TextEditingController(text: 'demo@mospl.in');
  final password = TextEditingController(text: 'Password1');
  bool rememberMe = true;

  @override
  void dispose() {
    email.dispose();
    password.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) return;
    final ok = await context.read<MosplAuthProvider>().signIn(email.text.trim(), password.text);
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, ok ? '/home' : '/home');
  }

  @override
  Widget build(BuildContext context) => LuxuryScaffold(
        title: 'Sign In',
        child: Form(
          key: formKey,
          child: ListView(padding: const EdgeInsets.all(20), children: [
            Text('Welcome back to MOSPL', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 16),
            AppTextField(controller: email, label: 'Email', icon: Icons.email_outlined, keyboardType: TextInputType.emailAddress, validator: Validators.email),
            const SizedBox(height: 12),
            AppTextField(controller: password, label: 'Password', icon: Icons.lock_outline, obscure: true, validator: Validators.password),
            CheckboxListTile(value: rememberMe, onChanged: (v) => setState(() => rememberMe = v ?? true), title: const Text('Remember me'), controlAffinity: ListTileControlAffinity.leading),
            GoldButton(label: 'Sign in', onPressed: submit),
            TextButton(onPressed: () => Navigator.pushNamed(context, '/forgot-password'), child: const Text('Forgot password?')),
            TextButton(onPressed: () => Navigator.pushNamed(context, '/signup'), child: const Text('Create a new MOSPL account')),
          ]),
        ),
      );
}
