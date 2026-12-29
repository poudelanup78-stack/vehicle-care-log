import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/pages/welcome_page.dart';
import 'package:vehicle_care_log/theme/app_color.dart';
import 'package:vehicle_care_log/theme/app_theme.dart';
import 'package:vehicle_care_log/widgets/my_outlined_button.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(20), children: [
      Text('Profile', style: heading(24)),
      const SizedBox(height: 24),
      const Center(
        child: CircleAvatar(
            radius: 44,
            backgroundColor: tealSoft,
            child: Icon(Icons.person_rounded, size: 48, color: teal)),
      ),
      const SizedBox(height: 14),
      Center(child: Text('Ram Sharma', style: heading(20))),
      const Center(
          child: Text('ram.sharma@email.com', style: TextStyle(color: Colors.black54))),
      const SizedBox(height: 28),
      const ListTile(leading: Icon(Icons.notifications_none), title: Text('Notifications')),
      const ListTile(leading: Icon(Icons.lock_outline), title: Text('Change password')),
      const ListTile(leading: Icon(Icons.help_outline), title: Text('Help and support')),
      const SizedBox(height: 12),
      MyOutlinedButton(
        label: 'Sign out',
        icon: Icons.logout,
        color: danger,
        onPressed: () => Navigator.pushAndRemoveUntil(
            context, MaterialPageRoute<void>(builder: (_) => const WelcomePage()), (_) => false),
      ),
    ]);
  }
}
