import 'package:material_ui/material_ui.dart';

import '../../theme.dart';
import '../../widgets/common.dart';

class DocumentsTab extends StatefulWidget {
  const DocumentsTab({super.key});

  @override
  State<DocumentsTab> createState() => _DocumentsTabState();
}

class _DocumentsTabState extends State<DocumentsTab> {
  final _remind = [true, true];

  Widget _card(
    int i,
    IconData icon,
    Color color,
    String name,
    String expiry,
    String days,
    String status,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              Pill(status, color),
            ],
          ),
          const SizedBox(height: 10),
          Text(days, style: heading(26, color: color)),
          Text(expiry, style: const TextStyle(color: Colors.black54)),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text('Remind me'),
              const Spacer(),
              Switch(
                value: _remind[i],
                activeTrackColor: teal,
                onChanged: (v) => setState(() => _remind[i] = v),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Documents', style: heading(24)),
        const SizedBox(height: 18),
        _card(
          0,
          Icons.description_outlined,
          okGreen,
          'Bluebook',
          'Expires 12 Mar 2027',
          '76 days left',
          'Valid',
        ),
        _card(
          1,
          Icons.shield_outlined,
          danger,
          'Insurance',
          'Expired 24 Dec 2026',
          '2 days overdue',
          'Expired',
        ),
        const Text(
          'Alerts are sent 30, 7 and 1 day before expiry.',
          style: TextStyle(color: Colors.black54, fontSize: 13),
        ),
      ],
    );
  }
}
