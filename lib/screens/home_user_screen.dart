import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../widgets/service_card.dart';
import '../providers/user_provider.dart';
import '../models/service_model.dart';
import 'profile_screen.dart';

class HomeUserScreen extends StatelessWidget {
  static const routeName = '/home_user';
  const HomeUserScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final fs = FirestoreService();
    final userProv = Provider.of<UserProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Servify', style: TextStyle(color: Colors.black)),
        actions: [
          IconButton(
              onPressed: () =>
                  Navigator.pushNamed(context, ProfileScreen.routeName),
              icon: const Icon(Icons.person, color: Colors.white)),
        ],
      ),
      body: StreamBuilder<List<ServiceModel>>(
        stream: fs.streamServices(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final services = snap.data!;
          return ListView.builder(
            padding: const EdgeInsets.only(top: 12, bottom: 24),
            itemCount: services.length,
            itemBuilder: (context, i) => ServiceCard(
              service: services[i],
              onContact: () {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Contacto enviado')));
              },
            ),
          );
        },
      ),
    );
  }
}
