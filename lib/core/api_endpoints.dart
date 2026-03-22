class ApiEndpoints {
  // Your current laptop IPv4
  static const String baseUrl = "http://192.168.8.167:8000/api/v1";

  // Task Endpoints
  static const String analyzeTask = "$baseUrl/tasks/analyze";
  static const String fetchTasks = "$baseUrl/tasks/history";
}