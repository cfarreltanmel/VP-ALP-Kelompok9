import 'package:flutter/material.dart';

import 'core/di/service_locator.dart';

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
      debugShowCheckedModeBanner: false,
      home: const Scaffold(
        body: Center(child: Text('KasihPangan - kerangka project siap')),
      ),
    );
  }
}