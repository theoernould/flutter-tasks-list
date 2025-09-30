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
  List<Task> tasks = [
    Task(text: "Faire les courses"),
    Task(text: "Réviser pour l'examen", isDone: true),
    Task(text: "Appeler le médecin"),
  ];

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
        onPressed: () {},
        backgroundColor: Colors.blue,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text(
          "Créer une tâche",
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8.0),
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return GestureDetector(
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
          );
        },
      ),
    );
  }
}
