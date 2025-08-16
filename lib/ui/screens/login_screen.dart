import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/auth/auth_event.dart';
import '../../bloc/auth/auth_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailCtrl = TextEditingController(text: 'admin@restaurant.com');
  final passCtrl = TextEditingController(text: '1234');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthAuthenticated) {
            Navigator.pushReplacementNamed(context, '/dashboard');
          } else if (state is AuthError) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          final cs = Theme.of(context).colorScheme;
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.restaurant_menu, size: 64, color: Colors.red, ),
                    const SizedBox(height: 16),
                    Text('Restaurant Console',
                        style: Theme.of(context).textTheme.headlineSmall),
                    const SizedBox(height: 24),
                    TextField(decoration: const InputDecoration(labelText: 'Email'), controller: emailCtrl),
                    const SizedBox(height: 12),
                    TextField(decoration: const InputDecoration(labelText: 'Password'), controller: passCtrl, obscureText: true),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: state is AuthLoading ? null : () {
                        context.read<AuthBloc>().add(LoginRequested(emailCtrl.text, passCtrl.text));
                      },
                      child: state is AuthLoading ? const CircularProgressIndicator() : const Text('Login'),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
