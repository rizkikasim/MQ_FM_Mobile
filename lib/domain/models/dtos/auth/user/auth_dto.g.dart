// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UserAuthDtoImpl _$$UserAuthDtoImplFromJson(Map<String, dynamic> json) =>
    _$UserAuthDtoImpl(
      status: (json['status'] as num?)?.toInt(),
      message: json['message'] as String?,
      data: json['data'] == null
          ? null
          : UserDataDto.fromJson(json['data'] as Map<String, dynamic>),
      timestamp: json['timestamp'] as String?,
      traceId: json['trace_id'] as String?,
    );

Map<String, dynamic> _$$UserAuthDtoImplToJson(_$UserAuthDtoImpl instance) =>
    <String, dynamic>{
      'status': instance.status,
      'message': instance.message,
      'data': instance.data,
      'timestamp': instance.timestamp,
      'trace_id': instance.traceId,
    };

_$UserDataDtoImpl _$$UserDataDtoImplFromJson(Map<String, dynamic> json) =>
    _$UserDataDtoImpl(
      userId: (json['UserID'] as num?)?.toInt(),
      email: json['Email'] as String?,
      username: json['Username'] as String?,
      phone: json['Phone'] as String?,
      password: json['Password'] as String?,
      profileImage: json['ProfileImage'] as String?,
      profileTheme: json['ProfileTheme'] == null
          ? null
          : ProfileThemeDto.fromJson(
              json['ProfileTheme'] as Map<String, dynamic>),
      token: json['Token'] as String?,
      createdAt: json['CreatedAt'] as String?,
      updatedAt: json['UpdatedAt'] as String?,
    );

Map<String, dynamic> _$$UserDataDtoImplToJson(_$UserDataDtoImpl instance) =>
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

_$ProfileThemeDtoImpl _$$ProfileThemeDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$ProfileThemeDtoImpl(
      initial: json['initial'] as String?,
      primaryColor: json['primary_color'] as String?,
      backgroundTop: json['background_top'] as String?,
      backgroundDown: json['background_down'] as String?,
      textColor: json['text_color'] as String?,
    );

Map<String, dynamic> _$$ProfileThemeDtoImplToJson(
        _$ProfileThemeDtoImpl instance) =>
    <String, dynamic>{
      'initial': instance.initial,
      'primary_color': instance.primaryColor,
      'background_top': instance.backgroundTop,
      'background_down': instance.backgroundDown,
      'text_color': instance.textColor,
    };
