import 'package:flutter/material.dart';

/// Paleta central de cores do ColdOrbit MedTrack.
///
/// Centralizar as cores aqui garante consistência visual e facilita o reuso
/// em toda a aplicação.
class AppColors {
  AppColors._();

  static const Color primary = Color(0xFF0B6FB8); // azul gelo
  static const Color primaryDark = Color(0xFF063E63);
  static const Color accent = Color(0xFF24C6DC);

  static const Color background = Color(0xFFF2F6FA);
  static const Color surface = Color(0xFFFFFFFF);

  static const Color backgroundDark = Color(0xFF0D1B2A);
  static const Color surfaceDark = Color(0xFF132236);

  static const Color textPrimary = Color(0xFF0F2433);
  static const Color textSecondary = Color(0xFF5A6B78);

  // Cores que representam a situação da cadeia de frio.
  static const Color statusIdeal = Color(0xFF1E9E6A);
  static const Color statusAtencao = Color(0xFFE8A100);
  static const Color statusCritico = Color(0xFFD64545);
}
