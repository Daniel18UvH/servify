import 'package:flutter/material.dart';
import '../services/auth_service.dart';

class RegisterScreen extends StatefulWidget {
  static const routeName = '/register';
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  bool isProvider = false;
  bool loading = false;
  final AuthService _auth = AuthService();

  void submit() async {
    setState(() => loading = true);
    try {
      final u = await _auth.register(
        name: _name.text.trim(),
        email: _email.text.trim(),
        password: _password.text.trim(),
        isProvider: isProvider,
      );
      if (u != null) {
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Registrado correctamente')));
        Navigator.pop(context);
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('REGISTRO', style: TextStyle(color: Colors.black))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'NOMBRE COMPLETO')),
          const SizedBox(height: 8),
          TextField(
              controller: _email,
              decoration: const InputDecoration(labelText: 'CORREO')),
          const SizedBox(height: 8),
          TextField(
              controller: _phone,
              decoration: const InputDecoration(labelText: 'TELEFONO')),
          const SizedBox(height: 8),
          TextField(
              controller: _password,
              decoration: const InputDecoration(labelText: 'CONTRASEÑA'),
              obscureText: true),
          const SizedBox(height: 12),
          Row(children: [
            Checkbox(
                value: isProvider,
                onChanged: (v) => setState(() => isProvider = v ?? false)),
            const Text('Registrarme como proveedor',
                style: TextStyle(color: Colors.white)),
          ]),
          ElevatedButton(
              onPressed: loading ? null : submit,
              child: loading
                  ? const CircularProgressIndicator()
                  : const Text('REGISTRARME'))
        ]),
      ),
    );
  }
}
