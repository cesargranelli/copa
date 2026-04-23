import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../data/repositories/auth/auth_repository.dart';
import '../../../routing/routes.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = context.read<AuthRepository>();
    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF488AFF)),
              child: Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  'Copa',
                  style: TextStyle(color: Colors.white, fontSize: 28),
                ),
              ),
            ),
            _item(context, Icons.person, 'Perfil', Routes.profile),
            _item(context, Icons.edit_note, 'Palpite', Routes.palpite),
            _item(context, Icons.article, 'Resultado', Routes.resultado),
            _item(context, Icons.emoji_events, 'Ranking', Routes.campeonato),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Sair'),
              onTap: () async {
                Navigator.of(context).pop();
                await authRepo.signOut();
                if (context.mounted) {
                  context.go(Routes.signin);
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(
      BuildContext context, IconData icon, String label, String route) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () {
        Navigator.of(context).pop();
        context.go(route);
      },
    );
  }
}
