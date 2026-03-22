class TaskModel {
  final String id;
  final String title;
  final String fullDescription;
  final String aiAnalysis;
  final String status;

  TaskModel({
    required this.id,
    required this.title,
    required this.fullDescription,
    required this.aiAnalysis,
    required this.status,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      fullDescription: json['full_description'] ?? '',
      aiAnalysis: json['ai_analysis'] ?? '',
      status: json['status'] ?? 'pending',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "full_description": fullDescription,
      "ai_analysis": aiAnalysis,
      "status": status,
    };
  }
}