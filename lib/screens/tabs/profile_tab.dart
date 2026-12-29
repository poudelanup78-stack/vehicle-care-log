import 'package:material_ui/material_ui.dart';

import '../../theme.dart';
import '../welcome_screen.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Profile', style: heading(24)),
        const SizedBox(height: 24),
        const Center(
          child: CircleAvatar(
            radius: 44,
            backgroundColor: tealSoft,
            child: Icon(Icons.person_rounded, size: 48, color: teal),
          ),
        ),
        const SizedBox(height: 14),
        Center(child: Text('Ram Sharma', style: heading(20))),
        const Center(
          child: Text(
            'ram.sharma@email.com',
            style: TextStyle(color: Colors.black54),
          ),
        ),
        const SizedBox(height: 28),
        const ListTile(
          leading: Icon(Icons.notifications_none),
          title: Text('Notifications'),
        ),
        const ListTile(
          leading: Icon(Icons.lock_outline),
          title: Text('Change password'),
        ),
        const ListTile(
          leading: Icon(Icons.help_outline),
          title: Text('Help and support'),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: danger,
            minimumSize: const Size.fromHeight(52),
            side: const BorderSide(color: danger),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
          onPressed: () => Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const WelcomeScreen()),
            (_) => false,
          ),
          icon: const Icon(Icons.logout),
          label: const Text('Sign out'),
        ),
      ],
    );
  }
}
