sealed class Result<T> {
  Result();

  factory Result.ok(T value) = Ok._;
  factory Result.error(Exception error) = Error._;
}

class Ok<T> extends Result<T> {
  final T value;

  Ok._(this.value);
}

class Error<T> extends Result<T> {
  final Exception error;

  Error._(this.error);
}

extension ResultCasting<T> on Result<T> {
  Ok<T> get asOk => this as Ok<T>;
}
