import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'register_screen.dart';

class WelcomeScreen extends StatelessWidget {
  static const routeName = '/welcome';
  const WelcomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Image.asset('assets/logo_circle.png', width: 140),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () =>
                  Navigator.pushNamed(context, LoginScreen.routeName),
              child: const Text('INICIAR SESION'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              style: OutlinedButton.styleFrom(backgroundColor: Colors.white),
              onPressed: () =>
                  Navigator.pushNamed(context, RegisterScreen.routeName),
              child: const Text('CREAR CUENTA',
                  style: TextStyle(color: Colors.black)),
            ),
          ]),
        ),
      ),
    );
  }
}
