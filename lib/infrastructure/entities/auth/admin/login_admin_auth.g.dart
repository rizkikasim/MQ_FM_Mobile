// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_admin_auth.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LoginAdminAuthImpl _$$LoginAdminAuthImplFromJson(Map<String, dynamic> json) =>
    _$LoginAdminAuthImpl(
      message: json['message'] as String?,
      username: json['username'] as String?,
      email: json['email'] as String?,
      token: json['token'] as String?,
    );

Map<String, dynamic> _$$LoginAdminAuthImplToJson(
        _$LoginAdminAuthImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'username': instance.username,
      'email': instance.email,
      'token': instance.token,
    };
