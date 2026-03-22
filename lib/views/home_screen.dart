import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import 'add_task_screen.dart';
import 'widgets/task_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final taskProvider = context.watch<TaskProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Nexus AI Dashboard"),
      ),

      body: taskProvider.tasks.isEmpty
          ? const Center(child: Text("No AI tasks yet"))
          : ListView.builder(
        itemCount: taskProvider.tasks.length,
        itemBuilder: (context, index) {

          final task = taskProvider.tasks[index];

          return TaskCard(
            title: task.title,
            analysis: task.aiAnalysis,
            status: task.status,
          );
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddTaskScreen(),
            ),
          );
        },
        label: const Text("New Analysis"),
        icon: const Icon(Icons.add),
      ),
    );
  }
}