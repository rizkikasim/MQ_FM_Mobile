// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_admin_auth_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UpdateAdminAuthDto _$UpdateAdminAuthDtoFromJson(Map<String, dynamic> json) {
  return _UpdateAdminAuthDto.fromJson(json);
}

/// @nodoc
mixin _$UpdateAdminAuthDto {
  String? get message => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get profileImage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateAdminAuthDtoCopyWith<UpdateAdminAuthDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateAdminAuthDtoCopyWith<$Res> {
  factory $UpdateAdminAuthDtoCopyWith(
          UpdateAdminAuthDto value, $Res Function(UpdateAdminAuthDto) then) =
      _$UpdateAdminAuthDtoCopyWithImpl<$Res, UpdateAdminAuthDto>;
  @useResult
  $Res call(
      {String? message,
      String? username,
      String? email,
      String? phone,
      String? profileImage});
}

/// @nodoc
class _$UpdateAdminAuthDtoCopyWithImpl<$Res, $Val extends UpdateAdminAuthDto>
    implements $UpdateAdminAuthDtoCopyWith<$Res> {
  _$UpdateAdminAuthDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? username = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? profileImage = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImage: freezed == profileImage
          ? _value.profileImage
          : profileImage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateAdminAuthDtoImplCopyWith<$Res>
    implements $UpdateAdminAuthDtoCopyWith<$Res> {
  factory _$$UpdateAdminAuthDtoImplCopyWith(_$UpdateAdminAuthDtoImpl value,
          $Res Function(_$UpdateAdminAuthDtoImpl) then) =
      __$$UpdateAdminAuthDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? message,
      String? username,
      String? email,
      String? phone,
      String? profileImage});
}

/// @nodoc
class __$$UpdateAdminAuthDtoImplCopyWithImpl<$Res>
    extends _$UpdateAdminAuthDtoCopyWithImpl<$Res, _$UpdateAdminAuthDtoImpl>
    implements _$$UpdateAdminAuthDtoImplCopyWith<$Res> {
  __$$UpdateAdminAuthDtoImplCopyWithImpl(_$UpdateAdminAuthDtoImpl _value,
      $Res Function(_$UpdateAdminAuthDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? username = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? profileImage = freezed,
  }) {
    return _then(_$UpdateAdminAuthDtoImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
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
class _$UpdateAdminAuthDtoImpl extends _UpdateAdminAuthDto {
  const _$UpdateAdminAuthDtoImpl(
      {this.message, this.username, this.email, this.phone, this.profileImage})
      : super._();

  factory _$UpdateAdminAuthDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateAdminAuthDtoImplFromJson(json);

  @override
  final String? message;
  @override
  final String? username;
  @override
  final String? email;
  @override
  final String? phone;
  @override
  final String? profileImage;

  @override
  String toString() {
    return 'UpdateAdminAuthDto(message: $message, username: $username, email: $email, phone: $phone, profileImage: $profileImage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateAdminAuthDtoImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.profileImage, profileImage) ||
                other.profileImage == profileImage));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, message, username, email, phone, profileImage);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateAdminAuthDtoImplCopyWith<_$UpdateAdminAuthDtoImpl> get copyWith =>
      __$$UpdateAdminAuthDtoImplCopyWithImpl<_$UpdateAdminAuthDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateAdminAuthDtoImplToJson(
      this,
    );
  }
}

abstract class _UpdateAdminAuthDto extends UpdateAdminAuthDto {
  const factory _UpdateAdminAuthDto(
      {final String? message,
      final String? username,
      final String? email,
      final String? phone,
      final String? profileImage}) = _$UpdateAdminAuthDtoImpl;
  const _UpdateAdminAuthDto._() : super._();

  factory _UpdateAdminAuthDto.fromJson(Map<String, dynamic> json) =
      _$UpdateAdminAuthDtoImpl.fromJson;

  @override
  String? get message;
  @override
  String? get username;
  @override
  String? get email;
  @override
  String? get phone;
  @override
  String? get profileImage;
  @override
  @JsonKey(ignore: true)
  _$$UpdateAdminAuthDtoImplCopyWith<_$UpdateAdminAuthDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
