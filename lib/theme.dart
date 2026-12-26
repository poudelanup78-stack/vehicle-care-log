import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

const teal = Color(0xFF0F7B7B);
const tealDark = Color(0xFF0A5555);
const tealSoft = Color(0xFFE3F2F1);
const ink = Color(0xFF16302F);
const amber = Color(0xFFE59A0E);
const danger = Color(0xFFD64545);
const okGreen = Color(0xFF2E9E5B);
const border = Color(0xFFE2EBEA);

/// Headings use Sora; everything else uses Inter (set in the theme).
TextStyle heading(double size, {Color color = ink}) =>
    GoogleFonts.sora(fontSize: size, fontWeight: FontWeight.w700, color: color);

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    fontFamily: GoogleFonts.inter().fontFamily,
    colorScheme: ColorScheme.fromSeed(seedColor: teal, primary: teal),
  );
  return base.copyWith(
    scaffoldBackgroundColor: Colors.white,
    textTheme: base.textTheme.apply(bodyColor: ink, displayColor: ink),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF6FAF9),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: border),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: teal,
        minimumSize: const Size.fromHeight(54),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: tealSoft,
      labelTextStyle: WidgetStateProperty.all(
        const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
      ),
    ),
  );
}
