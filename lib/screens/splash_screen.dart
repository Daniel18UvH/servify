import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import 'welcome_screen.dart';
import 'home_user_screen.dart';
import 'home_provider_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routeName = '/';
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 800), check);
  }

  void check() {
    final userProv = Provider.of<UserProvider>(context, listen: false);
    if (!userProv.isLogged) {
      Navigator.pushReplacementNamed(context, WelcomeScreen.routeName);
    } else {
      if (userProv.isProvider) {
        Navigator.pushReplacementNamed(context, HomeProviderScreen.routeName);
      } else {
        Navigator.pushReplacementNamed(context, HomeUserScreen.routeName);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Center(child: Image.asset('assets/logo_circle.png', width: 140)));
  }
}
