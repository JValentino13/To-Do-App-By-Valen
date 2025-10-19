import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  // Get collections
  final CollectionReference tasks =
    FirebaseFirestore.instance.collection('tasks');

  // CREATE
  Future<void> addTask (String task, String subject) {
    return tasks.add({
      'task' : task,
      'subject' : subject,
      'timestamp' : Timestamp.now()
    });
  }

  // READ
  Stream<QuerySnapshot> getTaskStream () {
    final taskStream =
      tasks.orderBy('timestamp', descending: true).snapshots();

      return taskStream;
  }

  // UPDATE
  Future<void> editTask (String docID, String newTask, String newSubject) {
    return tasks.doc(docID).update({
      'task' : newTask,
      'subject' : newSubject,
      'timestamp' : Timestamp.now()
    });
  }

  // DELETE
  Future<void> deleteTask(docID) {
    return tasks.doc(docID).delete();
  }

}