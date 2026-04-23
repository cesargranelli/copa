import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../data/repositories/auth/auth_repository.dart';
import '../../../../data/repositories/user/user_repository.dart';
import '../../../../routing/routes.dart';
import '../../../core/ui/loading_overlay.dart';
import '../view_model/signin_view_model.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => SignInViewModel(
        authRepository: ctx.read<AuthRepository>(),
        userRepository: ctx.read<UserRepository>(),
      ),
      child: Consumer<SignInViewModel>(
        builder: (context, vm, _) {
          return Scaffold(
            appBar: AppBar(title: const Text('Sign In')),
            body: LoadingOverlay(
              visible: vm.loading,
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        const SizedBox(height: 16),
                        Icon(
                          Icons.sports_soccer,
                          size: 96,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(height: 32),
                        TextFormField(
                          controller: _emailCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(Icons.alternate_email),
                          ),
                          keyboardType: TextInputType.emailAddress,
                          validator: _emailValidator,
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: _passCtrl,
                          decoration: const InputDecoration(
                            labelText: 'Password',
                            prefixIcon: Icon(Icons.lock_outline),
                          ),
                          obscureText: true,
                          validator: (v) => (v == null || v.length < 6)
                              ? 'Mínimo 6 caracteres'
                              : null,
                        ),
                        const SizedBox(height: 24),
                        FilledButton(
                          onPressed: vm.loading
                              ? null
                              : () => _submit(context, vm),
                          child: const Text('Enter'),
                        ),
                        TextButton(
                          onPressed: vm.loading
                              ? null
                              : () => _goSignup(context),
                          child: const Text('Sign Up'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _submit(BuildContext context, SignInViewModel vm) async {
    if (!_formKey.currentState!.validate()) return;
    final user = await vm.signIn(
      email: _emailCtrl.text.trim(),
      password: _passCtrl.text,
    );
    if (!context.mounted) return;

    if (user != null) {
      context.go(Routes.dashboard);
    } else if (vm.errorMessage != null) {
      final msg = vm.errorMessage!;
      if (msg.contains('user-not-found')) {
        context.push(
          '${Routes.signup}?email=${Uri.encodeComponent(_emailCtrl.text.trim())}'
          '&password=${Uri.encodeComponent(_passCtrl.text)}',
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
      }
    }
  }

  void _goSignup(BuildContext context) {
    context.push(
      '${Routes.signup}?email=${Uri.encodeComponent(_emailCtrl.text.trim())}'
      '&password=${Uri.encodeComponent(_passCtrl.text)}',
    );
  }

  String? _emailValidator(String? v) {
    if (v == null || v.isEmpty) return 'Obrigatório';
    final re = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!re.hasMatch(v)) return 'Email inválido';
    return null;
  }
}
