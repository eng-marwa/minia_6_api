import 'package:dio/dio.dart';
import 'package:minia_6_api/networking/api_constants.dart';
import 'package:minia_6_api/networking/api_exception.dart';

class DioConfig {
  DioConfig._();

  static final Duration _timeOut = const Duration(seconds: 30);

  static Dio getDio() {
    Dio dio = Dio()
      ..options.baseUrl = ApiConstants.baseUrl
      ..options.connectTimeout = _timeOut
      ..options.receiveTimeout = _timeOut
      ..options.contentType = Headers.jsonContentType
      ..options.responseType = ResponseType.json
      ..interceptors.addAll([
        AuthInterceptor(),
        LogInterceptor(error: false, responseBody: true, requestBody: true),
      ]);
    return dio;
  }
}

class AuthInterceptor extends InterceptorsWrapper {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    super.onRequest(options, handler);
    // options.headers['Authorization'] = "token";
   // handler.next(options);
  }

}
