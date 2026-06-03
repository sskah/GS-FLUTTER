import 'package:flutter/material.dart';
import 'package:coldorbit_medtrack/core/constants/app_strings.dart';
import 'package:coldorbit_medtrack/ui/components/cold_orbit_app_bar.dart';
import 'package:coldorbit_medtrack/model/temperature_status.dart';
import 'package:coldorbit_medtrack/repository/remessas_repository.dart';
import 'package:coldorbit_medtrack/model/remessa.dart';
import 'package:coldorbit_medtrack/ui/components/remessa_card.dart';

class RemessasScreen extends StatefulWidget {
  final ValueChanged<Remessa> onRemessaTap;
  final VoidCallback? onBack;

  const RemessasScreen({super.key, required this.onRemessaTap, this.onBack});

  @override
  State<RemessasScreen> createState() => _RemessasScreenState();
}

class _RemessasScreenState extends State<RemessasScreen> {
  final _repository = RemessasRepository();
  TemperatureStatus? _filtro;

  List<Remessa> get _remessasFiltradas => _repository.getByStatus(_filtro);

  void _selecionarFiltro(TemperatureStatus? status) {
    setState(() => _filtro = status);
  }

  @override
  Widget build(BuildContext context) {
    final remessas = _remessasFiltradas;

    return Scaffold(
      appBar: ColdOrbitAppBar(
        title: AppStrings.remessasTitle,
        onBack: widget.onBack,
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                _FiltroChip(
                  label: 'Todas',
                  selecionado: _filtro == null,
                  onTap: () => _selecionarFiltro(null),
                ),
                _FiltroChip(
                  label: 'Ideal',
                  selecionado: _filtro == TemperatureStatus.ideal,
                  onTap: () => _selecionarFiltro(TemperatureStatus.ideal),
                ),
                _FiltroChip(
                  label: 'Atenção',
                  selecionado: _filtro == TemperatureStatus.atencao,
                  onTap: () => _selecionarFiltro(TemperatureStatus.atencao),
                ),
                _FiltroChip(
                  label: 'Crítico',
                  selecionado: _filtro == TemperatureStatus.critico,
                  onTap: () => _selecionarFiltro(TemperatureStatus.critico),
                ),
              ],
            ),
          ),
          Expanded(
            child: remessas.isEmpty
                ? const Center(child: Text('Nenhuma remessa neste filtro.'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: remessas.length,
                    itemBuilder: (context, index) {
                      final remessa = remessas[index];
                      return RemessaCard(
                        remessa: remessa,
                        onTap: () => widget.onRemessaTap(remessa),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _FiltroChip extends StatelessWidget {
  final String label;
  final bool selecionado;
  final VoidCallback onTap;

  const _FiltroChip({
    required this.label,
    required this.selecionado,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selecionado,
        onSelected: (_) => onTap(),
      ),
    );
  }
}
