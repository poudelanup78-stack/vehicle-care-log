import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/theme/app_theme.dart';

class MySectionTitle extends StatelessWidget {
  const MySectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(0, 22, 0, 12),
        child: Text(text, style: heading(17)),
      );
}
