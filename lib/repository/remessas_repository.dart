import 'package:coldorbit_medtrack/model/remessa.dart';
import 'package:coldorbit_medtrack/model/temperature_status.dart';

class RemessasRepository {
  static const List<Remessa> _items = [
    Remessa(
      id: 'RM-1042',
      produto: 'Vacina COVID-19',
      tipo: 'Vacina',
      origem: 'CD São Paulo',
      destino: 'UBS Vila Mariana',
      temperaturaAtual: 4.2,
      tempMin: 2.0,
      tempMax: 8.0,
      responsavel: 'Ana Souza',
      previsaoEntrega: '29/05 - 16h',
    ),
    Remessa(
      id: 'RM-1043',
      produto: 'Insulina NPH',
      tipo: 'Medicamento',
      origem: 'CD Campinas',
      destino: 'Farmácia Central',
      temperaturaAtual: 7.6,
      tempMin: 2.0,
      tempMax: 8.0,
      responsavel: 'Carlos Lima',
      previsaoEntrega: '29/05 - 18h',
    ),
    Remessa(
      id: 'RM-1044',
      produto: 'Vacina Influenza',
      tipo: 'Vacina',
      origem: 'CD São Paulo',
      destino: 'UBS Santana',
      temperaturaAtual: 11.3,
      tempMin: 2.0,
      tempMax: 8.0,
      responsavel: 'Marina Alves',
      previsaoEntrega: '29/05 - 20h',
    ),
    Remessa(
      id: 'RM-1045',
      produto: 'Hemoderivados',
      tipo: 'Sangue',
      origem: 'Hemocentro',
      destino: 'Hospital Regional',
      temperaturaAtual: 3.1,
      tempMin: 1.0,
      tempMax: 6.0,
      responsavel: 'João Pereira',
      previsaoEntrega: '30/05 - 09h',
    ),
    Remessa(
      id: 'RM-1046',
      produto: 'Vacina HPV',
      tipo: 'Vacina',
      origem: 'CD Sorocaba',
      destino: 'UBS Jardim Europa',
      temperaturaAtual: 2.3,
      tempMin: 2.0,
      tempMax: 8.0,
      responsavel: 'Ana Souza',
      previsaoEntrega: '30/05 - 11h',
    ),
    Remessa(
      id: 'RM-1047',
      produto: 'Soro Antiofídico',
      tipo: 'Soro',
      origem: 'CD Ribeirão Preto',
      destino: 'Hospital das Clínicas',
      temperaturaAtual: 5.0,
      tempMin: 2.0,
      tempMax: 8.0,
      responsavel: 'Beatriz Rocha',
      previsaoEntrega: '30/05 - 14h',
    ),
  ];

  List<Remessa> getAll() => List.unmodifiable(_items);

  List<Remessa> getByStatus(TemperatureStatus? filtro) {
    if (filtro == null) return getAll();
    return _items.where((r) => r.status == filtro).toList();
  }
}
