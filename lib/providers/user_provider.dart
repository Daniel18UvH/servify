import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_service.dart';

class UserProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  User? firebaseUser;
  Map<String, dynamic>? profileData;

  UserProvider() {
    _authService.authStateChanges().listen((u) {
      firebaseUser = u;
      if (u == null) {
        profileData = null;
      } else {
        _loadProfile(u.uid);
      }
      notifyListeners();
    });
  }

  Future<void> _loadProfile(String uid) async {
    final doc = await _authService.getProfile(uid);
    profileData = doc.data();
    notifyListeners();
  }

  bool get isLogged => firebaseUser != null;
  bool get isProvider => profileData?['isProvider'] == true;

  Future<void> signOut() => _authService.signOut();
}
