import 'package:flutter/material.dart';
import 'package:coldorbit_medtrack/core/constants/app_colors.dart';
import 'package:coldorbit_medtrack/core/constants/app_strings.dart';
import 'package:coldorbit_medtrack/ui/components/cold_orbit_app_bar.dart';
import 'package:coldorbit_medtrack/ui/components/metric_card.dart';
import 'package:coldorbit_medtrack/model/temperature_status.dart';
import 'package:coldorbit_medtrack/repository/remessas_repository.dart';
import 'package:coldorbit_medtrack/repository/alerts_repository.dart';
import 'package:coldorbit_medtrack/ui/components/dashboard_action_card.dart';

class DashboardScreen extends StatelessWidget {
  final VoidCallback onRemessasTap;
  final VoidCallback onAlertsTap;
  final VoidCallback onProfileTap;

  const DashboardScreen({
    super.key,
    required this.onRemessasTap,
    required this.onAlertsTap,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    final remessasRepo = RemessasRepository();
    final alertsRepo = AlertsRepository();

    final totalRemessas = remessasRepo.getAll().length;
    final criticas = remessasRepo.getByStatus(TemperatureStatus.critico).length;
    final alertasAbertos = alertsRepo
        .getFiltered(mostrarResolvidos: false)
        .length;

    return Scaffold(
      appBar: const ColdOrbitAppBar(
        title: AppStrings.dashboardTitle,
        showBack: false,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Visão geral da cadeia de frio',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: MetricCard(
                    title: 'Remessas ativas',
                    value: '$totalRemessas',
                    icon: Icons.local_shipping,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: MetricCard(
                    title: 'Em estado crítico',
                    value: '$criticas',
                    icon: Icons.error,
                    color: AppColors.statusCritico,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: MetricCard(
                    title: 'Alertas abertos',
                    value: '$alertasAbertos',
                    icon: Icons.notifications_active,
                    color: AppColors.statusAtencao,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: MetricCard(
                    title: 'Faixa monitorada',
                    value: '2-8°C',
                    icon: Icons.thermostat,
                    color: AppColors.accent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Acesso rápido',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            DashboardActionCard(
              icon: Icons.local_shipping,
              title: 'Remessas',
              subtitle: 'Acompanhe todas as remessas monitoradas',
              onTap: onRemessasTap,
            ),
            DashboardActionCard(
              icon: Icons.notifications_active,
              title: 'Alertas',
              subtitle: 'Veja e resolva alertas de temperatura',
              onTap: onAlertsTap,
            ),
            DashboardActionCard(
              icon: Icons.person,
              title: 'Perfil',
              subtitle: 'Dados do responsável e preferências',
              onTap: onProfileTap,
            ),
          ],
        ),
      ),
    );
  }
}
