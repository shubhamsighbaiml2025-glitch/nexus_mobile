class ServerException implements Exception {
  final String message;
  ServerException([this.message = "The Nexus Server is currently offline."]);

  @override
  String toString() => message;
}

class NetworkException implements Exception {
  final String message;
  NetworkException([this.message = "Please check your Wi-Fi connection."]);

  @override
  String toString() => message;
}