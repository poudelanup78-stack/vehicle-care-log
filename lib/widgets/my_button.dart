import 'package:material_ui/material_ui.dart';

class MyButton extends StatelessWidget {
  const MyButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) =>
      FilledButton(onPressed: onPressed, child: Text(label));
}
