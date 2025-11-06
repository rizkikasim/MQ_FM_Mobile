// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'register_admin_auth_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$RegisterAdminAuthRequestImpl _$$RegisterAdminAuthRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$RegisterAdminAuthRequestImpl(
      username: json['username'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
    );

Map<String, dynamic> _$$RegisterAdminAuthRequestImplToJson(
        _$RegisterAdminAuthRequestImpl instance) =>
    <String, dynamic>{
      'username': instance.username,
      'email': instance.email,
      'password': instance.password,
    };
