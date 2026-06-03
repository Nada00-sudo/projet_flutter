// ============================================================
// CONTROLLER : DatabaseController
// Stockage en mémoire (compatible Web + Mobile)
// ============================================================

import '../models/task.dart';
import '../models/user.dart';

class DatabaseController {
  // Stockage en mémoire
  static final List<User> _users = [];
  static final List<Task> _tasks = [];
  static int _userIdCounter = 1;
  static int _taskIdCounter = 1;

  // ---- CRUD Users ----

  static Future<int> insertUser(User user) async {
    final exists = _users.any((u) => u.email == user.email);
    if (exists) return -1;
    user.id = _userIdCounter++;
    _users.add(user);
    return user.id!;
  }

  static Future<User?> getUser(String email, String password) async {
    try {
      return _users.firstWhere(
          (u) => u.email == email && u.password == password);
    } catch (_) {
      return null;
    }
  }

  static Future<bool> emailExists(String email) async {
    return _users.any((u) => u.email == email);
  }

  // ---- CRUD Tasks ----

  static Future<int> insertTask(Task task) async {
    task.id = _taskIdCounter++;
    _tasks.add(task);
    return task.id!;
  }

  static Future<List<Task>> getAllTasks() async {
    final sorted = List<Task>.from(_tasks);
    sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted;
  }

  static Future<int> updateTask(Task task) async {
    final index = _tasks.indexWhere((t) => t.id == task.id);
    if (index == -1) return 0;
    _tasks[index] = task;
    return 1;
  }

  static Future<int> deleteTask(int id) async {
    final before = _tasks.length;
    _tasks.removeWhere((t) => t.id == id);
    return _tasks.length < before ? 1 : 0;
  }
}
