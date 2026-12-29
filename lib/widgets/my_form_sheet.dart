import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/theme/app_theme.dart';
import 'package:vehicle_care_log/widgets/my_button.dart';

/// Opens a form inside a bottom sheet and returns whatever the form pops.
Future<T?> showFormSheet<T>(BuildContext context, Widget form) =>
    showModalBottomSheet<T>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (_) => form,
    );

class MyFormSheet extends StatelessWidget {
  const MyFormSheet(
      {super.key,
      required this.title,
      required this.saveLabel,
      required this.formKey,
      required this.children,
      required this.onSave});

  final String title;
  final String saveLabel;
  final GlobalKey<FormState> formKey;
  final List<Widget> children;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 24),
          child: Form(
            key: formKey,
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: heading(20)),
                  const SizedBox(height: 18),
                  ...children,
                  const SizedBox(height: 6),
                  MyButton(label: saveLabel, onPressed: onSave),
                ]),
          ),
        ),
      );
}
