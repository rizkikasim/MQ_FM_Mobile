// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'me_admin_auth_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MeAdminAuthDto _$MeAdminAuthDtoFromJson(Map<String, dynamic> json) {
  return _MeAdminAuthDto.fromJson(json);
}

/// @nodoc
mixin _$MeAdminAuthDto {
  String? get message => throw _privateConstructorUsedError;
  int? get id => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get role => throw _privateConstructorUsedError;
  @JsonKey(name: 'profile_image')
  String? get profileImage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MeAdminAuthDtoCopyWith<MeAdminAuthDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeAdminAuthDtoCopyWith<$Res> {
  factory $MeAdminAuthDtoCopyWith(
          MeAdminAuthDto value, $Res Function(MeAdminAuthDto) then) =
      _$MeAdminAuthDtoCopyWithImpl<$Res, MeAdminAuthDto>;
  @useResult
  $Res call(
      {String? message,
      int? id,
      String? username,
      String? email,
      String? role,
      @JsonKey(name: 'profile_image') String? profileImage});
}

/// @nodoc
class _$MeAdminAuthDtoCopyWithImpl<$Res, $Val extends MeAdminAuthDto>
    implements $MeAdminAuthDtoCopyWith<$Res> {
  _$MeAdminAuthDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? id = freezed,
    Object? username = freezed,
    Object? email = freezed,
    Object? role = freezed,
    Object? profileImage = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImage: freezed == profileImage
          ? _value.profileImage
          : profileImage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MeAdminAuthDtoImplCopyWith<$Res>
    implements $MeAdminAuthDtoCopyWith<$Res> {
  factory _$$MeAdminAuthDtoImplCopyWith(_$MeAdminAuthDtoImpl value,
          $Res Function(_$MeAdminAuthDtoImpl) then) =
      __$$MeAdminAuthDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? message,
      int? id,
      String? username,
      String? email,
      String? role,
      @JsonKey(name: 'profile_image') String? profileImage});
}

/// @nodoc
class __$$MeAdminAuthDtoImplCopyWithImpl<$Res>
    extends _$MeAdminAuthDtoCopyWithImpl<$Res, _$MeAdminAuthDtoImpl>
    implements _$$MeAdminAuthDtoImplCopyWith<$Res> {
  __$$MeAdminAuthDtoImplCopyWithImpl(
      _$MeAdminAuthDtoImpl _value, $Res Function(_$MeAdminAuthDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? id = freezed,
    Object? username = freezed,
    Object? email = freezed,
    Object? role = freezed,
    Object? profileImage = freezed,
  }) {
    return _then(_$MeAdminAuthDtoImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      role: freezed == role
          ? _value.role
          : role // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImage: freezed == profileImage
          ? _value.profileImage
          : profileImage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MeAdminAuthDtoImpl extends _MeAdminAuthDto {
  const _$MeAdminAuthDtoImpl(
      {this.message,
      this.id,
      this.username,
      this.email,
      this.role,
      @JsonKey(name: 'profile_image') this.profileImage})
      : super._();

  factory _$MeAdminAuthDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeAdminAuthDtoImplFromJson(json);

  @override
  final String? message;
  @override
  final int? id;
  @override
  final String? username;
  @override
  final String? email;
  @override
  final String? role;
  @override
  @JsonKey(name: 'profile_image')
  final String? profileImage;

  @override
  String toString() {
    return 'MeAdminAuthDto(message: $message, id: $id, username: $username, email: $email, role: $role, profileImage: $profileImage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeAdminAuthDtoImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.role, role) || other.role == role) &&
            (identical(other.profileImage, profileImage) ||
                other.profileImage == profileImage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, message, id, username, email, role, profileImage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MeAdminAuthDtoImplCopyWith<_$MeAdminAuthDtoImpl> get copyWith =>
      __$$MeAdminAuthDtoImplCopyWithImpl<_$MeAdminAuthDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MeAdminAuthDtoImplToJson(
      this,
    );
  }
}

abstract class _MeAdminAuthDto extends MeAdminAuthDto {
  const factory _MeAdminAuthDto(
          {final String? message,
          final int? id,
          final String? username,
          final String? email,
          final String? role,
          @JsonKey(name: 'profile_image') final String? profileImage}) =
      _$MeAdminAuthDtoImpl;
  const _MeAdminAuthDto._() : super._();

  factory _MeAdminAuthDto.fromJson(Map<String, dynamic> json) =
      _$MeAdminAuthDtoImpl.fromJson;

  @override
  String? get message;
  @override
  int? get id;
  @override
  String? get username;
  @override
  String? get email;
  @override
  String? get role;
  @override
  @JsonKey(name: 'profile_image')
  String? get profileImage;
  @override
  @JsonKey(ignore: true)
  _$$MeAdminAuthDtoImplCopyWith<_$MeAdminAuthDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
