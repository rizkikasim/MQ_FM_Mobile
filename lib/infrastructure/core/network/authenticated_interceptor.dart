import 'dart:developer';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:logger/logger.dart';
import '../../../domain/core/constant/preference_constants.dart';
import '../../../domain/core/helper/preference_helper.dart';

class AuthenticatedInterceptor extends Interceptor {
  final Logger _logger;

  AuthenticatedInterceptor(this._logger);

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final accessToken =
        await getStringValuesPreference(key: PreferenceConstants.accessToken);

    log('🪶 [AuthInterceptor] → AccessToken: ${accessToken ?? "null"}');

    if (accessToken != null && accessToken.isNotEmpty) {
      options.headers[HttpHeaders.authorizationHeader] =
          'Bearer $accessToken';
    }

    // Log request detail
    _logger.i(
      '🚀 REQUEST[${options.method}] => PATH: ${options.path}\n'
      'Headers: ${options.headers}\n'
      'Data: ${options.data}',
    );

    return super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    _logger.d(
      '✅ RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}\n'
      'DATA: ${response.data}',
    );
    return super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _logger.e(
      '❌ ERROR[${err.response?.statusCode}] => PATH: ${err.requestOptions.path}\n'
      'MESSAGE: ${err.message}\n'
      'DATA: ${err.response?.data}',
    );
    return super.onError(err, handler);
  }
}
