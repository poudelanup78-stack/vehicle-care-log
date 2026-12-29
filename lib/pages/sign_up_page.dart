import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/pages/dashboard_page.dart';
import 'package:vehicle_care_log/pages/sign_in_page.dart';
import 'package:vehicle_care_log/utils/helpers.dart';
import 'package:vehicle_care_log/widgets/my_auth_shell.dart';
import 'package:vehicle_care_log/widgets/my_loading_button.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _hidden = true;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    // Firebase Authentication will replace this in the next sprint.
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute<void>(builder: (_) => const DashboardPage()),
        (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    return MyAuthShell(
      title: 'Create account',
      subtitle: 'Keep all vehicle records in one place',
      child: Form(
        key: _formKey,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          TextFormField(
            controller: _name,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(
                labelText: 'Full name', prefixIcon: Icon(Icons.person_outline)),
            validator: (v) =>
                (v ?? '').trim().isEmpty ? 'Enter your full name' : null,
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _email,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
                labelText: 'Email', prefixIcon: Icon(Icons.mail_outline)),
            validator: (v) => emailPattern.hasMatch(v?.trim() ?? '')
                ? null
                : 'Enter a valid email address',
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _password,
            obscureText: _hidden,
            decoration: InputDecoration(
              labelText: 'Password',
              prefixIcon: const Icon(Icons.lock_outline),
              suffixIcon: IconButton(
                icon: Icon(_hidden
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined),
                onPressed: () => setState(() => _hidden = !_hidden),
              ),
            ),
            validator: (v) => (v ?? '').length >= 8
                ? null
                : 'Password must be at least 8 characters',
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _confirm,
            obscureText: _hidden,
            decoration: const InputDecoration(
                labelText: 'Confirm password',
                prefixIcon: Icon(Icons.lock_outline)),
            validator: (v) =>
                v == _password.text ? null : 'Passwords do not match',
          ),
          const SizedBox(height: 24),
          MyLoadingButton(label: 'Create account', onPressed: _submit),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text('Already have an account?'),
            TextButton(
              onPressed: () => Navigator.pushReplacement(context,
                  MaterialPageRoute<void>(builder: (_) => const SignInPage())),
              child: const Text('Sign in'),
            ),
          ]),
        ]),
      ),
    );
  }
}
