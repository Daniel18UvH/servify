import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/service_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Stream<List<ServiceModel>> streamServices() {
    return _db.collection('services').snapshots().map((snap) =>
        snap.docs.map((d) => ServiceModel.fromMap(d.id, d.data())).toList());
  }

  Future<DocumentReference> addService(ServiceModel s) {
    return _db.collection('services').add(s.toMap());
  }

  Future<void> updateService(String id, Map<String, dynamic> data) {
    return _db.collection('services').doc(id).update(data);
  }

  Future<void> deleteService(String id) {
    return _db.collection('services').doc(id).delete();
  }
}
