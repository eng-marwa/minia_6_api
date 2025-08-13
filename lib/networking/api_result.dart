import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:minia_6_api/networking/api_exception.dart';

part 'api_result.freezed.dart';

@freezed
class ApiResult<T> with _$ApiResult {
  factory ApiResult.success(T data) = Success<T>;

  factory ApiResult.failure(ApiException exception) = Failure<T>;
}
