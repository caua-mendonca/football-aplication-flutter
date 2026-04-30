/// Base exception class for the app
abstract class AppException implements Exception {
  final String message;
  AppException(this.message);

  @override
  String toString() => message;
}

/// Exception thrown when network request fails
class NetworkException extends AppException {
  NetworkException(String message) : super('Network Error: $message');
}

/// Exception thrown when API returns an error
class ApiException extends AppException {
  final int? statusCode;
  ApiException(String message, {this.statusCode}) : super('API Error: $message');
}

/// Exception thrown when authentication fails
class AuthException extends AppException {
  AuthException(String message) : super('Auth Error: $message');
}

/// Exception thrown when data parsing fails
class ParseException extends AppException {
  ParseException(String message) : super('Parse Error: $message');
}

/// Exception thrown when Firebase operation fails
class FirebaseException extends AppException {
  FirebaseException(String message) : super('Firebase Error: $message');
}

/// Exception thrown when requested resource is not found
class NotFoundException extends AppException {
  NotFoundException(String message) : super('Not Found: $message');
}

/// Exception thrown for timeout errors
class TimeoutException extends AppException {
  TimeoutException(String message) : super('Timeout Error: $message');
}
