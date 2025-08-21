import 'package:flutter/material.dart';

// import '../../Models/tasks.dart';

class TaskTile extends StatelessWidget {
  final bool isChecked;
  final String taskTitle;
  final Function(bool?) CheckboxChange;
  final Function() listTiledelete;

  TaskTile({
    required this.isChecked,
    required this.taskTitle,
    required this.CheckboxChange,
    required this.listTiledelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(
        taskTitle,
        style: TextStyle(
          decoration: isChecked ? TextDecoration.lineThrough : null,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
      trailing: Checkbox(
        activeColor: Colors.teal[400],
        value: isChecked,
        onChanged: CheckboxChange,
      ),
      onLongPress: listTiledelete,
    );
  }
}
