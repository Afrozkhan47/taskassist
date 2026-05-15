import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/task_model.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Collection reference
  CollectionReference get _tasksCollection => _firestore.collection('tasks');

  // Add Task
  Future<void> addTask(TaskModel task) async {
    try {
      await _tasksCollection.add(task.toMap());
    } catch (e) {
      rethrow;
    }
  }

  // Update Task
  Future<void> updateTask(TaskModel task) async {
    try {
      if (task.id != null) {
        await _tasksCollection.doc(task.id).update(task.toMap());
      }
    } catch (e) {
      rethrow;
    }
  }

  // Delete Task
  Future<void> deleteTask(String taskId) async {
    try {
      await _tasksCollection.doc(taskId).delete();
    } catch (e) {
      rethrow;
    }
  }

  // Get Tasks for Current User
  Stream<List<TaskModel>> getTasks() {
    String currentUserId = _auth.currentUser?.uid ?? '';
    
    return _tasksCollection
        .where('userId', isEqualTo: currentUserId)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return TaskModel.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  // Mark Task as Completed/Pending
  Future<void> toggleTaskStatus(String taskId, String newStatus) async {
    try {
      await _tasksCollection.doc(taskId).update({'status': newStatus});
    } catch (e) {
      rethrow;
    }
  }
}
