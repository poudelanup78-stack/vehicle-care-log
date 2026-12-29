import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vehicle_care_log/model/vehicle_model.dart';

class VehicleViewmodel extends Cubit<List<Vehicle>> {
  VehicleViewmodel()
    : super(const [
        Vehicle('Honda Shine', 'SP 125', 'Ba 45 Pa 1234', 12910, 'Motorcycle'),
        Vehicle('Suzuki Access 125', 'Access', 'Ba 60 Pa 7788', 6420, 'Scooter'),
        Vehicle('Hyundai i10', 'Grand i10', 'Ba 12 Cha 5521', 38200, 'Car'),
      ]);

  void addVehicle(Vehicle vehicle) => emit([vehicle, ...state]);
}
