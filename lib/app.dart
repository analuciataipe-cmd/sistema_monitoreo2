import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/providers/session_provider.dart';

class SistemaMonitoreoApp extends StatefulWidget {
  const SistemaMonitoreoApp({super.key});

  @override
  State<SistemaMonitoreoApp> createState() => _SistemaMonitoreoAppState();
}

class _SistemaMonitoreoAppState extends State<SistemaMonitoreoApp> {
  late final SessionProvider _sessionProvider = SessionProvider();
  late final GoRouter _router = buildAppRouter(_sessionProvider);

  @override
  void dispose() {
    _sessionProvider.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: _sessionProvider,
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Sistema de Monitoreo',
        theme: AppTheme.lightTheme,
        routerConfig: _router,
      ),
    );
  }
}
