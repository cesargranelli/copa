import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/auth/auth_repository.dart';
import '../../../data/repositories/user/user_repository.dart';
import '../../core/ui/app_drawer.dart';
import '../view_model/dashboard_view_model.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = context.read<AuthRepository>().currentUid ?? '';
    return ChangeNotifierProvider(
      create: (ctx) => DashboardViewModel(
        userRepository: ctx.read<UserRepository>(),
        uid: uid,
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text('Dashboard')),
        drawer: const AppDrawer(),
        body: Consumer<DashboardViewModel>(
          builder: (context, vm, _) {
            if (vm.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (vm.error != null) {
              return Center(child: Text('Erro: ${vm.error}'));
            }
            final user = vm.user;
            if (user == null) {
              return const Center(child: Text('Usuário não encontrado.'));
            }
            return ListView(
              padding: const EdgeInsets.all(12),
              children: [
                ListTile(
                  leading: const CircleAvatar(child: Icon(Icons.person)),
                  title: Text(user.nickname.toUpperCase()),
                  subtitle: Text(user.name),
                ),
                Card(
                  child: ListTile(
                    leading:
                        const Icon(Icons.flag, color: Colors.blueAccent),
                    title: const Text('Posição'),
                    trailing: Text('${user.position ?? '-'}'),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading:
                        const Icon(Icons.emoji_events, color: Colors.red),
                    title: const Text('Total'),
                    trailing: Text('${user.total ?? '-'}'),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.sports, color: Colors.blue),
                    title: const Text('Rodada'),
                    trailing: Text('${user.round ?? '-'}'),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
