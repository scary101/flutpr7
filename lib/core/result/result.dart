class Result<T> {
  const Result._({
    required this.data,
    required this.error,
  });

  final T? data;
  final String? error;

  bool get isSuccess => data != null;

  factory Result.success(T value) {
    return Result._(data: value, error: null);
  }

  factory Result.failure(String message) {
    return Result._(data: null, error: message);
  }
}
