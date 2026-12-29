import 'package:material_ui/material_ui.dart';

import '../../theme.dart';
import '../../widgets/common.dart';
import '../../widgets/form_helpers.dart';

class FuelEntry {
  final DateTime date;
  final double litres;
  final double price;
  final int odo;
  const FuelEntry(this.date, this.litres, this.price, this.odo);
  double get total => litres * price;
}

class FuelTab extends StatefulWidget {
  const FuelTab({super.key});

  @override
  State<FuelTab> createState() => _FuelTabState();
}

class _FuelTabState extends State<FuelTab> {
  final List<FuelEntry> _fills = [
    FuelEntry(DateTime(2026, 12, 23), 8.1, 160, 12910),
    FuelEntry(DateTime(2026, 12, 19), 8.2, 160, 12700),
    FuelEntry(DateTime(2026, 12, 15), 8.1, 160, 12520),
    FuelEntry(DateTime(2026, 12, 11), 8.1, 160, 12350),
  ];

  double get _litres => _fills.fold(0, (s, f) => s + f.litres);
  double get _spent => _fills.fold(0, (s, f) => s + f.total);

  Future<void> _add() async {
    final f = await showFormSheet<FuelEntry>(context, const FuelForm());
    if (f == null) return;
    setState(() {
      _fills.add(f);
      _fills.sort((a, b) => b.date.compareTo(a.date));
    });
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Fill-up added')));
    }
  }

  Widget _stat(String value, String label) => Expanded(
    child: Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tealSoft,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(value, style: heading(17, color: teal)),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontSize: 12, color: Colors.black54),
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final avg = _fills.isEmpty ? 0 : _spent / _fills.length;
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
          Text('Fuel log', style: heading(24)),
          const SizedBox(height: 18),
          Row(
            children: [
              _stat('${_litres.toStringAsFixed(1)} L', 'Total litres'),
              const SizedBox(width: 10),
              _stat(money(_spent), 'Total spent'),
              const SizedBox(width: 10),
              _stat(money(avg), 'Avg per fill'),
            ],
          ),
          const SectionTitle('Fill-ups'),
          for (final f in _fills)
            InfoRow(
              icon: Icons.local_gas_station_rounded,
              color: teal,
              title: fmtDate(f.date),
              subtitle:
                  '${f.litres} L - Rs ${f.price.toStringAsFixed(0)}/L - ${group(f.odo)} km',
              trailing: Text(
                money(f.total),
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          const SizedBox(height: 80),
        ],
      ),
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
    return FormSheet(
      title: 'Add fill-up',
      saveLabel: 'Save fill-up',
      formKey: _key,
      onSave: _save,
      children: [
        DateField(label: 'Date', onChanged: (d) => _date = d),
        FormTextField(
          label: 'Litres',
          icon: Icons.water_drop_outlined,
          keyboard: decimal,
          validator: positiveNumber,
          onSaved: (v) => _litres = double.parse(v),
        ),
        FormTextField(
          label: 'Price per litre (Rs)',
          icon: Icons.payments_outlined,
          keyboard: decimal,
          validator: positiveNumber,
          onSaved: (v) => _price = double.parse(v),
        ),
        FormTextField(
          label: 'Odometer (km)',
          icon: Icons.speed,
          keyboard: TextInputType.number,
          validator: positiveNumber,
          onSaved: (v) => _odo = double.parse(v).round(),
        ),
      ],
    );
  }
}
