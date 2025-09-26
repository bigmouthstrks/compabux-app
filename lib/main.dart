import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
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
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E88E5), // Azul primario
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.interTextTheme(
          const TextTheme(
            headlineLarge:
                TextStyle(fontWeight: FontWeight.w600), // H1 semibold
            headlineMedium:
                TextStyle(fontWeight: FontWeight.w600), // H2 semibold
            titleLarge:
                TextStyle(fontWeight: FontWeight.w500), // Subtítulos medium
            bodyLarge:
                TextStyle(fontWeight: FontWeight.w400), // Texto cuerpo regular
            bodyMedium: TextStyle(fontWeight: FontWeight.w400),
          ),
        ),
        scaffoldBackgroundColor: const Color(0xFFF9FAFB), // Fondo claro
        cardColor: Colors.white, // Cards blancas
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1E88E5), // Azul primario
          foregroundColor: Colors.white,
        ),
      ),
      routerConfig: AppRouter.router,
    );
  }
}
