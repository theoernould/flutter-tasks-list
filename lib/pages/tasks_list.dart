import 'package:flutter/material.dart';
import '../widgets/add_task_dialog.dart';
import '../widgets/task_item.dart';
import '../models/task.dart';
import '../services/task_storage_service.dart';

class TasksListPage extends StatefulWidget {
  const TasksListPage({super.key});

  @override
  State<TasksListPage> createState() => _TasksListPageState();
}

class _TasksListPageState extends State<TasksListPage> {
  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  // Charger les tâches sauvegardées
  Future<void> _loadTasks() async {
    final loadedTasks = await TaskStorageService.loadTasks();
    setState(() {
      tasks = loadedTasks;
    });
  }

  // Sauvegarder les tâches
  Future<void> _saveTasks() async {
    await TaskStorageService.saveTasks(tasks);
  }

  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AddTaskDialog(
          onTaskAdded: (taskText) {
            setState(() {
              tasks.add(Task(text: taskText));
            });
            _saveTasks(); // Sauvegarder après ajout
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Mes Tâches", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.blue,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddTaskDialog,
        backgroundColor: Colors.blue,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Créer une tâche",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body:
          tasks.isEmpty
              ? const Center(
                child: Text(
                  "Commencez par créer votre première tâche",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              )
              : ListView.builder(
                padding: const EdgeInsets.all(8.0),
                itemCount: tasks.length,
                itemBuilder: (context, index) {
                  return TaskItem(
                    task: tasks[index],
                    index: index,
                    onTaskToggle: () {
                      setState(() {
                        tasks[index].isDone = !tasks[index].isDone;
                      });
                      _saveTasks(); // Sauvegarder après modification
                    },
                    onTaskDelete: (deletedTask, deletedIndex) {
                      setState(() {
                        tasks.removeAt(deletedIndex);
                      });
                      _saveTasks(); // Sauvegarder après suppression

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Tâche "${deletedTask.text}" supprimée',
                          ),
                          action: SnackBarAction(
                            label: 'Annuler',
                            onPressed: () {
                              setState(() {
                                tasks.insert(deletedIndex, deletedTask);
                              });
                              _saveTasks(); // Sauvegarder après annulation
                            },
                          ),
                          duration: const Duration(seconds: 3),
                        ),
                      );
                    },
                  );
                },
              ),
    );
  }
}
