import '../models/task.dart';
import '../services/task_service.dart';

class TaskController {
  static Future<List<Task>> fetchTasks() {
    return TaskService.getTasks();
  }
}
