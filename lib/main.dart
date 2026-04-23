import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'config/firebase_options.dart';
import 'config/theme.dart';
import 'data/repositories/aposta/aposta_repository.dart';
import 'data/repositories/auth/auth_repository.dart';
import 'data/repositories/campeonato/campeonato_repository.dart';
import 'data/repositories/palpite/palpite_repository.dart';
import 'data/repositories/resultado/resultado_repository.dart';
import 'data/repositories/rodada/rodada_repository.dart';
import 'data/repositories/user/user_repository.dart';
import 'data/services/auth_service.dart';
import 'data/services/firestore_service.dart';
import 'data/services/sofascore_api_client.dart';
import 'routing/router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const CopaApp());
}

class CopaApp extends StatefulWidget {
  const CopaApp({super.key});

  @override
  State<CopaApp> createState() => _CopaAppState();
}

class _CopaAppState extends State<CopaApp> {
  late final AuthService _authService = AuthService();
  late final FirestoreService _firestoreService = FirestoreService();
  late final SofaScoreApiClient _sofaScore = SofaScoreApiClient();

  late final AuthRepository _authRepository =
      AuthRepository(authService: _authService);
  late final UserRepository _userRepository =
      UserRepository(firestore: _firestoreService);
  late final ApostaRepository _apostaRepository =
      ApostaRepository(firestore: _firestoreService);

  @override
  void dispose() {
    _sofaScore.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<AuthRepository>.value(value: _authRepository),
        Provider<UserRepository>.value(value: _userRepository),
        Provider<ApostaRepository>.value(value: _apostaRepository),
        Provider<RodadaRepository>(
          create: (_) => RodadaRepository(firestore: _firestoreService),
        ),
        Provider<PalpiteRepository>(
          create: (_) => PalpiteRepository(
            firestore: _firestoreService,
            api: _sofaScore,
          ),
        ),
        Provider<ResultadoRepository>(
          create: (_) => ResultadoRepository(
            firestore: _firestoreService,
            api: _sofaScore,
          ),
        ),
        Provider<CampeonatoRepository>(
          create: (_) => CampeonatoRepository(firestore: _firestoreService),
        ),
      ],
      child: Builder(
        builder: (context) {
          final router = buildRouter(
            authRepository: _authRepository,
            userRepository: _userRepository,
            apostaRepository: _apostaRepository,
          );
          return MaterialApp.router(
            title: 'Copa',
            theme: AppTheme.light(),
            routerConfig: router,
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
