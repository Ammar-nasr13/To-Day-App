import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Models/task_data.dart';

class Addtaskscreen extends StatelessWidget {
  final Function addTaskCallback;
  Addtaskscreen(this.addTaskCallback);

  @override
  Widget build(BuildContext context) {
    String? newTextTitle;
    return Container(
      padding: EdgeInsets.all(30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "Add Task",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.indigo[400],
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),

          TextField(
            textAlign: TextAlign.center,
            autofocus: true,
            onChanged: (newText) {
              newTextTitle = newText;
            },
          ),
          SizedBox(height: 20),
          TextButton(
            onPressed: () {
              Provider.of<TaskData>(context, listen: false,).addTask(newTextTitle!);
              Navigator.pop(context);
            },
            child: Text("Add"),
            style: TextButton.styleFrom(
              foregroundColor: Colors.white,
              backgroundColor: Colors.teal[400],
            ),
          ),
        ],
      ),
    );
  }
}
