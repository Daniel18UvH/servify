import 'package:flutter/material.dart';
import '../models/service_model.dart';
import '../services/firestore_service.dart';

class EditServiceScreen extends StatefulWidget {
  static const routeName = '/edit_service';
  const EditServiceScreen({super.key});
  @override
  State<EditServiceScreen> createState() => _EditServiceScreenState();
}

class _EditServiceScreenState extends State<EditServiceScreen> {
  final _title = TextEditingController();
  final _category = TextEditingController();
  final _description = TextEditingController();
  final _fs = FirestoreService();
  bool loading = false;
  late ServiceModel service;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final arg = ModalRoute.of(context)!.settings.arguments;
    if (arg is ServiceModel) {
      service = arg;
      _title.text = service.title;
      _category.text = service.category;
      _description.text = service.description;
    }
  }

  void save() async {
    setState(() => loading = true);
    await _fs.updateService(service.id, {
      'title': _title.text,
      'category': _category.text,
      'description': _description.text,
    });
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('EDITAR', style: TextStyle(color: Colors.black))),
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
              onPressed: loading ? null : save, child: const Text('EDITAR')),
        ]),
      ),
    );
  }
}
