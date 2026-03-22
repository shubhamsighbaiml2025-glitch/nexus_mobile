import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/task_model.dart';

class AIService {

  // Android emulator host
  static const String baseUrl = "https://nexus-ai-backend-1lih.onrender.com";

  /// Send task to backend AI
  Future<Map<String, dynamic>> sendTaskToAI(String taskDescription) async {
    try {

      final response = await http.post(
        Uri.parse('$baseUrl/agent/analyze-task'),
        headers: {
          'Content-Type': 'application/json'
        },
        body: jsonEncode({
          "description": taskDescription
        }),
      ).timeout(const Duration(seconds: 25));

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        return {
          "error": "Server Error: ${response.statusCode}"
        };
      }

    } catch (e) {
      return {
        "error": "Failed to connect: $e"
      };
    }
  }

  /// Get task history from backend
  Future<List<TaskModel>> getTaskHistory() async {

    try {

      final response = await http.get(
        Uri.parse('$baseUrl/agent/history'),
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {

        final Map<String, dynamic> body = jsonDecode(response.body);

        final List<dynamic> tasksJson = body["tasks"];

        return tasksJson
            .map((json) => TaskModel.fromJson(json))
            .toList();

      } else {

        print("Backend error: ${response.statusCode}");
        return [];

      }

    } catch (e) {

      print("Connection error: $e");
      return [];

    }
  }
}