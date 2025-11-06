// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me_admin_auth.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MeAdminAuthImpl _$$MeAdminAuthImplFromJson(Map<String, dynamic> json) =>
    _$MeAdminAuthImpl(
      message: json['message'] as String?,
      id: (json['id'] as num?)?.toInt(),
      username: json['username'] as String?,
      email: json['email'] as String?,
      role: json['role'] as String?,
      profileImage: json['profile_image'] as String?,
    );

Map<String, dynamic> _$$MeAdminAuthImplToJson(_$MeAdminAuthImpl instance) =>
    <String, dynamic>{
      'message': instance.message,
      'id': instance.id,
      'username': instance.username,
      'email': instance.email,
      'role': instance.role,
      'profile_image': instance.profileImage,
    };
