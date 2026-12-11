class ApiResponse<T> {
  final int statusCode;
  final T? data;
  final String? errorMessage;

  ApiResponse({
    required this.statusCode,
    this.data,
    this.errorMessage,
  });
}
