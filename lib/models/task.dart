class Task {
  bool isDone;
  String text;

  Task({required this.text, this.isDone = false});

  // Convertir une tâche en Map pour la sérialisation JSON
  Map<String, dynamic> toJson() {
    return {'text': text, 'isDone': isDone};
  }

  // Créer une tâche à partir d'un Map JSON
  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(text: json['text'] ?? '', isDone: json['isDone'] ?? false);
  }
}
