// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_admin_auth_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UpdateAdminAuthDtoImpl _$$UpdateAdminAuthDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateAdminAuthDtoImpl(
      message: json['message'] as String?,
      username: json['username'] as String?,
      email: json['email'] as String?,
      phone: json['phone'] as String?,
      profileImage: json['profileImage'] as String?,
    );

Map<String, dynamic> _$$UpdateAdminAuthDtoImplToJson(
        _$UpdateAdminAuthDtoImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'username': instance.username,
      'email': instance.email,
      'phone': instance.phone,
      'profileImage': instance.profileImage,
    };
