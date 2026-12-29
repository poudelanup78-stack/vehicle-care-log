import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/theme/app_color.dart';
import 'package:vehicle_care_log/theme/app_theme.dart';

/// Teal header with a white rounded sheet, used by Sign in and Sign up.
class MyAuthShell extends StatelessWidget {
  const MyAuthShell(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.child});

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: teal,
        body: SafeArea(
          bottom: false,
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 28, 28, 28),
              child: Row(children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16)),
                  child: const Icon(Icons.build_rounded, color: teal),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title, style: heading(24, color: Colors.white)),
                    const SizedBox(height: 4),
                    Text(subtitle, style: const TextStyle(color: Colors.white70)),
                  ]),
                ),
              ]),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(32))),
                child: SingleChildScrollView(
                    padding: const EdgeInsets.all(28), child: child),
              ),
            ),
          ]),
        ),
      );
}
