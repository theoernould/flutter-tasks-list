import 'package:flutter/material.dart';

class TasksListPage extends StatefulWidget {
  const TasksListPage({super.key});

  @override
  State<TasksListPage> createState() => _TasksListPageState();
}

class Task {
  bool isDone;
  String text;

  Task({required this.text, this.isDone = false});
}

class _TasksListPageState extends State<TasksListPage> {
  List<Task> tasks = [];

  void _showAddTaskDialog() {
    final TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Nouvelle tâche"),
          backgroundColor: Colors.white,
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(
              hintText: "Entrez le texte de la tâche",
              border: OutlineInputBorder(),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.blue),
              ),
            ),
            autofocus: true,
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  setState(() {
                    tasks.add(Task(text: controller.text.trim()));
                  });
                  Navigator.of(context).pop();
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text("Créer"),
            ),
          ],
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
                  return Dismissible(
                    key: Key(tasks[index].text + index.toString()),
                    direction: DismissDirection.startToEnd,
                    onDismissed: (direction) {
                      final deletedTask = tasks[index];
                      setState(() {
                        tasks.removeAt(index);
                      });

                      // Afficher un SnackBar avec option d'annulation
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Tâche "${deletedTask.text}" supprimée',
                          ),
                          action: SnackBarAction(
                            label: 'Annuler',
                            onPressed: () {
                              setState(() {
                                tasks.insert(index, deletedTask);
                              });
                            },
                          ),
                          duration: const Duration(seconds: 3),
                        ),
                      );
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
                      onTap: () {
                        setState(() {
                          tasks[index].isDone = !tasks[index].isDone;
                        });
                      },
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
                              value: tasks[index].isDone,
                              onChanged: (bool? value) {
                                setState(() {
                                  tasks[index].isDone = value ?? false;
                                });
                              },
                              activeColor: Colors.white,
                              checkColor: Colors.blue,
                              side: const BorderSide(color: Colors.white),
                            ),
                            Expanded(
                              child: Text(
                                tasks[index].text,
                                style: TextStyle(
                                  fontSize: 16.0,
                                  color: Colors.white,
                                  decorationColor: Colors.white,
                                  decorationThickness: 2.0,
                                  decoration:
                                      tasks[index].isDone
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
                },
              ),
    );
  }
}
