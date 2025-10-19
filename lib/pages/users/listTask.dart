// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:todo_app/firestore.dart';
// import '../../firestore.dart';

// class ListTask extends StatefulWidget {
//   const ListTask ({super.key});

//   @override 
//   State<ListTask> createState() => _ListTask();
// }

// class _ListTask extends State<ListTask> {

//   final FirestoreService firestoreService = FirestoreService();

//   final TextEditingController taskController = TextEditingController();
//   final TextEditingController subjectController = TextEditingController();

//   void openListBox({String? docID}) {
//     showDialog(context: context, builder: (context) => AlertDialog(
//       content: Column(
//         children: [
//           TextField(
//             controller: subjectController, 
//             decoration: InputDecoration(
//               border: OutlineInputBorder(),
//               hintText: 'Masukan Mata Pelajaran',
//             ),
//             ),
//           TextField(
//             controller: taskController,
//             decoration: InputDecoration(
//               border: OutlineInputBorder(),
//               hintText: 'Masukan Tugas',
//             ),
//             )
//         ],
//       ),
//       actions: [
//         // Save Button

//         ElevatedButton(
//           onPressed: () {
//             // Tambah Task
//             if (docID == null) {
//               firestoreService.addTask(taskController.text, subjectController.text);
//             }

//             // Update
//             else {
//               firestoreService.editTask(docID, taskController.text, subjectController.text);
//             }

//             taskController.clear();
//             subjectController.clear();

//             Navigator.pop(context);

//           },
//           child: Text('Add')
//           )
//       ],
//     ));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('My Tasks'),),
//       floatingActionButton: FloatingActionButton(
//         onPressed: openListBox,
//         child: const Icon(Icons.add),
//       ),

//       body: StreamBuilder<QuerySnapshot>(
//         stream: firestoreService.getTaskStream(), 
//         builder: (context, snapshot) {

//           if(snapshot.hasData) {
//             List tasksList = snapshot.data!.docs;

//             // Menampilkan data sebagai list
//             return ListView.builder(
//               itemCount: tasksList.length,
//               itemBuilder: (context, index) {
//                 // Ambil Semua data
//                 DocumentSnapshot document = tasksList[index];
//                 String docID = document.id;

//                 // Ambil task dari semua data
//                 Map<String, dynamic> data = 
//                   document.data() as Map<String, dynamic>;
//                 String subjectText = data['subject'];
//                 String taskText = data['task'];

//                 // Menapilkan data
//                 return ListTile(
//                   title: Row(
//                     children: [
//                       Text(subjectText),
//                       Text(taskText)
//                     ],
//                   ),
//                   trailing: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       // Update Button
//                       IconButton(
//                         onPressed: () => openListBox(docID: docID),
//                         icon: Icon(Icons.settings),
//                       ),

//                       // Delete Button
//                       IconButton(
//                         onPressed: () => firestoreService.deleteTask(docID),
//                         icon: Icon(Icons.delete),
//                       ),

//                     ],
//                   )
//                 );
//               }
//             );
//           } else {
//             return const Text('Tidak Ada Tugas..');
//           }
//         }
//         ),
//     );
//   }
// }


// UI DIPERBAHARUI

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/firestore.dart';
import '../../firestore.dart';

class ListTask extends StatefulWidget {
  const ListTask({super.key});

  @override 
  State<ListTask> createState() => _ListTask();
}

class _ListTask extends State<ListTask> {
  final FirestoreService firestoreService = FirestoreService();
  final TextEditingController taskController = TextEditingController();
  final TextEditingController subjectController = TextEditingController();

  void openListBox({String? docID}) {
    showDialog(
      context: context, 
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Text(
          docID == null ? 'Tambah Tugas Baru' : 'Edit Tugas',
          style: TextStyle(
            color: Colors.deepPurple,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: subjectController, 
              decoration: InputDecoration(
                labelText: 'Mata Pelajaran',
                labelStyle: TextStyle(color: Colors.deepPurple),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.deepPurple, width: 2),
                ),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: taskController,
              decoration: InputDecoration(
                labelText: 'Tugas',
                labelStyle: TextStyle(color: Colors.deepPurple),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.deepPurple, width: 2),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              if (docID == null) {
                firestoreService.addTask(taskController.text, subjectController.text);
              } else {
                firestoreService.editTask(docID, taskController.text, subjectController.text);
              }
              taskController.clear();
              subjectController.clear();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(docID == null ? 'Tambah' : 'Update'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text(
          'My Tasks',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: openListBox,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: firestoreService.getTaskStream(), 
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            List tasksList = snapshot.data!.docs;

            if (tasksList.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.assignment_outlined,
                      size: 80,
                      color: Colors.grey[400],
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Tidak Ada Tugas',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: tasksList.length,
              itemBuilder: (context, index) {
                DocumentSnapshot document = tasksList[index];
                String docID = document.id;
                Map<String, dynamic> data = document.data() as Map<String, dynamic>;
                String subjectText = data['subject'];
                String taskText = data['task'];

                return Card(
                  elevation: 2,
                  margin: EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    leading: CircleAvatar(
                      backgroundColor: Colors.deepPurple.withOpacity(0.1),
                      child: Icon(
                        Icons.assignment,
                        color: Colors.deepPurple,
                      ),
                    ),
                    title: Text(
                      subjectText,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(
                      taskText,
                      style: TextStyle(fontSize: 14),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () => openListBox(docID: docID),
                          icon: Icon(Icons.edit, color: Colors.blue),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.blue.withOpacity(0.1),
                          ),
                        ),
                        IconButton(
                          onPressed: () => firestoreService.deleteTask(docID),
                          icon: Icon(Icons.delete, color: Colors.red),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.red.withOpacity(0.1),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else {
            return Center(
              child: CircularProgressIndicator(
                color: Colors.deepPurple,
              ),
            );
          }
        },
      ),
    );
  }
}