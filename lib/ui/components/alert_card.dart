import 'package:flutter/material.dart';
import 'package:coldorbit_medtrack/model/cold_alert.dart';

class AlertCard extends StatelessWidget {
  final ColdAlert alert;
  final VoidCallback onToggleResolvido;

  const AlertCard({
    super.key,
    required this.alert,
    required this.onToggleResolvido,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: alert.severidade.color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    alert.titulo,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      decoration: alert.resolvido
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                    ),
                  ),
                ),
                Text(
                  alert.severidade.label,
                  style: TextStyle(
                    color: alert.severidade.color,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              alert.descricao,
              style: TextStyle(
                color: Theme.of(
                  context,
                ).colorScheme.onSurface.withValues(alpha: 0.6),
                height: 1.3,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${alert.remessaId} • ${alert.horario}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                ),
                TextButton.icon(
                  onPressed: onToggleResolvido,
                  icon: Icon(
                    alert.resolvido ? Icons.undo : Icons.check_circle_outline,
                    size: 18,
                  ),
                  label: Text(alert.resolvido ? 'Reabrir' : 'Resolver'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
