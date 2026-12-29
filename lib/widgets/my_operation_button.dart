import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/theme/app_color.dart';

/// Round floating "add" button used on the Vehicles and Fuel pages.
class MyOperationButton extends StatelessWidget {
  const MyOperationButton({super.key, this.icon = Icons.add, required this.onPressed});

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) => FloatingActionButton(
        backgroundColor: teal,
        foregroundColor: Colors.white,
        onPressed: onPressed,
        child: Icon(icon),
      );
}
