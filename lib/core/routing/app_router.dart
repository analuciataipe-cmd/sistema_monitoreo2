import 'package:go_router/go_router.dart';

import '../../features/access_selection/presentation/screens/select_access_screen.dart';
import '../../features/assistance/presentation/screens/assistance_home_screen.dart';
import '../../features/auth/presentation/providers/session_provider.dart';
import '../../features/auth/presentation/screens/assistance_login_screen.dart';
import '../../features/auth/presentation/screens/clinical_engineering_login_screen.dart';
import '../../features/clinical_engineering/presentation/screens/clinical_engineering_home_screen.dart';
import '../constants/user_module.dart';
import '../widgets/loading_screen.dart';
import 'route_paths.dart';

/// Construye el GoRouter de la app. El [redirect] centraliza toda la
/// decisión de a qué pantalla ir según sesión y módulo: sin sesión → rutas
/// públicas; con sesión → siempre la home del módulo del usuario, nunca la
/// del otro módulo ni las pantallas de login/selección.
GoRouter buildAppRouter(SessionProvider sessionProvider) {
  return GoRouter(
    initialLocation: RoutePaths.root,
    refreshListenable: sessionProvider,
    redirect: (context, state) {
      if (sessionProvider.isInitializing) {
        return null;
      }

      final loc = state.matchedLocation;
      final isPublicRoute = loc == RoutePaths.selectAccess ||
          loc == RoutePaths.clinicalEngineeringLogin ||
          loc == RoutePaths.assistanceLogin;

      if (!sessionProvider.isAuthenticated) {
        return isPublicRoute ? null : RoutePaths.selectAccess;
      }

      final homeForModule =
          sessionProvider.appUser!.modulo == UserModule.ingenieriaClinica
              ? RoutePaths.clinicalEngineeringHome
              : RoutePaths.assistanceHome;

      return loc == homeForModule ? null : homeForModule;
    },
    routes: [
      GoRoute(
        path: RoutePaths.root,
        builder: (context, state) => const LoadingScreen(),
      ),
      GoRoute(
        path: RoutePaths.selectAccess,
        builder: (context, state) => const SelectAccessScreen(),
      ),
      GoRoute(
        path: RoutePaths.clinicalEngineeringLogin,
        builder: (context, state) => const ClinicalEngineeringLoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.assistanceLogin,
        builder: (context, state) => const AssistanceLoginScreen(),
      ),
      GoRoute(
        path: RoutePaths.clinicalEngineeringHome,
        builder: (context, state) => const ClinicalEngineeringHomeScreen(),
      ),
      GoRoute(
        path: RoutePaths.assistanceHome,
        builder: (context, state) => const AssistanceHomeScreen(),
      ),
    ],
  );
}
