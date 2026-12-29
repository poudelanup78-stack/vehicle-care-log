import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/model/vehicle_model.dart';
import 'package:vehicle_care_log/theme/app_color.dart';
import 'package:vehicle_care_log/theme/app_theme.dart';
import 'package:vehicle_care_log/utils/helpers.dart';
import 'package:vehicle_care_log/utils/my_snackbar.dart';
import 'package:vehicle_care_log/view_model/vehicle_viewmodel.dart';
import 'package:vehicle_care_log/widgets/my_date_field.dart';
import 'package:vehicle_care_log/widgets/my_form_sheet.dart';
import 'package:vehicle_care_log/widgets/my_info_row.dart';
import 'package:vehicle_care_log/widgets/my_operation_button.dart';
import 'package:vehicle_care_log/widgets/my_pill.dart';
import 'package:vehicle_care_log/widgets/my_textfield.dart';

class VehiclesPage extends StatelessWidget {
  const VehiclesPage({super.key});

  IconData _icon(String type) => type == 'Car'
      ? Icons.directions_car_rounded
      : type == 'Scooter'
          ? Icons.electric_moped_rounded
          : Icons.two_wheeler;

  Future<void> _add(BuildContext context) async {
    final v = await showFormSheet<Vehicle>(context, const VehicleForm());
    if (v == null || !context.mounted) return;
    context.read<VehicleViewmodel>().addVehicle(v);
    showMySnackBar(context, '${v.name} added');
  }

  @override
  Widget build(BuildContext context) {
    final vehicles = context.watch<VehicleViewmodel>().state;
    return Scaffold(
      floatingActionButton: MyOperationButton(onPressed: () => _add(context)),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Text('My vehicles', style: heading(24)),
        const SizedBox(height: 18),
        for (final v in vehicles)
          MyInfoRow(
            icon: _icon(v.type),
            color: teal,
            title: v.name,
            subtitle: '${v.reg} - ${groupDigits(v.odo)} km',
            trailing: MyPill(v.type, teal),
          ),
        const SizedBox(height: 80),
      ]),
    );
  }
}

class VehicleForm extends StatefulWidget {
  const VehicleForm({super.key});

  @override
  State<VehicleForm> createState() => _VehicleFormState();
}

class _VehicleFormState extends State<VehicleForm> {
  final _key = GlobalKey<FormState>();
  String _type = 'Motorcycle';
  String _name = '', _model = '', _reg = '';
  int _odo = 0;

  void _save() {
    if (!_key.currentState!.validate()) return;
    _key.currentState!.save();
    Navigator.pop(context, Vehicle(_name, _model, _reg, _odo, _type));
  }

  @override
  Widget build(BuildContext context) {
    return MyFormSheet(
      title: 'Add vehicle',
      saveLabel: 'Save vehicle',
      formKey: _key,
      onSave: _save,
      children: [
        Wrap(spacing: 8, children: [
          for (final t in const ['Motorcycle', 'Scooter', 'Car'])
            ChoiceChip(
              label: Text(t),
              selected: _type == t,
              selectedColor: tealSoft,
              onSelected: (_) => setState(() => _type = t),
            ),
        ]),
        const SizedBox(height: 16),
        MyTextField(label: 'Vehicle name', icon: Icons.directions_car_outlined, onSaved: (v) => _name = v),
        MyTextField(label: 'Model', icon: Icons.label_outline, onSaved: (v) => _model = v),
        MyTextField(label: 'Registration number', icon: Icons.confirmation_number_outlined, onSaved: (v) => _reg = v),
        MyTextField(
            label: 'Odometer (km)',
            icon: Icons.speed,
            keyboard: TextInputType.number,
            validator: positiveNumber,
            onSaved: (v) => _odo = double.parse(v).round()),
        MyDateField(label: 'Bluebook expiry', onChanged: (_) {}),
        MyDateField(label: 'Insurance expiry', onChanged: (_) {}),
      ],
    );
  }
}
