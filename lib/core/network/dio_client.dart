import 'package:dio/dio.dart';
import '../auth/token_provider.dart';
import '../auth/auth_interceptor.dart';

Dio createDio(String baseUrl, TokenProvider tokenProvider) {
  final dio = Dio(BaseOptions(
    baseUrl: baseUrl,
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 20),
    headers: {'Content-Type': 'application/json'},
  ));
  dio.interceptors.add(AuthInterceptor(tokenProvider, dio));
  return dio;
}

