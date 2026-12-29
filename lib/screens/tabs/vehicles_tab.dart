import 'package:material_ui/material_ui.dart';

import '../../theme.dart';
import '../../widgets/common.dart';
import '../../widgets/form_helpers.dart';

class Vehicle {
  final String name;
  final String model;
  final String reg;
  final int odo;
  final String type;
  const Vehicle(this.name, this.model, this.reg, this.odo, this.type);
}

class VehiclesTab extends StatefulWidget {
  const VehiclesTab({super.key});

  @override
  State<VehiclesTab> createState() => _VehiclesTabState();
}

class _VehiclesTabState extends State<VehiclesTab> {
  final List<Vehicle> _vehicles = [
    const Vehicle(
      'Honda Shine',
      'SP 125',
      'Ba 45 Pa 1234',
      12910,
      'Motorcycle',
    ),
    const Vehicle(
      'Suzuki Access 125',
      'Access',
      'Ba 60 Pa 7788',
      6420,
      'Scooter',
    ),
    const Vehicle('Hyundai i10', 'Grand i10', 'Ba 12 Cha 5521', 38200, 'Car'),
  ];

  IconData _icon(String type) => type == 'Car'
      ? Icons.directions_car_rounded
      : type == 'Scooter'
      ? Icons.electric_moped_rounded
      : Icons.two_wheeler;

  Future<void> _add() async {
    final v = await showFormSheet<Vehicle>(context, const VehicleForm());
    if (v == null) return;
    setState(() => _vehicles.insert(0, v));
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('${v.name} added')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        backgroundColor: teal,
        foregroundColor: Colors.white,
        onPressed: _add,
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('My vehicles', style: heading(24)),
          const SizedBox(height: 18),
          for (final v in _vehicles)
            InfoRow(
              icon: _icon(v.type),
              color: teal,
              title: v.name,
              subtitle: '${v.reg} - ${group(v.odo)} km',
              trailing: Pill(v.type, teal),
            ),
          const SizedBox(height: 80),
        ],
      ),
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
    return FormSheet(
      title: 'Add vehicle',
      saveLabel: 'Save vehicle',
      formKey: _key,
      onSave: _save,
      children: [
        Wrap(
          spacing: 8,
          children: [
            for (final t in const ['Motorcycle', 'Scooter', 'Car'])
              ChoiceChip(
                label: Text(t),
                selected: _type == t,
                selectedColor: tealSoft,
                onSelected: (_) => setState(() => _type = t),
              ),
          ],
        ),
        const SizedBox(height: 16),
        FormTextField(
          label: 'Vehicle name',
          icon: Icons.directions_car_outlined,
          onSaved: (v) => _name = v,
        ),
        FormTextField(
          label: 'Model',
          icon: Icons.label_outline,
          onSaved: (v) => _model = v,
        ),
        FormTextField(
          label: 'Registration number',
          icon: Icons.confirmation_number_outlined,
          onSaved: (v) => _reg = v,
        ),
        FormTextField(
          label: 'Odometer (km)',
          icon: Icons.speed,
          keyboard: TextInputType.number,
          validator: positiveNumber,
          onSaved: (v) => _odo = double.parse(v).round(),
        ),
        DateField(label: 'Bluebook expiry', onChanged: (_) {}),
        DateField(label: 'Insurance expiry', onChanged: (_) {}),
      ],
    );
  }
}
