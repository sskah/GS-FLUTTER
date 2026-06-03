import 'package:flutter/material.dart';
import 'package:coldorbit_medtrack/core/constants/app_strings.dart';
import 'package:coldorbit_medtrack/navigation/app_navigation.dart';
import 'package:coldorbit_medtrack/navigation/app_routes.dart';
import 'package:coldorbit_medtrack/core/theme/app_theme.dart';

void main() {
  runApp(const ColdOrbitMedTrackApp());
}

class ColdOrbitMedTrackApp extends StatelessWidget {
  const ColdOrbitMedTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.dark,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppNavigation.onGenerateRoute,
    );
  }
}
