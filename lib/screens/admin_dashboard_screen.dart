import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/task_tile.dart';
import 'create_task_screen.dart';
import 'login_screen.dart';

class AdminDashboardScreen extends StatelessWidget {
  static const routeName = '/admin-dashboard';

  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final taskProvider = Provider.of<TaskProvider>(context);
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Dashboard'),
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
      body: Consumer<TaskProvider>(
        builder: (context, provider, child) {
          final tasks = provider.tasks;
          if (tasks.isEmpty) {
            return const Center(child: Text('No tasks created yet.'));
          }
          return ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              // Find assignee name
              final assignee = authProvider.mockUsers.firstWhere(
                (u) => u.id == task.assigneeId,
                orElse: () => authProvider
                    .mockUsers
                    .first, // Safe fallback logic if needed
              );

              return TaskTile(
                task: task,
                assignee: assignee,
                isAdmin: true,
                onDelete: () {
                  // Show confirmation dialog? For now just delete.
                  provider.deleteTask(task.id);
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed(CreateTaskScreen.routeName);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
