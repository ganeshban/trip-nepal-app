class MyException implements Exception {
  final String message;
  MyException(this.message);
}

class NetworkException implements MyException {
  @override
  final String message;
  NetworkException(this.message);
}

class ServerException implements MyException {
  @override
  final String message;
  ServerException(this.message);
}
