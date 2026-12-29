import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/theme/app_color.dart';

void showMySnackBar(BuildContext context, String message, {bool error = false}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(message),
      backgroundColor: error ? danger : teal,
      behavior: SnackBarBehavior.floating,
    ));
}
