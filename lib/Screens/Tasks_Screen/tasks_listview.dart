import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Models/task_data.dart';
import 'tasks_list.dart';

class Taskslist extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<TaskData>(
      builder: (context, TaskData, child) {
        return ListView.builder(
          itemCount: TaskData.tasks.length,
          itemBuilder: (context, index) {
            return TaskTile(
              isChecked: TaskData.tasks[index].isDone,
              taskTitle: TaskData.tasks[index].name,
              CheckboxChange: (newValue) {
                TaskData.updateTask(TaskData.tasks[index]);
              },
              listTiledelete: () {
                TaskData.deleteTask(TaskData.tasks[index]);
              },
            );
          },
        );
      },
    );
  }
}
