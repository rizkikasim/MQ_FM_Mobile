class ServerException implements Exception {
  final int? errorCode;
  final String? message;

  ServerException({this.errorCode, this.message});

  @override
  String toString() => 'ServerException($errorCode): $message';
}

class PermissionException implements Exception {
  final int? errorCode;
  final String? message;

  PermissionException({this.errorCode, this.message});

  @override
  String toString() => 'PermissionException($errorCode): $message';
}

class CacheException implements Exception {
  @override
  String toString() => 'CacheException()';
}

class UnauthorizedException implements Exception {
  final String? message;

  UnauthorizedException({this.message});

  @override
  String toString() => 'UnauthorizedException: $message';
}

class UnauthorizedPaymentException implements Exception {
  final String? message;

  UnauthorizedPaymentException({this.message});

  @override
  String toString() => 'UnauthorizedPaymentException: $message';
}
