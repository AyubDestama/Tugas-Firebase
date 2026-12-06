import 'package:cloud_firestore/cloud_firestore.dart';

class Controller {
  final CollectionReference users =
      FirebaseFirestore.instance.collection('users');

  // READ (real-time)
  Stream<QuerySnapshot> StreamUsers() {
    return users.orderBy('createdAt', descending: false).snapshots();
  }

  // CREATE
  Future<void> createUsers({
    required String name,
    required String description,
  }) {
    return users.add({
      'name': name.trim(),
      'description': description.trim(),
      'createdAt': DateTime.now().toIso8601String(),
    });
  }
}