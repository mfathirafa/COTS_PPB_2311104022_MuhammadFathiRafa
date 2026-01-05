import 'dart:convert';
import 'package:http/http.dart' as http;
import '../config/api_config.dart';
import '../models/task.dart';

class TaskService {
  static Future<List<Task>> getTasks() async {
    final res = await http.get(
      Uri.parse("${ApiConfig.baseUrl}/tasks?select=*"),
      headers: {
        "apikey": ApiConfig.apiKey,
        "Authorization": "Bearer ${ApiConfig.apiKey}",
      },
    );

    final List data = jsonDecode(res.body);
    return data.map((e) => Task.fromJson(e)).toList();
  }

  static Future<void> addTask(Map<String, dynamic> body) async {
    await http.post(
      Uri.parse("${ApiConfig.baseUrl}/tasks"),
      headers: {
        "apikey": ApiConfig.apiKey,
        "Authorization": "Bearer ${ApiConfig.apiKey}",
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );
  }

  static Future<void> updateTask(int id, Map<String, dynamic> body) async {
    await http.patch(
      Uri.parse("${ApiConfig.baseUrl}/tasks?id=eq.$id"),
      headers: {
        "apikey": ApiConfig.apiKey,
        "Authorization": "Bearer ${ApiConfig.apiKey}",
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );
  }
}
