import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatelessWidget {
  static const routeName = '/profile';
  const ProfileScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final userProv = Provider.of<UserProvider>(context);
    final data = userProv.profileData ?? {};
    return Scaffold(
      appBar: AppBar(
          title: const Text('Perfil', style: TextStyle(color: Colors.black))),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 20),
            CircleAvatar(
                radius: 48,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 56, color: AppTheme.primary)),
            const SizedBox(height: 12),
            Text(data['name'] ?? 'Nombre',
                style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 18)),
            const SizedBox(height: 8),
            Card(
              margin: const EdgeInsets.all(16),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Text('EMAIL: ${data['email'] ?? ''}'),
                    const SizedBox(height: 6),
                    Text(
                        'ROL: ${data['isProvider'] == true ? 'Proveedor' : 'Usuario'}'),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton(
                            onPressed: () => Navigator.pushNamed(
                                context, EditProfileScreen.routeName),
                            child: const Text('EDITAR')),
                        const SizedBox(width: 8),
                        ElevatedButton(
                            onPressed: () => userProv.signOut(),
                            style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red),
                            child: const Text('ELIMINAR SESIÓN')),
                      ],
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
