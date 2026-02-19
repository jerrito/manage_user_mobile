// You can re-use the ApiException class from the previous example.
// For this example, it's included here for completeness.
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() {
    if (statusCode != null) {
      return "ApiException: $statusCode - $message";
    }
    return "ApiException: $message";
  }
}
