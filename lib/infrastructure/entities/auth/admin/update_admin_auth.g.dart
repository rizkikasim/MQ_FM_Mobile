// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_admin_auth.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UpdateAdminAuthImpl _$$UpdateAdminAuthImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateAdminAuthImpl(
      message: json['message'] as String?,
      username: json['username'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      profileImage: json['profileImage'] as String?,
      password: json['password'] as String?,
      confirmPassword: json['confirmPassword'] as String?,
    );

Map<String, dynamic> _$$UpdateAdminAuthImplToJson(
        _$UpdateAdminAuthImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'username': instance.username,
      'email': instance.email,
      'phone': instance.phone,
      'profileImage': instance.profileImage,
      'password': instance.password,
      'confirmPassword': instance.confirmPassword,
    };
