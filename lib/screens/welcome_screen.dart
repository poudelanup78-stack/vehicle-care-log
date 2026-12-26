import 'package:material_ui/material_ui.dart';

import '../theme.dart';
import 'onboarding_screen.dart';
import 'sign_in_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [teal, tealDark],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -80,
              right: -60,
              child: CircleAvatar(
                radius: 140,
                backgroundColor: Colors.white.withValues(alpha: .07),
              ),
            ),
            Positioned(
              bottom: 120,
              left: -90,
              child: CircleAvatar(
                radius: 120,
                backgroundColor: Colors.white.withValues(alpha: .06),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Spacer(flex: 3),
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(26),
                      ),
                      child: const Icon(
                        Icons.build_rounded,
                        size: 42,
                        color: teal,
                      ),
                    ),
                    const SizedBox(height: 32),
                    Text(
                      'Vehicle\nCare Log',
                      style: heading(42, color: Colors.white),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Services, fuel and documents for every vehicle you own, in one place.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                    const Spacer(flex: 4),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: teal,
                      ),
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const OnboardingScreen(),
                        ),
                      ),
                      child: const Text('Get started'),
                    ),
                    const SizedBox(height: 6),
                    Center(
                      child: TextButton(
                        style: TextButton.styleFrom(
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SignInScreen(),
                          ),
                        ),
                        child: const Text('I already have an account'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
