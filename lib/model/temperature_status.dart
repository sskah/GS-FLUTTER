import 'package:flutter/material.dart';
import 'package:coldorbit_medtrack/core/constants/app_colors.dart';

enum TemperatureStatus {
  ideal,
  atencao,
  critico;

  String get label {
    switch (this) {
      case TemperatureStatus.ideal:
        return 'Ideal';
      case TemperatureStatus.atencao:
        return 'Atenção';
      case TemperatureStatus.critico:
        return 'Crítico';
    }
  }

  Color get color {
    switch (this) {
      case TemperatureStatus.ideal:
        return AppColors.statusIdeal;
      case TemperatureStatus.atencao:
        return AppColors.statusAtencao;
      case TemperatureStatus.critico:
        return AppColors.statusCritico;
    }
  }

  IconData get icon {
    switch (this) {
      case TemperatureStatus.ideal:
        return Icons.check_circle;
      case TemperatureStatus.atencao:
        return Icons.warning_amber_rounded;
      case TemperatureStatus.critico:
        return Icons.error;
    }
  }
}
