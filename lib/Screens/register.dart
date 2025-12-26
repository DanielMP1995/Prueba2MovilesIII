import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final email = TextEditingController();
  final password = TextEditingController();
  final auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: email, decoration: const InputDecoration(labelText: 'Correo')),
            TextField(controller: password, obscureText: true, decoration: const InputDecoration(labelText: 'Contraseña')),
            ElevatedButton(
              onPressed: () async {
                try {
                  await auth.register(email.text, password.text);
                  Navigator.pop(context);
                } catch (e) {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(content: Text(e.toString())),
                  );
                }
              },
              child: const Text('Registrar'),
            )
          ],
        ),
      ),
    );
  }
}
