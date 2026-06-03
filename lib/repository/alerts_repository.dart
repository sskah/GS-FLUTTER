import 'package:coldorbit_medtrack/model/cold_alert.dart';

class AlertsRepository {
  final List<ColdAlert> _items = [
    const ColdAlert(
      id: 'AL-501',
      remessaId: 'RM-1044',
      titulo: 'Temperatura acima do limite',
      descricao:
          'A remessa RM-1044 (Vacina Influenza) registrou 11,3°C, acima do limite de 8°C.',
      severidade: AlertSeverity.alta,
      horario: 'Hoje, 14:32',
    ),
    const ColdAlert(
      id: 'AL-502',
      remessaId: 'RM-1043',
      titulo: 'Temperatura próxima do limite',
      descricao:
          'A remessa RM-1043 (Insulina NPH) está em 7,6°C, próxima do limite máximo.',
      severidade: AlertSeverity.media,
      horario: 'Hoje, 13:10',
    ),
    const ColdAlert(
      id: 'AL-503',
      remessaId: 'RM-1046',
      titulo: 'Temperatura próxima do mínimo',
      descricao:
          'A remessa RM-1046 (Vacina HPV) está em 2,3°C, próxima do limite mínimo.',
      severidade: AlertSeverity.baixa,
      horario: 'Hoje, 11:45',
    ),
    const ColdAlert(
      id: 'AL-504',
      remessaId: 'RM-1042',
      titulo: 'Porta do compartimento aberta',
      descricao:
          'O compartimento da remessa RM-1042 ficou aberto por 4 minutos durante o transporte.',
      severidade: AlertSeverity.media,
      horario: 'Hoje, 09:20',
      resolvido: true,
    ),
    const ColdAlert(
      id: 'AL-505',
      remessaId: 'RM-1045',
      titulo: 'Sensor reconectado',
      descricao:
          'O sensor da remessa RM-1045 (Hemoderivados) voltou a enviar leituras normalmente.',
      severidade: AlertSeverity.baixa,
      horario: 'Hoje, 08:05',
      resolvido: true,
    ),
  ];

  List<ColdAlert> getAll() => List.unmodifiable(_items);

  List<ColdAlert> getFiltered({
    AlertSeverity? severidade,
    bool mostrarResolvidos = true,
  }) {
    return _items.where((a) {
      final okSeveridade = severidade == null || a.severidade == severidade;
      final okResolvidos = mostrarResolvidos || !a.resolvido;
      return okSeveridade && okResolvidos;
    }).toList();
  }

  void toggleResolvido(String id) {
    final i = _items.indexWhere((a) => a.id == id);
    if (i != -1) {
      _items[i] = _items[i].copyWith(resolvido: !_items[i].resolvido);
    }
  }
}
