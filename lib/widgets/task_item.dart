import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskItem extends StatelessWidget {
  final Task task;
  final int index;
  final VoidCallback onTaskToggle;
  final Function(Task task, int index) onTaskDelete;

  const TaskItem({
    super.key,
    required this.task,
    required this.index,
    required this.onTaskToggle,
    required this.onTaskDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(task.text + index.toString()),
      direction: DismissDirection.startToEnd,
      onDismissed: (direction) {
        onTaskDelete(task, index);
      },
      background: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: 20.0),
        margin: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: const Row(
          children: [
            Icon(Icons.delete, color: Colors.white, size: 30),
            SizedBox(width: 8),
            Text(
              'Supprimer',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
      child: GestureDetector(
        onTap: onTaskToggle,
        child: Container(
          margin: const EdgeInsets.all(8.0),
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.blue,
            borderRadius: BorderRadius.circular(8.0),
            boxShadow: [
              BoxShadow(
                color: Colors.grey[200]!,
                spreadRadius: 1,
                blurRadius: 3,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Checkbox(
                value: task.isDone,
                onChanged: (bool? value) {
                  onTaskToggle();
                },
                activeColor: Colors.white,
                checkColor: Colors.blue,
                side: const BorderSide(color: Colors.white),
              ),
              Expanded(
                child: Text(
                  task.text,
                  style: TextStyle(
                    fontSize: 16.0,
                    color: Colors.white,
                    decorationColor: Colors.white,
                    decorationThickness: 2.0,
                    decoration:
                        task.isDone
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
