import 'package:dio/dio.dart';

abstract class AppFailure {
  final String message;
  const AppFailure(this.message);
}

class NetworkFailure extends AppFailure {
  const NetworkFailure(String message) : super(message);
}

class ServerFailure extends AppFailure {
  const ServerFailure(String message) : super(message);
}

class UnknownFailure extends AppFailure {
  const UnknownFailure([String message = "Неизвестная ошибка"]) : super(message);
}

AppFailure mapDioError(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
    case DioExceptionType.connectionError:
      return NetworkFailure("Нет соединения с сервером");

    case DioExceptionType.badResponse:
      return ServerFailure("Ошибка сервера: ${e.response?.statusCode}");

    case DioExceptionType.cancel:
      return UnknownFailure("Запрос отменён");

    case DioExceptionType.badCertificate:
      return NetworkFailure("Проблема с сертификатом SSL");

    case DioExceptionType.unknown:
    default:
      return UnknownFailure(e.message ?? "Неизвестная ошибка");
  }
}