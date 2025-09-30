import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import '../models/task.dart';

class TaskStorageService {
  static const String _fileName = 'tasks.json';

  // Obtenir le chemin du fichier de sauvegarde
  static Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    return directory.path;
  }

  static Future<File> get _localFile async {
    final path = await _localPath;
    return File('$path/$_fileName');
  }

  // Sauvegarder la liste des tâches
  static Future<void> saveTasks(List<Task> tasks) async {
    try {
      final file = await _localFile;
      final List<Map<String, dynamic>> tasksJson =
          tasks.map((task) => task.toJson()).toList();
      await file.writeAsString(jsonEncode(tasksJson));
    } catch (e) {
      print('Erreur lors de la sauvegarde des tâches: $e');
    }
  }

  // Charger la liste des tâches
  static Future<List<Task>> loadTasks() async {
    try {
      final file = await _localFile;

      // Vérifier si le fichier existe
      if (!await file.exists()) {
        return [];
      }

      final String contents = await file.readAsString();

      if (contents.isEmpty) {
        return [];
      }

      final List<dynamic> tasksJson = jsonDecode(contents);
      return tasksJson
          .map((taskJson) => Task.fromJson(taskJson as Map<String, dynamic>))
          .toList();
    } catch (e) {
      // En cas d'erreur de désérialisation, retourner une liste vide
      print('Erreur lors du chargement des tâches: $e');
      return [];
    }
  }

  // Effacer toutes les tâches sauvegardées
  static Future<void> clearTasks() async {
    try {
      final file = await _localFile;
      if (await file.exists()) {
        await file.delete();
      }
    } catch (e) {
      print('Erreur lors de la suppression des tâches: $e');
    }
  }
}
