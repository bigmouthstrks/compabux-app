import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/debug/debug_config.dart';
import 'core/router/app_router.dart';

void main() {
  // Inicializar configuración de debug
  DebugConfig.init();

  // Deshabilitar el servicio de debug para evitar errores
  WidgetsFlutterBinding.ensureInitialized();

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
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: AppRouter.router,
    );
  }
}
