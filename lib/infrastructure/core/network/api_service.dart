import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:mq_apps/infrastructure/core/network/interceptors.dart';
import 'package:mq_apps/presentation/core/utils/constant/api_constant.dart';

import 'authenticated_interceptor.dart';

class ApiService {
  static final BaseOptions options = BaseOptions(
    baseUrl: ApiConstant.baseUrl,
    connectTimeout: const Duration(seconds: 60),
    receiveTimeout: const Duration(seconds: 60),
    contentType: Headers.jsonContentType,
    headers: {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    },
  );

  /// client tanpa token (buat login, register, atau public endpoint)
  final Dio dioUnauthorizedClient = Dio(options)
    ..interceptors.addAll([
      LogInterceptor(),
      ...AppDioInterceptors.all(),
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        error: true,
        compact: false,
        maxWidth: 100,
      ),
    ]);

  /// client dengan token (buat endpoint yang butuh auth)
  final Dio dioAuthorizedClient = Dio(options)
    ..interceptors.addAll([
      LogInterceptor(),
      ...AppDioInterceptors.all(),
      PrettyDioLogger(
        request: true,
        requestBody: true,
        responseBody: true,
        error: true,
      ),
      AuthenticatedInterceptor(Logger()),
    ]);

  /// interceptor tambahan — bisa disisipkan manual kalau perlu override header
  final interceptor = InterceptorsWrapper(
    onRequest: (options, handler) {
      const String userToken = 'SharedPreferencesService.userToken';
      options.headers.addAll({
        'Authorization': 'Bearer $userToken',
      });
      return handler.next(options);
    },
    onResponse: (response, handler) {
      return handler.next(response);
    },
    onError: (DioException e, handler) {
      return handler.next(e);
    },
  );
}
