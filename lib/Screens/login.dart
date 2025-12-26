import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'comentarios.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final email = TextEditingController();
  final password = TextEditingController();
  final auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: email, decoration: const InputDecoration(labelText: 'Correo')),
            TextField(controller: password, obscureText: true, decoration: const InputDecoration(labelText: 'Contraseña')),
            ElevatedButton(
              onPressed: () async {
                try {
                  await auth.login(email.text, password.text);
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const ComentariosScreen()),
                  );
                } catch (e) {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(content: Text(e.toString())),
                  );
                }
              },
              child: const Text('Ingresar'),
            )
          ],
        ),
      ),
    );
  }
}
