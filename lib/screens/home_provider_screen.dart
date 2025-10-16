import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../widgets/service_card.dart';
import '../providers/user_provider.dart';
import '../models/service_model.dart';
import 'add_service_screen.dart';
import 'profile_screen.dart';

class HomeProviderScreen extends StatelessWidget {
  static const routeName = '/home_provider';
  const HomeProviderScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final fs = FirestoreService();
    final userProv = Provider.of<UserProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Servify (Proveedor)',
            style: TextStyle(color: Colors.black)),
        actions: [
          IconButton(
              onPressed: () =>
                  Navigator.pushNamed(context, ProfileScreen.routeName),
              icon: const Icon(Icons.person, color: Colors.white)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: () =>
            Navigator.pushNamed(context, AddServiceScreen.routeName),
        child: const Icon(Icons.add),
      ),
      body: StreamBuilder<List<ServiceModel>>(
        stream: fs.streamServices(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final services = snap.data!;
          final userId = userProv.firebaseUser?.uid ?? '';

          final myServices =
              services.where((s) => s.providerId == userId).toList();

          return ListView.builder(
            padding: const EdgeInsets.only(top: 12, bottom: 24),
            itemCount: myServices.length,
            itemBuilder: (context, i) => ServiceCard(
              service: myServices[i],
              onContact: () {},
              onEdit: () {
                Navigator.pushNamed(context, '/edit_service',
                    arguments: myServices[i]);
              },
              onDelete: () {
                fs.deleteService(myServices[i].id);
              },
            ),
          );
        },
      ),
    );
  }
}
