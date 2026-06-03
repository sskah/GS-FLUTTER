import 'package:flutter/material.dart';
import 'package:coldorbit_medtrack/ui/components/status_badge.dart';
import 'package:coldorbit_medtrack/model/remessa.dart';

class RemessaStatusCard extends StatelessWidget {
  final Remessa remessa;

  const RemessaStatusCard({super.key, required this.remessa});

  @override
  Widget build(BuildContext context) {
    final status = remessa.status;
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(status.icon, size: 48, color: status.color),
            const SizedBox(height: 12),
            Text(
              '${remessa.temperaturaAtual.toStringAsFixed(1)}°C',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: status.color,
              ),
            ),
            const SizedBox(height: 8),
            StatusBadge(status: status),
            const SizedBox(height: 12),
            Text(
              'Faixa ideal: ${remessa.faixaIdeal}',
              style: TextStyle(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
