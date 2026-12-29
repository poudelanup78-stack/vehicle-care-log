import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/utils/helpers.dart';

class MyDateField extends StatelessWidget {
  const MyDateField({super.key, required this.label, required this.onChanged});

  final String label;
  final ValueChanged<DateTime> onChanged;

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
                  errorText: state.errorText),
              child: Text(state.value == null
                  ? 'Select date'
                  : fmtDate(state.value!)),
            ),
          ),
        ),
      );
}
