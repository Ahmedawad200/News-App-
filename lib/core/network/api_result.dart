import 'api_exceptions.dart';

/// نتيجة آمنة: نجاح أو فشل، من غير try/catch في كل مكان.
///
/// final res = await repo.getUsers();
/// res.when(success: (d) => ..., failure: (e) => ...);
sealed class ApiResult<T> {
  const ApiResult();

  R when<R>({
    required R Function(T data) success,
    required R Function(ApiException error) failure,
  }) {
    final self = this;
    if (self is Success<T>) return success(self.data);
    return failure((self as Failure<T>).error);
  }

  bool get isSuccess => this is Success<T>;
  T? get dataOrNull => this is Success<T> ? (this as Success<T>).data : null;
}

class Success<T> extends ApiResult<T> {
  final T data;
  const Success(this.data);
}

class Failure<T> extends ApiResult<T> {
  final ApiException error;
  const Failure(this.error);
}
