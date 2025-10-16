import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';
import 'home_user_screen.dart';
import 'home_provider_screen.dart';
import 'register_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final AuthService _auth = AuthService();
  bool loading = false;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  void submit() async {
    setState(() => loading = true);
    try {
      final user =
          await _auth.signIn(_email.text.trim(), _password.text.trim());
      if (user != null) {
        final doc = await _db.collection('users').doc(user.uid).get();
        final isProvider = doc.data()?['isProvider'] == true;
        Navigator.pushReplacementNamed(
            context,
            isProvider
                ? HomeProviderScreen.routeName
                : HomeUserScreen.routeName);
      }
    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.message ?? 'Error')));
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
          child: Column(
            children: [
              Image.asset('assets/logo_circle.png', width: 120),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12)),
                child: Column(
                  children: [
                    TextField(
                        controller: _email,
                        decoration: const InputDecoration(labelText: 'CORREO')),
                    const SizedBox(height: 8),
                    TextField(
                        controller: _password,
                        decoration:
                            const InputDecoration(labelText: 'CONTRASEÑA'),
                        obscureText: true),
                    const SizedBox(height: 12),
                    ElevatedButton(
                        onPressed: loading ? null : submit,
                        child: loading
                            ? const CircularProgressIndicator()
                            : const Text('INICIAR SESION')),
                    TextButton(
                        onPressed: () {},
                        child: const Text('¿OLVIDASTE TU CONTRASEÑA?',
                            style: TextStyle(color: Colors.white))),
                    const SizedBox(height: 8),
                    OutlinedButton(
                        onPressed: () => Navigator.pushNamed(
                            context, RegisterScreen.routeName),
                        style: OutlinedButton.styleFrom(
                            backgroundColor: Colors.white),
                        child: const Text('CREAR CUENTA',
                            style: TextStyle(color: Colors.black))),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
