import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'token_provider.dart';

class AuthInterceptor extends Interceptor {
  final TokenProvider _tokenProvider;
  final Dio _dio;
  AuthInterceptor(this._tokenProvider, this._dio);

   @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) async {
    final t = await _tokenProvider.getIdToken();
    if (t != null) {
      options.headers['Authorization'] = 'Bearer $t';
    }
    debugPrint('REQUEST ${options.method} ${options.uri} HEADERS=${options.headers}');
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    if (err.response?.statusCode == 401) {
      final t = await _tokenProvider.getIdToken();
      if (t != null) {
        final retried = await _dio.fetch(
          err.requestOptions..headers['Authorization'] = 'Bearer $t',
        );
        return handler.resolve(retried);
      }
    }
    super.onError(err, handler);
  }
}
