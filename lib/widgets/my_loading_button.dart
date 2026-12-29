import 'package:material_ui/material_ui.dart';

/// Button that shows a spinner while its async action runs.
class MyLoadingButton extends StatefulWidget {
  const MyLoadingButton({super.key, required this.label, required this.onPressed});

  final String label;
  final Future<void> Function() onPressed;

  @override
  State<MyLoadingButton> createState() => _MyLoadingButtonState();
}

class _MyLoadingButtonState extends State<MyLoadingButton> {
  bool _loading = false;

  Future<void> _tap() async {
    setState(() => _loading = true);
    try {
      await widget.onPressed();
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) => FilledButton(
        onPressed: _loading ? null : _tap,
        child: _loading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
            : Text(widget.label),
      );
}
