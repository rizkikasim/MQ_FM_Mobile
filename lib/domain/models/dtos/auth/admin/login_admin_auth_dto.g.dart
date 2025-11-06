// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_admin_auth_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginAdminAuthDtoImpl _$$LoginAdminAuthDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$LoginAdminAuthDtoImpl(
      message: json['message'] as String?,
      username: json['username'] as String?,
      email: json['email'] as String?,
      token: json['token'] as String?,
    );

Map<String, dynamic> _$$LoginAdminAuthDtoImplToJson(
        _$LoginAdminAuthDtoImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'username': instance.username,
      'email': instance.email,
      'token': instance.token,
    };
