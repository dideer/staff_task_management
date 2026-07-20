import 'package:flutter/material.dart';
import 'package:staff_task_manager/models/task.dart';
import 'package:staff_task_manager/models/user.dart';
import 'package:staff_task_manager/services/api_service.dart';
import 'package:staff_task_manager/services/session.dart';
import 'package:staff_task_manager/screens/login_screen.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final api = ApiService();
  final titleController = TextEditingController();
  List<Task> tasks = [];
  List<User> staff = [];
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final t = await api.getAllTasks();
    final s = await api.getStaff();
    setState(() {
      tasks = t;
      staff = s;
      loading = false;
    });
  }

  void showAssignDialog() {
    User? selectedStaff = staff.isNotEmpty ? staff.first : null;
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Assign Task'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(hintText: 'Task title'),
              ),
              const SizedBox(height: 16),
              DropdownButton<User>(
                value: selectedStaff,
                isExpanded: true,
                items: staff
                    .map((u) => DropdownMenuItem(value: u, child: Text(u.name)))
                    .toList(),
                onChanged: (u) => setDialogState(() => selectedStaff = u),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                if (titleController.text.isNotEmpty && selectedStaff != null) {
                  await api.createTask(titleController.text, selectedStaff!.id);
                  titleController.clear();
                  if (context.mounted) Navigator.pop(context);
                  loadData();
                }
              },
              child: const Text('Assign'),
            ),
          ],
        ),
      ),
    );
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
        title: const Text('Admin Dashboard'),
        actions: [IconButton(icon: const Icon(Icons.logout), onPressed: logout)],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                final task = tasks[index];
                return ListTile(
                  leading: Icon(
                    task.isDone ? Icons.check_circle : Icons.pending,
                    color: task.isDone ? Colors.green : Colors.orange,
                  ),
                  title: Text(task.title),
                  subtitle: Text('Assigned to: ${task.ownerName ?? ""}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await api.deleteTask(task.id);
                      loadData();
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAssignDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}