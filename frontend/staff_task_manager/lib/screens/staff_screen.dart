import 'package:flutter/material.dart';
import 'package:staff_task_manager/models/task.dart';
import 'package:staff_task_manager/services/api_service.dart';
import 'package:staff_task_manager/services/session.dart';
import 'package:staff_task_manager/screens/login_screen.dart';

class StaffScreen extends StatefulWidget {
  const StaffScreen({super.key});

  @override
  State<StaffScreen> createState() => _StaffScreenState();
}

class _StaffScreenState extends State<StaffScreen> {
  final api = ApiService();
  List<Task> tasks = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  void loadTasks() async {
    final result = await api.getUserTasks(Session.currentUser!.id);
    setState(() {
      tasks = result;
      loading = false;
    });
  }

  void toggleTask(Task task) async {
    await api.updateTask(task.id, !task.isDone);
    loadTasks();
  }

  void logout() {
    Session.logout();
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Tasks — ${Session.currentUser!.name}'),
        actions: [IconButton(icon: const Icon(Icons.logout), onPressed: logout)],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : tasks.isEmpty
              ? const Center(child: Text('No tasks assigned 🎉'))
              : ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, index) {
                    final task = tasks[index];
                    return ListTile(
                      leading: Checkbox(
                        value: task.isDone,
                        onChanged: (_) => toggleTask(task),
                      ),
                      title: Text(
                        task.title,
                        style: TextStyle(
                          decoration:
                              task.isDone ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}