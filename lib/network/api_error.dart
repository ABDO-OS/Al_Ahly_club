class ApiError {
  final String message;
  final int? statescode;

  ApiError({required this.message, this.statescode});

  @override
  String toString() {
    return "error ${message} statescode: ${statescode}";
  }
}
