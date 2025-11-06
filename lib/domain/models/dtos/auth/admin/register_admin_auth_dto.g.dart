// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_admin_auth_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RegisterAdminAuthDtoImpl _$$RegisterAdminAuthDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$RegisterAdminAuthDtoImpl(
      message: json['message'] as String?,
      username: json['username'] as String?,
      email: json['email'] as String?,
      token: json['token'] as String?,
    );

Map<String, dynamic> _$$RegisterAdminAuthDtoImplToJson(
        _$RegisterAdminAuthDtoImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'username': instance.username,
      'email': instance.email,
      'token': instance.token,
    };
