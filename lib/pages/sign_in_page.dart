import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/pages/dashboard_page.dart';
import 'package:vehicle_care_log/pages/sign_up_page.dart';
import 'package:vehicle_care_log/utils/helpers.dart';
import 'package:vehicle_care_log/widgets/my_auth_shell.dart';
import 'package:vehicle_care_log/widgets/my_loading_button.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hidden = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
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
      title: 'Welcome back',
      subtitle: 'Sign in to see your vehicles',
      child: Form(
        key: _formKey,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
                onPressed: () {}, child: const Text('Forgot password?')),
          ),
          const SizedBox(height: 8),
          MyLoadingButton(label: 'Sign in', onPressed: _submit),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            const Text("Don't have an account?"),
            TextButton(
              onPressed: () => Navigator.pushReplacement(context,
                  MaterialPageRoute<void>(builder: (_) => const SignUpPage())),
              child: const Text('Sign up'),
            ),
          ]),
        ]),
      ),
    );
  }
}
