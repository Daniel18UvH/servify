import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/firestore_service.dart';
import '../models/service_model.dart';
import '../providers/user_provider.dart';

class AddServiceScreen extends StatefulWidget {
  static const routeName = '/add_service';
  const AddServiceScreen({super.key});
  @override
  State<AddServiceScreen> createState() => _AddServiceScreenState();
}

class _AddServiceScreenState extends State<AddServiceScreen> {
  final _title = TextEditingController();
  final _category = TextEditingController();
  final _description = TextEditingController();
  final FirestoreService _fs = FirestoreService();
  bool loading = false;

  void submit() async {
    setState(() => loading = true);
    final user = Provider.of<UserProvider>(context, listen: false).firebaseUser;
    if (user == null) return;
    final s = ServiceModel(
        id: '',
        title: _title.text,
        category: _category.text,
        description: _description.text,
        providerId: user.uid);
    await _fs.addService(s);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('AGREGAR', style: TextStyle(color: Colors.black))),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(
              controller: _title,
              decoration: const InputDecoration(labelText: 'TITULO')),
          const SizedBox(height: 8),
          TextField(
              controller: _category,
              decoration: const InputDecoration(labelText: 'CATEGORIA')),
          const SizedBox(height: 8),
          TextField(
              controller: _description,
              decoration: const InputDecoration(labelText: 'DESCRIPCION'),
              maxLines: 4),
          const SizedBox(height: 12),
          ElevatedButton(
              onPressed: loading ? null : submit, child: const Text('AGREGAR')),
        ]),
      ),
    );
  }
}
