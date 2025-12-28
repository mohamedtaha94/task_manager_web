import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../domain/task_repository.dart';
import '../domain/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  TaskRepositoryImpl(this.firestore, this.auth);

  CollectionReference get _tasks => firestore.collection('tasks');

  @override
  Stream<List<TaskModel>> getTasks() {
    return _tasks
        .where('userId', isEqualTo: auth.currentUser!.uid)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => TaskModel.fromMap(
                doc.id, doc.data() as Map<String, dynamic>))
            .toList());
  }

  @override
  Future<void> addTask(TaskModel task) {
    return _tasks.add({
      ...task.toMap(),
      'userId': auth.currentUser!.uid,
    });
  }

  @override
  Future<void> updateTask(TaskModel task) {
    return _tasks.doc(task.id).update(task.toMap());
  }

  @override
  Future<void> deleteTask(String id) {
    return _tasks.doc(id).delete();
  }
}
