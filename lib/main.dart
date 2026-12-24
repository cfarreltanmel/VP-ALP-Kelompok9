import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';

import 'core/di/service_locator.dart';
import 'core/services/api_client.dart';
import 'features/dashboard/data/dashboard_repository.dart';
import 'features/dashboard/presentation/screens/dashboard_screen.dart';
import 'features/dashboard/presentation/state/dashboard_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupServiceLocator();
  runApp(const KasihPanganApp());
}

class KasihPanganApp extends StatelessWidget {
  const KasihPanganApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KasihPangan',
      theme: AppTheme.light(),
      debugShowCheckedModeBanner: false,
      home: ChangeNotifierProvider(
        create: (_) => DashboardController(
          DashboardRepository(sl<ApiClient>()),
        )..load(),
        child: const DashboardScreen(),
      ),
    );
  }
}