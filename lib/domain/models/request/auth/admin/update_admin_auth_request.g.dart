// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_admin_auth_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UpdateAdminAuthRequestImpl _$$UpdateAdminAuthRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateAdminAuthRequestImpl(
      username: json['username'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      password: json['password'] as String?,
      confirmPassword: json['confirmPassword'] as String?,
    );

Map<String, dynamic> _$$UpdateAdminAuthRequestImplToJson(
        _$UpdateAdminAuthRequestImpl instance) =>
    <String, dynamic>{
      'username': instance.username,
      'email': instance.email,
      'phone': instance.phone,
      'password': instance.password,
      'confirmPassword': instance.confirmPassword,
    };
