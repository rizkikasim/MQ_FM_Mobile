// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserAuthImpl _$$UserAuthImplFromJson(Map<String, dynamic> json) =>
    _$UserAuthImpl(
      status: (json['status'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : UserData.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] as String?,
      traceId: json['trace_id'] as String?,
      adminId: (json['admin_id'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$UserAuthImplToJson(_$UserAuthImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
      'timestamp': instance.timestamp,
      'trace_id': instance.traceId,
      'admin_id': instance.adminId,
    };

_$UserDataImpl _$$UserDataImplFromJson(Map<String, dynamic> json) =>
    _$UserDataImpl(
      userId: (json['UserID'] as num?)?.toInt(),
      email: json['Email'] as String?,
      username: json['Username'] as String?,
      phone: json['Phone'] as String?,
      password: json['Password'] as String?,
      profileImage: json['ProfileImage'] as String?,
      profileTheme: json['ProfileTheme'] == null
          ? null
          : ProfileTheme.fromJson(json['ProfileTheme'] as Map<String, dynamic>),
      token: json['Token'] as String?,
      createdAt: json['CreatedAt'] as String?,
      updatedAt: json['UpdatedAt'] as String?,
    );

Map<String, dynamic> _$$UserDataImplToJson(_$UserDataImpl instance) =>
    <String, dynamic>{
      'UserID': instance.userId,
      'Email': instance.email,
      'Username': instance.username,
      'Phone': instance.phone,
      'Password': instance.password,
      'ProfileImage': instance.profileImage,
      'ProfileTheme': instance.profileTheme,
      'Token': instance.token,
      'CreatedAt': instance.createdAt,
      'UpdatedAt': instance.updatedAt,
    };
