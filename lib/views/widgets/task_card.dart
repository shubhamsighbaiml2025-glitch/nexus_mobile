import 'package:flutter/material.dart';

class TaskCard extends StatelessWidget {
  final String title;
  final String analysis;
  final String status;

  const TaskCard({
    super.key,
    required this.title,
    required this.analysis,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                _statusChip(status),
              ],
            ),
            const Divider(height: 24),
            const Text(
              "AI PROJECT PLAN:",
              style: TextStyle(fontSize: 12, color: Colors.blueAccent, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            Text(
              analysis,
              style: TextStyle(color: Colors.white.withOpacity(0.8), height: 1.4),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusChip(String status) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: status == 'completed' ? Colors.green.withOpacity(0.2) : Colors.orange.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: status == 'completed' ? Colors.green : Colors.orange),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          color: status == 'completed' ? Colors.green : Colors.orange,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}