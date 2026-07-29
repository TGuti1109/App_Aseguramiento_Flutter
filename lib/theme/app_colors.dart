import 'package:flutter/material.dart';

/// Paleta calcada de los tokens CSS del prototipo (:root y :root[data-theme="dark"]).
/// Verde institucional del cliente, sin aclarar ni oscurecer.
class AppColors {
  AppColors._();

  static const green800 = Color(0xFF73A234);
  static const green700 = Color(0xFF73A234);
  static const green600 = Color(0xFF8CC63F);
  static const green500 = Color(0xFF95CB4E);
  static const onGreen = Color(0xFF1B2B12);

  static const red600 = Color(0xFFC8383D);
  static const amber600 = Color(0xFFA8700F);
  static const blue600 = Color(0xFF2464B0);

  // Claro
  static const light = AppPalette(
    green100: Color(0xFFE8F4D8),
    ink900: Color(0xFF182420),
    ink700: Color(0xFF3D4D45),
    ink500: Color(0xFF647A70),
    ink300: Color(0xFF9DB0A5),
    line: Color(0xFFE0E8E3),
    surface: Color(0xFFFFFFFF),
    page: Color(0xFFF5F8F6),
    red100: Color(0xFFFBE9E9),
    amber100: Color(0xFFFBF0DA),
    blue100: Color(0xFFE5EEFB),
  );

  // Oscuro
  static const dark = AppPalette(
    green100: Color(0xFF20301A),
    ink900: Color(0xFFEAF3EE),
    ink700: Color(0xFFC3D3CB),
    ink500: Color(0xFF93A89D),
    ink300: Color(0xFF5C6F66),
    line: Color(0xFF26382F),
    surface: Color(0xFF152219),
    page: Color(0xFF0C1512),
    red100: Color(0xFF3A1C1C),
    amber100: Color(0xFF3A2F14),
    blue100: Color(0xFF152A3F),
  );
}

class AppPalette {
  final Color green100;
  final Color ink900;
  final Color ink700;
  final Color ink500;
  final Color ink300;
  final Color line;
  final Color surface;
  final Color page;
  final Color red100;
  final Color amber100;
  final Color blue100;

  const AppPalette({
    required this.green100,
    required this.ink900,
    required this.ink700,
    required this.ink500,
    required this.ink300,
    required this.line,
    required this.surface,
    required this.page,
    required this.red100,
    required this.amber100,
    required this.blue100,
  });
}

/// Acceso rápido a la paleta según el tema activo, vía Theme.of(context).brightness.
extension AppPaletteExtension on BuildContext {
  AppPalette get palette =>
      Theme.of(this).brightness == Brightness.dark ? AppColors.dark : AppColors.light;
}
