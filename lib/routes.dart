import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_user_screen.dart';
import 'screens/home_provider_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/add_service_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/edit_service_screen.dart';

final Map<String, WidgetBuilder> appRoutes = {
  SplashScreen.routeName: (_) => const SplashScreen(),
  WelcomeScreen.routeName: (_) => const WelcomeScreen(),
  LoginScreen.routeName: (_) => const LoginScreen(),
  RegisterScreen.routeName: (_) => const RegisterScreen(),
  HomeUserScreen.routeName: (_) => const HomeUserScreen(),
  HomeProviderScreen.routeName: (_) => const HomeProviderScreen(),
  ProfileScreen.routeName: (_) => const ProfileScreen(),
  AddServiceScreen.routeName: (_) => const AddServiceScreen(),
  EditProfileScreen.routeName: (_) => const EditProfileScreen(),
  EditServiceScreen.routeName: (_) => const EditServiceScreen(),
};
