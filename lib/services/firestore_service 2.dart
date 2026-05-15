import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final String _uid = FirebaseAuth.instance.currentUser!.uid;

  // Add Task
  Future<void> addTask(TaskModel task) async {
    try {
      await _db.collection('tasks').add(task.toMap());
    } catch (e) {
      rethrow;
    }
  }

  // Get Tasks Stream for Current User
  Stream<List<TaskModel>> getTasks() {
    return _db
        .collection('tasks')
        .where('userId', isEqualTo: _uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TaskModel.fromMap(doc.data(), doc.id))
            .toList());
  }

  // Update Task
  Future<void> updateTask(TaskModel task) async {
    try {
      await _db.collection('tasks').doc(task.id).update(task.toMap());
    } catch (e) {
      rethrow;
    }
  }

  // Delete Task
  Future<void> deleteTask(String taskId) async {
    try {
      await _db.collection('tasks').doc(taskId).delete();
    } catch (e) {
      rethrow;
    }
  }

  // Toggle Task Status
  Future<void> toggleTaskStatus(String taskId, String currentStatus) async {
    try {
      String newStatus = currentStatus == 'pending' ? 'completed' : 'pending';
      await _db.collection('tasks').doc(taskId).update({'status': newStatus});
    } catch (e) {
      rethrow;
    }
  }
}
