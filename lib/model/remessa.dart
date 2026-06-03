import 'package:coldorbit_medtrack/model/temperature_status.dart';

class Remessa {
  final String id;
  final String produto;
  final String tipo;
  final String origem;
  final String destino;
  final double temperaturaAtual;
  final double tempMin;
  final double tempMax;
  final String responsavel;
  final String previsaoEntrega;

  const Remessa({
    required this.id,
    required this.produto,
    required this.tipo,
    required this.origem,
    required this.destino,
    required this.temperaturaAtual,
    required this.tempMin,
    required this.tempMax,
    required this.responsavel,
    required this.previsaoEntrega,
  });

  /// Calcula o status a partir da temperatura atual e da faixa ideal.
  TemperatureStatus get status {
    if (temperaturaAtual < tempMin || temperaturaAtual > tempMax) {
      return TemperatureStatus.critico;
    }
    final margem = (tempMax - tempMin) * 0.15;
    if (temperaturaAtual <= tempMin + margem ||
        temperaturaAtual >= tempMax - margem) {
      return TemperatureStatus.atencao;
    }
    return TemperatureStatus.ideal;
  }

  String get faixaIdeal =>
      '${tempMin.toStringAsFixed(1)}°C a ${tempMax.toStringAsFixed(1)}°C';

  String get rota => '$origem → $destino';
}
