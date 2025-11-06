import 'dart:developer';
import 'package:dio/dio.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mq_apps/presentation/core/app.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import '../../../domain/core/constant/preference_constants.dart';
import '../../../domain/core/helper/preference_helper.dart';
import '../../../presentation/core/utils/common_utils.dart';
import '../../../presentation/core/utils/constant/app_string.dart';
import '../../../presentation/routes/app_router.dart';
import '../../../presentation/routes/app_router_path.dart';

class AppInterceptors extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    log('AppInterceptors Error: $err');

    switch (err.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        handler.next(DeadlineExceededException(err.requestOptions));
        return;

      case DioExceptionType.badResponse:
        log('Response Data: ${err.response?.data}');
        switch (err.response?.statusCode) {
          case 401:
            if (err.response?.data.toString().contains('Unauthenticated') ==
                true) {
              clearUserCredentials(
                err.response?.data['message'] ?? 'Unauthenticated',
              );
              handler.next(TokenExpiredException(err.requestOptions));
            } else {
              handler.next(UnknownErrorException(
                err.requestOptions,
                message: formatErrorMessage(
                    err.response?.data.toString() ?? 'An error occurred'),
              ));
            }
            return;

          case 500:
            handler.next(InternalServerErrorException(err.requestOptions));
            return;

          default:
            handler.next(UnknownErrorException(
              err.requestOptions,
              message: formatErrorMessage(
                  err.response?.data.toString() ?? 'An error occurred'),
            ));
            return;
        }

      case DioExceptionType.badCertificate:
        handler.next(BadCertificateException(err.requestOptions));
        return;

      case DioExceptionType.unknown:
        handler.next(NoInternetConnectionException(err.requestOptions));
        return;

      case DioExceptionType.cancel:
        break;

      default:
        handler.next(UnknownErrorException(err.requestOptions));
        return;
    }

    handler.next(err);
  }
}

class AppDioInterceptors {
  static List<Interceptor> all() {
    return [
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: false,
        maxWidth: 100,
      ),
      AppInterceptors(),
    ];
  }
}

void clearUserCredentials(String message) async {
  Fluttertoast.showToast(msg: AppStrings.tokenExpired);
  await removeAllValuesPreference();
  await addBoolToPreference(
    key: PreferenceConstants.isLoggedIn,
    value: false,
  );
  appRouter.router.pushReplacement(RoutePaths.onboarding);
}


class BadCertificateException extends DioError {
  BadCertificateException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() => 'Bad certificate detected';
}

class UnknownErrorException extends DioError {
  final String message;

  UnknownErrorException(
      RequestOptions r, {
        this.message = 'An unknown error occurred',
      }) : super(requestOptions: r);

  @override
  String toString() => message;
}

class InternalServerErrorException extends DioError {
  InternalServerErrorException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() =>
      'Unknown error occurred, please try again later.';
}

class TokenExpiredException extends DioError {
  TokenExpiredException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() => 'Token has expired';
}

class NoInternetConnectionException extends DioError {
  NoInternetConnectionException(RequestOptions r)
      : super(requestOptions: r);

  @override
  String toString() =>
      'No internet connection detected, please try again.';
}

class DeadlineExceededException extends DioError {
  DeadlineExceededException(RequestOptions r)
      : super(requestOptions: r);

  @override
  String toString() =>
      'The connection has timed out, please try again.';
}
