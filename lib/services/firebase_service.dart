import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Update task status (e.g., from 'pending' to 'completed')
  Future<void> updateTaskStatus(String docId, String newStatus) async {
    try {
      await _db.collection('tasks').doc(docId).update({
        'status': newStatus,
      });
    } catch (e) {
      print("Firestore Update Error: $e");
    }
  }

  // Delete a task from the dashboard
  Future<void> deleteTask(String docId) async {
    try {
      await _db.collection('tasks').doc(docId).delete();
    } catch (e) {
      print("Firestore Delete Error: $e");
    }
  }
}