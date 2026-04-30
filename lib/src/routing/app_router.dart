import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/repositories/auth_repository.dart';
import '../../ui/features/signup/view_models/signup_viewmodel.dart';
import '../../ui/features/signup/widgets/signup_screen.dart';
import '../features/authentication/presentation/signin_page.dart';
import '../features/campeonato/presentation/campeonato_page.dart';
import '../features/dashboard/presentation/dashboard_page.dart';
import '../features/palpite/presentation/palpite_page.dart';
import '../features/profile/presentation/profile_page.dart';
import '../features/resultado/presentation/aposta_page.dart';
import '../features/resultado/presentation/resultado_page.dart';

enum AppRoute {
  signin,
  signup,
  dashboard,
  profile,
  campeonato,
  palpite,
  resultado,
  aposta,
}

final goRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateChangesProvider);

  return GoRouter(
    initialLocation: '/signin',
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isLoggedIn = authState.value != null;
      final isOnAuth =
          state.matchedLocation == '/signin' ||
          state.matchedLocation == '/signup';

      if (!isLoggedIn && !isOnAuth) return '/signin';
      if (isLoggedIn && isOnAuth) return '/dashboard';
      return null;
    },
    routes: [
      GoRoute(
        path: '/signin',
        name: AppRoute.signin.name,
        builder: (context, state) => const SigninPage(),
      ),
      GoRoute(
        path: '/signup',
        name: AppRoute.signup.name,
        builder: (context, state) => SignupScreen(viewModel: SignupViewModel()),
      ),
      GoRoute(
        path: '/dashboard',
        name: AppRoute.dashboard.name,
        builder: (context, state) => const DashboardPage(),
      ),
      GoRoute(
        path: '/profile',
        name: AppRoute.profile.name,
        builder: (context, state) => const ProfilePage(),
      ),
      GoRoute(
        path: '/campeonato',
        name: AppRoute.campeonato.name,
        builder: (context, state) => const CampeonatoPage(),
      ),
      GoRoute(
        path: '/palpite',
        name: AppRoute.palpite.name,
        builder: (context, state) => const PalpitePage(),
      ),
      GoRoute(
        path: '/resultado',
        name: AppRoute.resultado.name,
        builder: (context, state) => const ResultadoPage(),
      ),
      GoRoute(
        path: '/aposta',
        name: AppRoute.aposta.name,
        builder: (context, state) {
          final jogo = state.extra as Map<String, dynamic>;
          return ApostaPage(jogo: jogo);
        },
      ),
    ],
  );
});
