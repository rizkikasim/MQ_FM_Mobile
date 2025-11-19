class LogoutResponse {
  final int? status;
  final String? message;
  final String? timestamp;
  final int? adminId;
  final String? traceId;

  LogoutResponse({
    this.status,
    this.message,
    this.timestamp,
    this.adminId,
    this.traceId,
  });
}
