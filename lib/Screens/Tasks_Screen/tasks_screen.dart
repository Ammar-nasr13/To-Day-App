import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Models/task_data.dart';
import 'add_tasks.dart';
import 'tasks_listview.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Tasksscreen extends StatefulWidget {
  static const String screenRoute = 'Tasksscreen';
  const Tasksscreen({super.key});
  @override
  State<Tasksscreen> createState() => _TasksscreenState();
}

class _TasksscreenState extends State<Tasksscreen> {
  final _auth = FirebaseAuth.instance;
  late User sinedInuser;

  @override
  void initState() {
    super.initState();
    getCurrentUser();
  }

  void getCurrentUser() {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        sinedInuser = user;
        print(sinedInuser.email);
      }
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // add button
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            isScrollControlled: true,
            context: context,
            builder: (context) => SingleChildScrollView(
              child: Container(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Addtaskscreen((newTaskTitle) {}),
              ),
            ),
          );
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.indigo[400],
      ),

      backgroundColor: Colors.teal[400],

      body: Container(
        padding: const EdgeInsets.only(
          top: 50,
          left: 20,
          right: 20,
          bottom: 80,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.playlist_add_check, size: 40, color: Colors.white),
                SizedBox(width: 20),
                Text(
                  "TO Day Do",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            // text for tasks
            Text(
              // number of tasks
              "${Provider.of<TaskData>(context).tasks.length} Tasks",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),

            // tasks
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                ),

                // Call listview
                child: Taskslist(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
