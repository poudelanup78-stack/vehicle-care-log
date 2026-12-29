import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/model/fuel_model.dart';
import 'package:vehicle_care_log/theme/app_color.dart';
import 'package:vehicle_care_log/theme/app_theme.dart';
import 'package:vehicle_care_log/utils/helpers.dart';
import 'package:vehicle_care_log/utils/my_snackbar.dart';
import 'package:vehicle_care_log/view_model/fuel_viewmodel.dart';
import 'package:vehicle_care_log/widgets/my_date_field.dart';
import 'package:vehicle_care_log/widgets/my_form_sheet.dart';
import 'package:vehicle_care_log/widgets/my_info_row.dart';
import 'package:vehicle_care_log/widgets/my_operation_button.dart';
import 'package:vehicle_care_log/widgets/my_section_title.dart';
import 'package:vehicle_care_log/widgets/my_textfield.dart';

class FuelPage extends StatelessWidget {
  const FuelPage({super.key});

  Future<void> _add(BuildContext context) async {
    final f = await showFormSheet<FuelEntry>(context, const FuelForm());
    if (f == null || !context.mounted) return;
    context.read<FuelViewmodel>().addFill(f);
    showMySnackBar(context, 'Fill-up added');
  }

  Widget _stat(String value, String label) => Expanded(
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: tealSoft, borderRadius: BorderRadius.circular(16)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            FittedBox(fit: BoxFit.scaleDown, child: Text(value, style: heading(17, color: teal))),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 12, color: Colors.black54)),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<FuelViewmodel>();
    return Scaffold(
      floatingActionButton: MyOperationButton(onPressed: () => _add(context)),
      body: ListView(padding: const EdgeInsets.all(20), children: [
        Text('Fuel log', style: heading(24)),
        const SizedBox(height: 18),
        Row(children: [
          _stat('${vm.totalLitres.toStringAsFixed(1)} L', 'Total litres'),
          const SizedBox(width: 10),
          _stat(money(vm.totalSpent), 'Total spent'),
          const SizedBox(width: 10),
          _stat(money(vm.averagePerFill), 'Avg per fill'),
        ]),
        const MySectionTitle('Fill-ups'),
        for (final f in vm.state)
          MyInfoRow(
            icon: Icons.local_gas_station_rounded,
            color: teal,
            title: fmtDate(f.date),
            subtitle: '${f.litres} L - Rs ${f.price.toStringAsFixed(0)}/L - ${groupDigits(f.odo)} km',
            trailing: Text(money(f.total), style: const TextStyle(fontWeight: FontWeight.w700)),
          ),
        const SizedBox(height: 80),
      ]),
    );
  }
}

class FuelForm extends StatefulWidget {
  const FuelForm({super.key});

  @override
  State<FuelForm> createState() => _FuelFormState();
}

class _FuelFormState extends State<FuelForm> {
  final _key = GlobalKey<FormState>();
  DateTime? _date;
  double _litres = 0, _price = 0;
  int _odo = 0;

  void _save() {
    if (!_key.currentState!.validate()) return;
    _key.currentState!.save();
    Navigator.pop(context, FuelEntry(_date!, _litres, _price, _odo));
  }

  @override
  Widget build(BuildContext context) {
    const decimal = TextInputType.numberWithOptions(decimal: true);
    return MyFormSheet(
      title: 'Add fill-up',
      saveLabel: 'Save fill-up',
      formKey: _key,
      onSave: _save,
      children: [
        MyDateField(label: 'Date', onChanged: (d) => _date = d),
        MyTextField(label: 'Litres', icon: Icons.water_drop_outlined, keyboard: decimal, validator: positiveNumber, onSaved: (v) => _litres = double.parse(v)),
        MyTextField(label: 'Price per litre (Rs)', icon: Icons.payments_outlined, keyboard: decimal, validator: positiveNumber, onSaved: (v) => _price = double.parse(v)),
        MyTextField(label: 'Odometer (km)', icon: Icons.speed, keyboard: TextInputType.number, validator: positiveNumber, onSaved: (v) => _odo = double.parse(v).round()),
      ],
    );
  }
}
