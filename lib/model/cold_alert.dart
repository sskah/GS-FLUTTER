import 'package:flutter/material.dart';
import 'package:coldorbit_medtrack/core/constants/app_colors.dart';

enum AlertSeverity {
  baixa,
  media,
  alta;

  String get label {
    switch (this) {
      case AlertSeverity.baixa:
        return 'Baixa';
      case AlertSeverity.media:
        return 'Média';
      case AlertSeverity.alta:
        return 'Alta';
    }
  }

  Color get color {
    switch (this) {
      case AlertSeverity.baixa:
        return AppColors.statusIdeal;
      case AlertSeverity.media:
        return AppColors.statusAtencao;
      case AlertSeverity.alta:
        return AppColors.statusCritico;
    }
  }
}

class ColdAlert {
  final String id;
  final String remessaId;
  final String titulo;
  final String descricao;
  final AlertSeverity severidade;
  final String horario;
  final bool resolvido;

  const ColdAlert({
    required this.id,
    required this.remessaId,
    required this.titulo,
    required this.descricao,
    required this.severidade,
    required this.horario,
    this.resolvido = false,
  });

  ColdAlert copyWith({bool? resolvido}) {
    return ColdAlert(
      id: id,
      remessaId: remessaId,
      titulo: titulo,
      descricao: descricao,
      severidade: severidade,
      horario: horario,
      resolvido: resolvido ?? this.resolvido,
    );
  }
}
