import 'package:flutter/material.dart';
import 'package:coldorbit_medtrack/core/constants/app_strings.dart';
import 'package:coldorbit_medtrack/ui/components/cold_orbit_app_bar.dart';
import 'package:coldorbit_medtrack/ui/components/alert_card.dart';
import 'package:coldorbit_medtrack/repository/alerts_repository.dart';
import 'package:coldorbit_medtrack/model/cold_alert.dart';

class AlertsScreen extends StatefulWidget {
  final VoidCallback? onBack;

  const AlertsScreen({super.key, this.onBack});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  final _repository = AlertsRepository();
  AlertSeverity? _filtro;
  bool _mostrarResolvidos = true;

  List<ColdAlert> get _filtrados => _repository.getFiltered(
    severidade: _filtro,
    mostrarResolvidos: _mostrarResolvidos,
  );

  void _toggleResolvido(ColdAlert alert) {
    setState(() => _repository.toggleResolvido(alert.id));
  }

  @override
  Widget build(BuildContext context) {
    final alertas = _filtrados;

    return Scaffold(
      appBar: ColdOrbitAppBar(
        title: AppStrings.alertsTitle,
        onBack: widget.onBack,
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                _SeveridadeChip(
                  label: 'Todas',
                  selecionado: _filtro == null,
                  onTap: () => setState(() => _filtro = null),
                ),
                _SeveridadeChip(
                  label: 'Alta',
                  selecionado: _filtro == AlertSeverity.alta,
                  onTap: () => setState(() => _filtro = AlertSeverity.alta),
                ),
                _SeveridadeChip(
                  label: 'Média',
                  selecionado: _filtro == AlertSeverity.media,
                  onTap: () => setState(() => _filtro = AlertSeverity.media),
                ),
                _SeveridadeChip(
                  label: 'Baixa',
                  selecionado: _filtro == AlertSeverity.baixa,
                  onTap: () => setState(() => _filtro = AlertSeverity.baixa),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                const Icon(Icons.visibility, size: 18, color: Colors.black54),
                const SizedBox(width: 8),
                const Expanded(child: Text('Mostrar alertas resolvidos')),
                Switch(
                  value: _mostrarResolvidos,
                  onChanged: (value) =>
                      setState(() => _mostrarResolvidos = value),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: alertas.isEmpty
                ? const Center(child: Text('Nenhum alerta neste filtro.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: alertas.length,
                    itemBuilder: (context, index) {
                      final alert = alertas[index];
                      return AlertCard(
                        alert: alert,
                        onToggleResolvido: () => _toggleResolvido(alert),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _SeveridadeChip extends StatelessWidget {
  final String label;
  final bool selecionado;
  final VoidCallback onTap;

  const _SeveridadeChip({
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
