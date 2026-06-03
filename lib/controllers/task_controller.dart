// ============================================================
// CONTROLLER : TaskController
// Logique métier des tâches
// ============================================================

import '../models/task.dart';
import 'database_controller.dart';

class TaskController {
  // Récupérer toutes les tâches
  static Future<List<Task>> fetchTasks() async {
    return await DatabaseController.getAllTasks();
  }

  // Ajouter une tâche
  static Future<bool> addTask(String title, String description, String priority) async {
    if (title.trim().isEmpty) return false;
    final task = Task(
      title: title.trim(),
      description: description.trim(),
      priority: priority,
    );
    final id = await DatabaseController.insertTask(task);
    return id > 0;
  }

  // Modifier une tâche
  static Future<bool> editTask(Task task, String title, String description, String priority) async {
    if (title.trim().isEmpty) return false;
    task.title = title.trim();
    task.description = description.trim();
    task.priority = priority;
    final result = await DatabaseController.updateTask(task);
    return result > 0;
  }

  // Basculer état fait/non fait
  static Future<void> toggleDone(Task task) async {
    task.isDone = !task.isDone;
    await DatabaseController.updateTask(task);
  }

  // Supprimer une tâche
  static Future<bool> removeTask(int id) async {
    final result = await DatabaseController.deleteTask(id);
    return result > 0;
  }

  // Statistiques
  static Map<String, int> getStats(List<Task> tasks) {
    return {
      'total': tasks.length,
      'done': tasks.where((t) => t.isDone).length,
      'pending': tasks.where((t) => !t.isDone).length,
      'haute': tasks.where((t) => t.priority == 'Haute' && !t.isDone).length,
    };
  }
}
