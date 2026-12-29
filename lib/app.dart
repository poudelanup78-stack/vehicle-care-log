import 'package:material_ui/material_ui.dart';
import 'package:vehicle_care_log/pages/welcome_page.dart';
import 'package:vehicle_care_log/theme/app_theme.dart';

/// Removes the large Android "stretch" effect when scrolling past the end.
class NoStretchScrollBehavior extends MaterialScrollBehavior {
  const NoStretchScrollBehavior();

  @override
  Widget buildOverscrollIndicator(
    BuildContext context,
    Widget child,
    ScrollableDetails details,
  ) => child;

  @override
  ScrollPhysics getScrollPhysics(BuildContext context) =>
      const ClampingScrollPhysics();
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Vehicle Care Log',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      scrollBehavior: const NoStretchScrollBehavior(),
      home: const WelcomePage(),
    );
  }
}
