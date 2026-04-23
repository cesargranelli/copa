import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/auth/auth_repository.dart';
import '../../../data/repositories/user/user_repository.dart';
import '../../core/ui/app_drawer.dart';
import '../view_model/profile_view_model.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = context.read<AuthRepository>().currentUid ?? '';
    return ChangeNotifierProvider(
      create: (ctx) => ProfileViewModel(
        userRepository: ctx.read<UserRepository>(),
        uid: uid,
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text('Perfil')),
        drawer: const AppDrawer(),
        body: Consumer<ProfileViewModel>(
          builder: (context, vm, _) {
            if (vm.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (vm.error != null) {
              return Center(child: Text('Erro: ${vm.error}'));
            }
            final user = vm.user;
            if (user == null) {
              return const Center(child: Text('Sem dados de perfil.'));
            }
            return ListView(
              padding: const EdgeInsets.all(12),
              children: [
                Center(
                  child: CircleAvatar(
                    radius: 48,
                    backgroundColor:
                        Theme.of(context).colorScheme.primaryContainer,
                    child: const Icon(Icons.person, size: 48),
                  ),
                ),
                const SizedBox(height: 16),
                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading:
                            const Icon(Icons.person, color: Colors.blueAccent),
                        title: Text(user.name),
                      ),
                      ListTile(
                        leading: const Icon(
                          Icons.alternate_email,
                          color: Colors.blueAccent,
                        ),
                        title: Text(user.email),
                      ),
                      ListTile(
                        leading:
                            const Icon(Icons.badge, color: Colors.blueAccent),
                        title: Text(user.nickname),
                      ),
                    ],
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
