import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/debug/debug_config.dart';
import 'core/router/app_router.dart';

void main() {
  // Inicializar configuración de debug
  DebugConfig.init();

  runApp(
    const ProviderScope(
      child: CompabuxApp(),
    ),
  );
}

class CompabuxApp extends StatelessWidget {
  const CompabuxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Compabux',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: AppRouter.router,
    );
  }
}
