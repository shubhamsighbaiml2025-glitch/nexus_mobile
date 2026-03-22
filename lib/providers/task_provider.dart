import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/ai_service.dart';

class TaskProvider extends ChangeNotifier {

  final AIService _aiService = AIService();

  List<TaskModel> _tasks = [];

  bool _isLoading = false;

  String? _errorMessage;

  List<TaskModel> get tasks => _tasks;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  /// Send new requirement to AI backend
  Future<bool> analyzeNewRequirement(String description) async {

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {

      final result = await _aiService.sendTaskToAI(description);

      if (result.containsKey("error")) {
        _errorMessage = result["error"];
        _isLoading = false;
        notifyListeners();
        return false;
      }

      await fetchTaskHistory();

      _isLoading = false;
      notifyListeners();

      return true;

    } catch (e) {

      _errorMessage = "Unexpected error: $e";
      _isLoading = false;
      notifyListeners();

      return false;
    }
  }

  /// Load task history from backend
  Future<void> fetchTaskHistory() async {

    try {

      final history = await _aiService.getTaskHistory();

      _tasks = history;

      notifyListeners();

    } catch (e) {

      _errorMessage = "Failed to load tasks";
      notifyListeners();

    }
  }
}