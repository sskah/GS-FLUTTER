import 'package:flutter/material.dart';
import 'package:coldorbit_medtrack/core/constants/app_strings.dart';
import 'package:coldorbit_medtrack/ui/components/cold_orbit_app_bar.dart';
import 'package:coldorbit_medtrack/model/remessa.dart';
import 'package:coldorbit_medtrack/ui/components/remessa_status_card.dart';

class RemessasDetailScreen extends StatelessWidget {
  final Remessa remessa;
  final VoidCallback? onBack;

  const RemessasDetailScreen({super.key, required this.remessa, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ColdOrbitAppBar(
        title: AppStrings.remessaDetailTitle,
        onBack: onBack,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            RemessaStatusCard(remessa: remessa),
            const SizedBox(height: 20),
            const Text(
              'Informações da remessa',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                child: Column(
                  children: [
                    _InfoRow(label: 'Código', value: remessa.id),
                    _InfoRow(label: 'Produto', value: remessa.produto),
                    _InfoRow(label: 'Tipo', value: remessa.tipo),
                    _InfoRow(label: 'Origem', value: remessa.origem),
                    _InfoRow(label: 'Destino', value: remessa.destino),
                    _InfoRow(label: 'Responsável', value: remessa.responsavel),
                    _InfoRow(
                      label: 'Previsão de entrega',
                      value: remessa.previsaoEntrega,
                    ),
                    _InfoRow(label: 'Faixa ideal', value: remessa.faixaIdeal),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              label,
              style: TextStyle(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
