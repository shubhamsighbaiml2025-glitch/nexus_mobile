class AIResponse {
  final String status;
  final String taskId;
  final String analysis;

  AIResponse({
    required this.status,
    required this.taskId,
    required this.analysis,
  });

  factory AIResponse.fromJson(Map<String, dynamic> json) {
    return AIResponse(
      status: json['status'] ?? 'error',
      taskId: json['task_id'] ?? '',
      analysis: json['analysis'] ?? '',
    );
  }
}