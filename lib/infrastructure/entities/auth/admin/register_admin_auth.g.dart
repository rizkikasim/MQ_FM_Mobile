// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_admin_auth.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RegisterAdminAuthImpl _$$RegisterAdminAuthImplFromJson(
        Map<String, dynamic> json) =>
    _$RegisterAdminAuthImpl(
      message: json['message'] as String?,
      username: json['username'] as String?,
      email: json['email'] as String?,
      token: json['token'] as String?,
    );

Map<String, dynamic> _$$RegisterAdminAuthImplToJson(
        _$RegisterAdminAuthImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'username': instance.username,
      'email': instance.email,
      'token': instance.token,
    };
