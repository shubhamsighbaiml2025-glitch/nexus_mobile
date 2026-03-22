import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {

  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Send task to AI
  void _submitTask() async {

    final String description = _controller.text.trim();

    if (description.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter a task description")),
      );
      return;
    }

    final taskProvider =
    Provider.of<TaskProvider>(context, listen: false);

    bool success =
    await taskProvider.analyzeNewRequirement(description);

    if (!mounted) return;

    if (success) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("AI Analysis Complete!"),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pop(context);

    } else {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            taskProvider.errorMessage ?? "Something went wrong",
          ),
          backgroundColor: Colors.red,
        ),
      );

    }
  }

  @override
  Widget build(BuildContext context) {

    final bool isLoading =
        context.watch<TaskProvider>().isLoading;

    return Scaffold(

      appBar: AppBar(
        title: const Text("Analyze with Nexus"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            /// Input Field
            TextField(
              controller: _controller,
              maxLines: 5,
              enabled: !isLoading,

              decoration: InputDecoration(
                hintText: "Enter your project task or requirement...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
              ),
            ),

            const SizedBox(height: 20),

            /// Loading Indicator
            if (isLoading)
              const Column(
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 10),
                  Text(
                    "Nexus AI is thinking...",
                    style: TextStyle(fontStyle: FontStyle.italic),
                  ),
                ],
              )

            /// Submit Button
            else
              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  onPressed: _submitTask,

                  child: const Text("Send to AI Agent"),
                ),
              ),
          ],
        ),
      ),
    );
  }
}