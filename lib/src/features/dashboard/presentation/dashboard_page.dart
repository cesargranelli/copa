import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../data/repositories/auth_repository.dart';
import '../../../routing/app_router.dart';
import '../../authentication/data/user_repository.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authStateChangesProvider).value;

    if (user == null) {
      return const Scaffold(body: Center(child: Text('Not logged in')));
    }

    final userDataAsync = ref.watch(userStreamProvider(user.uid));

    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.blue),
              child: userDataAsync.when(
                data: (data) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      child: Icon(Icons.person, size: 40),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      data?.nickname.toUpperCase() ?? 'USUÁRIO',
                      style: const TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    Text(
                      data?.name ?? '',
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
                loading: () =>
                    const CircularProgressIndicator(color: Colors.white),
                error: (e, st) => Text(
                  'Erro: $e',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text('Perfil'),
              onTap: () {
                context.pop();
                context.pushNamed(AppRoute.profile.name);
              },
            ),
            ListTile(
              leading: const Icon(Icons.edit_note),
              title: const Text('Palpite'),
              onTap: () {
                context.pop();
                context.pushNamed(AppRoute.palpite.name);
              },
            ),
            ListTile(
              leading: const Icon(Icons.receipt_long),
              title: const Text('Resultado'),
              onTap: () {
                context.pop();
                context.pushNamed(AppRoute.resultado.name);
              },
            ),
            ListTile(
              leading: const Icon(Icons.emoji_events),
              title: const Text('Ranking'),
              onTap: () {
                context.pop();
                context.pushNamed(AppRoute.campeonato.name);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Sair'),
              onTap: () async {
                await ref.read(authRepositoryProvider).signOut();
                if (context.mounted) {
                  context.goNamed(AppRoute.signin.name);
                }
              },
            ),
          ],
        ),
      ),
      body: userDataAsync.when(
        data: (appUser) {
          if (appUser == null)
            return const Center(child: Text('Usuário não encontrado'));
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Card(
                child: ListTile(
                  leading: const Icon(Icons.flag, color: Colors.green),
                  title: const Text('Posição'),
                  trailing: Text(
                    '${appUser.position}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.leaderboard, color: Colors.red),
                  title: const Text('Total'),
                  trailing: Text(
                    '${appUser.total}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.timeline, color: Colors.blue),
                  title: const Text('Rodada'),
                  trailing: Text(
                    '${appUser.round}',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Erro: $error')),
      ),
    );
  }
}
