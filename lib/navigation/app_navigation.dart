import 'package:flutter/material.dart';
import 'package:coldorbit_medtrack/navigation/app_routes.dart';
import 'package:coldorbit_medtrack/ui/screens/splash_screen.dart';
import 'package:coldorbit_medtrack/ui/screens/intro_screen.dart';
import 'package:coldorbit_medtrack/ui/screens/dashboard_screen.dart';
import 'package:coldorbit_medtrack/ui/screens/remessas_screen.dart';
import 'package:coldorbit_medtrack/ui/screens/remessas_detail_screen.dart';
import 'package:coldorbit_medtrack/model/remessa.dart';
import 'package:coldorbit_medtrack/ui/screens/alerts_screen.dart';
import 'package:coldorbit_medtrack/ui/screens/profile_screen.dart';
import 'package:coldorbit_medtrack/ui/screens/route_error_screen.dart';

class AppNavigation {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(
          builder: (context) => SplashScreen(
            onSplashFinished: () {
              Navigator.pushReplacementNamed(context, AppRoutes.intro);
            },
          ),
        );

      case AppRoutes.intro:
        return MaterialPageRoute(
          builder: (context) => IntroScreen(
            onIntroFinished: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.dashboard,
                (route) => false,
              );
            },
          ),
        );

      case AppRoutes.dashboard:
        return MaterialPageRoute(
          builder: (context) => DashboardScreen(
            onRemessasTap: () {
              Navigator.pushNamed(context, AppRoutes.remessas);
            },
            onAlertsTap: () {
              Navigator.pushNamed(context, AppRoutes.alerts);
            },
            onProfileTap: () {
              Navigator.pushNamed(context, AppRoutes.profile);
            },
          ),
        );

      case AppRoutes.remessas:
        return MaterialPageRoute(
          builder: (context) => RemessasScreen(
            onBack: () {
              Navigator.pop(context);
            },
            onRemessaTap: (remessa) {
              Navigator.pushNamed(
                context,
                AppRoutes.remessaDetail,
                arguments: remessa,
              );
            },
          ),
        );

      case AppRoutes.remessaDetail:
        final arguments = settings.arguments;
        if (arguments is Remessa) {
          return MaterialPageRoute(
            builder: (context) => RemessasDetailScreen(
              remessa: arguments,
              onBack: () {
                Navigator.pop(context);
              },
            ),
          );
        }
        return MaterialPageRoute(
          builder: (_) => const RouteErrorScreen(
            message: 'Remessa não informada para a tela de detalhes.',
          ),
        );

      case AppRoutes.alerts:
        return MaterialPageRoute(
          builder: (context) => AlertsScreen(
            onBack: () {
              Navigator.pop(context);
            },
          ),
        );

      case AppRoutes.profile:
        return MaterialPageRoute(
          builder: (context) => ProfileScreen(
            onBack: () {
              Navigator.pop(context);
            },
          ),
        );

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const RouteErrorScreen(message: 'Rota não encontrada.'),
        );
    }
  }
}
