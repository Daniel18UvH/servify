import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../services/auth_service.dart';

class EditProfileScreen extends StatefulWidget {
  static const routeName = '/edit_profile';
  const EditProfileScreen({super.key});
  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _name = TextEditingController();
  final AuthService _auth = AuthService();
  bool loading = false;

  @override
  void initState() {
    super.initState();
    final prov = Provider.of<UserProvider>(context, listen: false);
    _name.text = prov.profileData?['name'] ?? '';
  }

  void save() async {
    setState(() => loading = true);
    final prov = Provider.of<UserProvider>(context, listen: false);
    try {
      await _auth.updateProfile(prov.firebaseUser!.uid, {'name': _name.text});
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Guardado')));
      Navigator.pop(context);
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
          title: const Text('EDITAR', style: TextStyle(color: Colors.black))),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          TextField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'NOMBRE COMPLETO')),
          const SizedBox(height: 10),
          ElevatedButton(
              onPressed: loading ? null : save, child: const Text('EDITAR'))
        ]),
      ),
    );
  }
}
