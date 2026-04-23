import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../data/repositories/aposta/aposta_repository.dart';
import '../data/repositories/auth/auth_repository.dart';
import '../data/repositories/user/user_repository.dart';
import '../domain/models/app_user.dart';
import '../domain/models/partida.dart';
import '../ui/aposta/view/aposta_screen.dart';
import '../ui/auth/signin/view/signin_screen.dart';
import '../ui/auth/signup/view/signup_screen.dart';
import '../ui/campeonato/view/campeonato_screen.dart';
import '../ui/dashboard/view/dashboard_screen.dart';
import '../ui/palpite/view/palpite_screen.dart';
import '../ui/profile/view/profile_screen.dart';
import '../ui/resultado/view/resultado_screen.dart';
import 'routes.dart';

GoRouter buildRouter({
  required AuthRepository authRepository,
  required UserRepository userRepository,
  required ApostaRepository apostaRepository,
}) {
  return GoRouter(
    initialLocation: Routes.dashboard,
    refreshListenable: _AuthChangeListenable(authRepository.authStateChanges()),
    redirect: (context, state) {
      final loggedIn = authRepository.currentUser != null;
      final loggingIn = state.matchedLocation == Routes.signin ||
          state.matchedLocation == Routes.signup;
      if (!loggedIn && !loggingIn) return Routes.signin;
      if (loggedIn && loggingIn) return Routes.dashboard;
      return null;
    },
    routes: [
      GoRoute(
        path: Routes.signin,
        builder: (_, _) => const SignInScreen(),
      ),
      GoRoute(
        path: Routes.signup,
        builder: (context, state) {
          return SignUpScreen(
            email: state.uri.queryParameters['email'],
            password: state.uri.queryParameters['password'],
          );
        },
      ),
      GoRoute(
        path: Routes.dashboard,
        builder: (_, _) => const DashboardScreen(),
      ),
      GoRoute(
        path: Routes.profile,
        builder: (_, _) => const ProfileScreen(),
      ),
      GoRoute(
        path: Routes.palpite,
        builder: (context, state) {
          return _UserSlugGate(
            authRepository: authRepository,
            userRepository: userRepository,
            builder: (user) => PalpiteScreen(slug: user.slug),
          );
        },
      ),
      GoRoute(
        path: Routes.resultado,
        builder: (_, _) => const ResultadoScreen(),
      ),
      GoRoute(
        path: Routes.campeonato,
        builder: (_, _) => const CampeonatoScreen(),
      ),
      GoRoute(
        path: Routes.apostas,
        builder: (context, state) {
          final round = int.parse(state.pathParameters['round']!);
          final matchId = int.parse(state.pathParameters['matchId']!);
          // Minimal stub of Partida required by the Aposta screen —
          // `fetchApostasForMatch` uses only `round` and `id`.
          final jogo = Partida(
            id: matchId,
            round: round,
            homeTeam: state.uri.queryParameters['homeTeam'] ?? '',
            homeSlug: state.uri.queryParameters['homeSlug'] ?? '',
            homeLogo: state.uri.queryParameters['homeLogo'] ?? '',
            awayTeam: state.uri.queryParameters['awayTeam'] ?? '',
            awaySlug: state.uri.queryParameters['awaySlug'] ?? '',
            awayLogo: state.uri.queryParameters['awayLogo'] ?? '',
            formatedStartDate: '',
            startTime: '',
            startTimestamp: 0,
          );
          return ApostaScreen(jogo: jogo);
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(title: const Text('Erro')),
      body: Center(child: Text('Rota não encontrada: ${state.uri}')),
    ),
  );
}

class _AuthChangeListenable extends ChangeNotifier {
  _AuthChangeListenable(Stream<User?> stream) {
    _sub = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<User?> _sub;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}

/// Loads the current user's profile (needed for the palpite screen which
/// writes to `hunches/<slug>`).
class _UserSlugGate extends StatefulWidget {
  const _UserSlugGate({
    required this.authRepository,
    required this.userRepository,
    required this.builder,
  });

  final AuthRepository authRepository;
  final UserRepository userRepository;
  final Widget Function(AppUser user) builder;

  @override
  State<_UserSlugGate> createState() => _UserSlugGateState();
}

class _UserSlugGateState extends State<_UserSlugGate> {
  late Future<AppUser?> _future;

  @override
  void initState() {
    super.initState();
    final uid = widget.authRepository.currentUid;
    _future = uid == null
        ? Future.value(null)
        : widget.userRepository.fetchByUid(uid);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<AppUser?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final user = snapshot.data;
        if (user == null) {
          return const Scaffold(
            body: Center(child: Text('Perfil não encontrado.')),
          );
        }
        return widget.builder(user);
      },
    );
  }
}
