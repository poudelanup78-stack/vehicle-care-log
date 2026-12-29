import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/utils/helpers.dart';

class MyTextField extends StatelessWidget {
  const MyTextField(
      {super.key,
      required this.label,
      required this.icon,
      required this.onSaved,
      this.keyboard,
      this.validator});

  final String label;
  final IconData icon;
  final TextInputType? keyboard;
  final String? Function(String?)? validator;
  final void Function(String) onSaved;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 14),
        child: TextFormField(
          keyboardType: keyboard,
          decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
          validator: validator ?? requiredField,
          onSaved: (v) => onSaved((v ?? '').trim()),
        ),
      );
}
