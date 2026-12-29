import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vehicle_care_log/model/fuel_model.dart';

class FuelViewmodel extends Cubit<List<FuelEntry>> {
  FuelViewmodel()
    : super([
        FuelEntry(DateTime(2026, 12, 23), 8.1, 160, 12910),
        FuelEntry(DateTime(2026, 12, 19), 8.2, 160, 12700),
        FuelEntry(DateTime(2026, 12, 15), 8.1, 160, 12520),
        FuelEntry(DateTime(2026, 12, 11), 8.1, 160, 12350),
      ]);

  double get totalLitres => state.fold(0.0, (sum, f) => sum + f.litres);

  double get totalSpent => state.fold(0.0, (sum, f) => sum + f.total);

  double get averagePerFill => state.isEmpty ? 0 : totalSpent / state.length;

  void addFill(FuelEntry entry) {
    final updated = [...state, entry]
      ..sort((a, b) => b.date.compareTo(a.date));
    emit(updated);
  }
}
