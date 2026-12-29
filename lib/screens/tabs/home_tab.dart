import 'package:material_ui/material_ui.dart';
import '../../theme.dart';
import '../../widgets/common.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(padding: const EdgeInsets.all(20), children: [
      Text('Namaste, Ram', style: heading(24)),
      const SizedBox(height: 10),
      const Align(
        alignment: Alignment.centerLeft,
        child: Chip(
          avatar: Icon(Icons.two_wheeler, size: 18, color: teal),
          label: Text('Honda Shine - Ba 45 Pa 1234'),
          backgroundColor: tealSoft,
          side: BorderSide.none,
        ),
      ),
      const SizedBox(height: 14),
      Container(
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [teal, tealDark]),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('This month\'s spending',
              style: TextStyle(color: Colors.white70)),
          const SizedBox(height: 6),
          Text('Rs 8,450', style: heading(34, color: Colors.white)),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: LinearProgressIndicator(
                value: 5200 / 8450,
                minHeight: 8,
                backgroundColor: Colors.white24,
                color: Colors.white),
          ),
          const SizedBox(height: 10),
          const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Fuel Rs 5,200', style: TextStyle(color: Colors.white)),
            Text('Service Rs 3,250', style: TextStyle(color: Colors.white)),
          ]),
        ]),
      ),
      const SectionTitle('Reminders'),
      InfoRow(
          icon: Icons.build_rounded,
          color: amber,
          title: 'Next service',
          subtitle: '31 Dec 2026',
          trailing: const Pill('Due in 5 days', amber)),
      InfoRow(
          icon: Icons.shield_outlined,
          color: danger,
          title: 'Insurance',
          subtitle: 'Expired 24 Dec 2026',
          trailing: const Pill('Overdue 2 days', danger)),
      InfoRow(
          icon: Icons.description_outlined,
          color: okGreen,
          title: 'Bluebook',
          subtitle: 'Valid till 12 Mar 2027',
          trailing: const Pill('Valid', okGreen)),
      const SectionTitle('Recent activity'),
      const InfoRow(
          icon: Icons.local_gas_station_rounded,
          color: teal,
          title: 'Fuel fill-up',
          subtitle: '23 Dec 2026 - 8.1 L',
          trailing: Text('Rs 1,300', style: TextStyle(fontWeight: FontWeight.w700))),
      const InfoRow(
          icon: Icons.build_rounded,
          color: teal,
          title: 'Brake pad replacement',
          subtitle: '08 Dec 2026 - 12,540 km',
          trailing: Text('Rs 3,250', style: TextStyle(fontWeight: FontWeight.w700))),
    ]);
  }
}
