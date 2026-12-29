import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/pages/bottom_pages/documents_page.dart';
import 'package:vehicle_care_log/pages/bottom_pages/fuel_page.dart';
import 'package:vehicle_care_log/pages/bottom_pages/home_page.dart';
import 'package:vehicle_care_log/pages/bottom_pages/profile_page.dart';
import 'package:vehicle_care_log/pages/bottom_pages/vehicles_page.dart';
import 'package:vehicle_care_log/view_model/fuel_viewmodel.dart';
import 'package:vehicle_care_log/view_model/vehicle_viewmodel.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _currentIndex = 0;

  final _pages = <Widget>[
    const HomePage(),
    BlocProvider(
      create: (context) => VehicleViewmodel(),
      child: const VehiclesPage(),
    ),
    BlocProvider(
      create: (context) => FuelViewmodel(),
      child: const FuelPage(),
    ),
    const DocumentsPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(index: _currentIndex, children: _pages),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (i) => setState(() => _currentIndex = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.directions_car_outlined),
            selectedIcon: Icon(Icons.directions_car_rounded),
            label: 'Vehicles',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_gas_station_outlined),
            selectedIcon: Icon(Icons.local_gas_station_rounded),
            label: 'Fuel',
          ),
          NavigationDestination(
            icon: Icon(Icons.description_outlined),
            selectedIcon: Icon(Icons.description_rounded),
            label: 'Documents',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
