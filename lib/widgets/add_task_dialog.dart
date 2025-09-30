import 'package:flutter/material.dart';

class AddTaskDialog extends StatelessWidget {
  final Function(String) onTaskAdded;

  const AddTaskDialog({super.key, required this.onTaskAdded});

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();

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
              onTaskAdded(controller.text.trim());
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
  }
}
