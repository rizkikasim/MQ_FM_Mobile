// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AuthRequestImpl _$$AuthRequestImplFromJson(Map<String, dynamic> json) =>
    _$AuthRequestImpl(
      email: json['email'] as String?,
      username: json['username'] as String?,
      phone: json['phone'] as String?,
      identifier: json['identifier'] as String?,
      password: json['password'] as String,
    );

Map<String, dynamic> _$$AuthRequestImplToJson(_$AuthRequestImpl instance) =>
    <String, dynamic>{
      'email': instance.email,
      'username': instance.username,
      'phone': instance.phone,
      'identifier': instance.identifier,
      'password': instance.password,
    };

_$LogoutRequestImpl _$$LogoutRequestImplFromJson(Map<String, dynamic> json) =>
    _$LogoutRequestImpl();

Map<String, dynamic> _$$LogoutRequestImplToJson(_$LogoutRequestImpl instance) =>
    <String, dynamic>{};

_$UpdateAuthRequestImpl _$$UpdateAuthRequestImplFromJson(
        Map<String, dynamic> json) =>
    _$UpdateAuthRequestImpl(
      email: json['new_email'] as String?,
      username: json['new_username'] as String?,
      phone: json['new_phone'] as String?,
      password: json['new_password'] as String?,
      initial: json['initial'] as String?,
      primaryColor: json['primary_color'] as String?,
      backgroundTop: json['background_top'] as String?,
      backgroundDown: json['background_down'] as String?,
      textColor: json['text_color'] as String?,
    );

Map<String, dynamic> _$$UpdateAuthRequestImplToJson(
        _$UpdateAuthRequestImpl instance) =>
    <String, dynamic>{
      'new_email': instance.email,
      'new_username': instance.username,
      'new_phone': instance.phone,
      'new_password': instance.password,
      'initial': instance.initial,
      'primary_color': instance.primaryColor,
      'background_top': instance.backgroundTop,
      'background_down': instance.backgroundDown,
      'text_color': instance.textColor,
    };
