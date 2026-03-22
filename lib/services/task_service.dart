import 'package:to_do/models/task_model.dart';
import 'firebase_service.dart';

class TaskService {
  final FirebaseService _firebaseService = FirebaseService();

  /// Get all tasks
  Future<List<Task>> getAllTasks() async {
    return await _firebaseService.getTasks();
  }

  /// Get all tasks as stream
  Stream<List<Task>> getTasksStream() {
    return _firebaseService.getTasksStream();
  }

  /// Get tasks for a specific date
  Future<List<Task>> getTasksForDate(DateTime date) async {
    final allTasks = await _firebaseService.getTasks();
    return allTasks
        .where((task) =>
            task.dateTime.year == date.year &&
            task.dateTime.month == date.month &&
            task.dateTime.day == date.day)
        .toList();
  }

  /// Get pending bills
  Future<List<Task>> getPendingBills() async {
    final allTasks = await _firebaseService.getTasks();
    return allTasks
        .where((task) => task.type == 'bill' && !task.isCompleted)
        .toList();
  }

  /// Get completed bills
  Future<List<Task>> getCompletedBills() async {
    final allTasks = await _firebaseService.getTasks();
    return allTasks
        .where((task) => task.type == 'bill' && task.isCompleted)
        .toList();
  }

  /// Get bills as stream
  Stream<List<Task>> getBillsStream() {
    return _firebaseService.getBillsStream();
  }

  /// Add a new task
  Future<String> addTask(Task task) async {
    return await _firebaseService.addTask(task);
  }

  /// Update an existing task
  Future<void> updateTask(Task task) async {
    return await _firebaseService.updateTask(task);
  }

  /// Delete a task
  Future<void> deleteTask(String taskId) async {
    return await _firebaseService.deleteTask(taskId);
  }

  /// Get total amount of pending bills
  Future<double> getTotalPendingBills() async {
    final bills = await getPendingBills();
    double total = 0;
    for (var bill in bills) {
      total += (bill.billAmount ?? 0);
    }
    return total;
  }

  /// Get total amount of completed bills
  Future<double> getTotalCompletedBills() async {
    final bills = await getCompletedBills();
    double total = 0;
    for (var bill in bills) {
      total += (bill.billAmount ?? 0);
    }
    return total;
  }

  /// Get task by ID
  Future<Task?> getTaskById(String id) async {
    return await _firebaseService.getTaskById(id);
  }

  /// Mark task as completed
  Future<void> markTaskAsCompleted(String taskId, bool isCompleted) async {
    return await _firebaseService.markTaskAsCompleted(taskId, isCompleted);
  }
}
