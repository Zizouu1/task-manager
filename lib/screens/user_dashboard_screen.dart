import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../providers/auth_provider.dart';
import '../models/task_model.dart';
import '../widgets/task_tile.dart';
import 'login_screen.dart';

class UserDashboardScreen extends StatelessWidget {
  static const routeName = '/user-dashboard';

  const UserDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final user = authProvider.currentUser;

    if (user == null) {
      // Should not happen, but safe fallback
      return const Scaffold(body: Center(child: Text('Not logged in')));
    }

    final myTasks = taskProvider.getTasksForUser(user.id);

    return Scaffold(
      appBar: AppBar(
        title: Text('My Tasks (${user.name})'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              authProvider.logout();
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: myTasks.isEmpty
          ? const Center(child: Text('No tasks assigned to you.'))
          : ListView.builder(
              itemCount: myTasks.length,
              itemBuilder: (context, index) {
                final task = myTasks[index];
                return TaskTile(
                  task: task,
                  isAdmin: false,
                  onStatusChanged: (bool? value) {
                    if (value != null) {
                      taskProvider.updateTaskStatus(
                        task.id,
                        value ? TaskStatus.completed : TaskStatus.pending,
                      );
                    }
                  },
                );
              },
            ),
    );
  }
}
