import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:staff_task_manager/models/task.dart';
import 'package:staff_task_manager/models/user.dart';
import 'package:staff_task_manager/services/session.dart';

class ApiService {
  // Android emulator reaches your PC's localhost via 10.0.2.2
  static const String baseUrl = 'http://192.168.18.3:3000';

  // one place for headers — when JWT arrives, the token attaches here
  Map<String, String> get headers => {
    'Content-Type': 'application/json',
    if (Session.token != null) 'Authorization': 'Bearer ${Session.token}',
  };

  Future<User> login(String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/login'),
      headers: headers,
      body: jsonEncode({'email': email, 'password': password}),
    );
    if (res.statusCode == 200) {
      return User.fromJson(jsonDecode(res.body));
    }
    throw Exception(jsonDecode(res.body)['error'] ?? 'Login failed');
  }

  Future<List<Task>> getUserTasks(int userId) async {
    final res = await http.get(
      Uri.parse('$baseUrl/tasks/$userId'),
      headers: headers,
    );
    final List data = jsonDecode(res.body);
    return data.map((e) => Task.fromJson(e)).toList();
  }

  Future<List<Task>> getAllTasks() async {
    final res = await http.get(Uri.parse('$baseUrl/tasks'), headers: headers);
    final List data = jsonDecode(res.body);
    return data.map((e) => Task.fromJson(e)).toList();
  }

  Future<List<User>> getStaff() async {
    final res = await http.get(Uri.parse('$baseUrl/users'), headers: headers);
    final List data = jsonDecode(res.body);
    return data.map((e) => User.fromJson({...e, 'role': 'staff'})).toList();
  }

  Future<void> createTask(String title, int userId) async {
    await http.post(
      Uri.parse('$baseUrl/tasks'),
      headers: headers,
      body: jsonEncode({'title': title, 'user_id': userId}),
    );
  }

  Future<void> updateTask(int taskId, bool isDone) async {
    await http.put(
      Uri.parse('$baseUrl/tasks/$taskId'),
      headers: headers,
      body: jsonEncode({'is_done': isDone}),
    );
  }

  Future<void> deleteTask(int taskId) async {
    await http.delete(Uri.parse('$baseUrl/tasks/$taskId'), headers: headers);
  }

  Future<User> register(
    String name,
    String email,
    String password,
    String role,
  ) async {
    final res = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: headers,
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
        'role': role,
      }),
    );
    if (res.statusCode == 200) {
      return User.fromJson(jsonDecode(res.body));
    }
    throw Exception(jsonDecode(res.body)['error'] ?? 'Registration failed');
  }
}
