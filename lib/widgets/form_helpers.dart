import 'package:material_ui/material_ui.dart';

import '../theme.dart';

const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

String fmtDate(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')} ${_months[d.month - 1]} ${d.year}';

String group(int v) {
  final s = v.toString();
  final buf = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
    buf.write(s[i]);
  }
  return buf.toString();
}

String money(num v) => 'Rs ${group(v.round())}';

String? required(String? v) =>
    (v ?? '').trim().isEmpty ? 'This field is required' : null;

String? positiveNumber(String? v) {
  final n = double.tryParse((v ?? '').trim());
  return (n == null || n <= 0) ? 'Enter a number greater than 0' : null;
}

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

class FormSheet extends StatelessWidget {
  final String title;
  final String saveLabel;
  final GlobalKey<FormState> formKey;
  final List<Widget> children;
  final VoidCallback onSave;
  const FormSheet({
    super.key,
    required this.title,
    required this.saveLabel,
    required this.formKey,
    required this.children,
    required this.onSave,
  });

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
            FilledButton(onPressed: onSave, child: Text(saveLabel)),
          ],
        ),
      ),
    ),
  );
}

class FormTextField extends StatelessWidget {
  final String label;
  final IconData icon;
  final TextInputType? keyboard;
  final String? Function(String?)? validator;
  final void Function(String) onSaved;
  const FormTextField({
    super.key,
    required this.label,
    required this.icon,
    required this.onSaved,
    this.keyboard,
    this.validator,
  });

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: TextFormField(
      keyboardType: keyboard,
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
      validator: validator ?? required,
      onSaved: (v) => onSaved((v ?? '').trim()),
    ),
  );
}

class DateField extends StatelessWidget {
  final String label;
  final ValueChanged<DateTime> onChanged;
  const DateField({super.key, required this.label, required this.onChanged});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: FormField<DateTime>(
      validator: (v) => v == null ? 'Select a date' : null,
      builder: (state) => InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () async {
          final picked = await showDatePicker(
            context: context,
            initialDate: state.value ?? DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2100),
          );
          if (picked != null) {
            state.didChange(picked);
            onChanged(picked);
          }
        },
        child: InputDecorator(
          decoration: InputDecoration(
            labelText: label,
            prefixIcon: const Icon(Icons.calendar_today_outlined),
            errorText: state.errorText,
          ),
          child: Text(
            state.value == null ? 'Select date' : fmtDate(state.value!),
          ),
        ),
      ),
    ),
  );
}
