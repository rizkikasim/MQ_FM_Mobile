// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_admin_auth_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoginAdminAuthDto _$LoginAdminAuthDtoFromJson(Map<String, dynamic> json) {
  return _LoginAdminAuthDto.fromJson(json);
}

/// @nodoc
mixin _$LoginAdminAuthDto {
  String? get message => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get token => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginAdminAuthDtoCopyWith<LoginAdminAuthDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginAdminAuthDtoCopyWith<$Res> {
  factory $LoginAdminAuthDtoCopyWith(
          LoginAdminAuthDto value, $Res Function(LoginAdminAuthDto) then) =
      _$LoginAdminAuthDtoCopyWithImpl<$Res, LoginAdminAuthDto>;
  @useResult
  $Res call({String? message, String? username, String? email, String? token});
}

/// @nodoc
class _$LoginAdminAuthDtoCopyWithImpl<$Res, $Val extends LoginAdminAuthDto>
    implements $LoginAdminAuthDtoCopyWith<$Res> {
  _$LoginAdminAuthDtoCopyWithImpl(this._value, this._then);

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
    Object? token = freezed,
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
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LoginAdminAuthDtoImplCopyWith<$Res>
    implements $LoginAdminAuthDtoCopyWith<$Res> {
  factory _$$LoginAdminAuthDtoImplCopyWith(_$LoginAdminAuthDtoImpl value,
          $Res Function(_$LoginAdminAuthDtoImpl) then) =
      __$$LoginAdminAuthDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message, String? username, String? email, String? token});
}

/// @nodoc
class __$$LoginAdminAuthDtoImplCopyWithImpl<$Res>
    extends _$LoginAdminAuthDtoCopyWithImpl<$Res, _$LoginAdminAuthDtoImpl>
    implements _$$LoginAdminAuthDtoImplCopyWith<$Res> {
  __$$LoginAdminAuthDtoImplCopyWithImpl(_$LoginAdminAuthDtoImpl _value,
      $Res Function(_$LoginAdminAuthDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? username = freezed,
    Object? email = freezed,
    Object? token = freezed,
  }) {
    return _then(_$LoginAdminAuthDtoImpl(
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
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LoginAdminAuthDtoImpl extends _LoginAdminAuthDto {
  const _$LoginAdminAuthDtoImpl(
      {this.message, this.username, this.email, this.token})
      : super._();

  factory _$LoginAdminAuthDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginAdminAuthDtoImplFromJson(json);

  @override
  final String? message;
  @override
  final String? username;
  @override
  final String? email;
  @override
  final String? token;

  @override
  String toString() {
    return 'LoginAdminAuthDto(message: $message, username: $username, email: $email, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginAdminAuthDtoImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.token, token) || other.token == token));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message, username, email, token);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginAdminAuthDtoImplCopyWith<_$LoginAdminAuthDtoImpl> get copyWith =>
      __$$LoginAdminAuthDtoImplCopyWithImpl<_$LoginAdminAuthDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginAdminAuthDtoImplToJson(
      this,
    );
  }
}

abstract class _LoginAdminAuthDto extends LoginAdminAuthDto {
  const factory _LoginAdminAuthDto(
      {final String? message,
      final String? username,
      final String? email,
      final String? token}) = _$LoginAdminAuthDtoImpl;
  const _LoginAdminAuthDto._() : super._();

  factory _LoginAdminAuthDto.fromJson(Map<String, dynamic> json) =
      _$LoginAdminAuthDtoImpl.fromJson;

  @override
  String? get message;
  @override
  String? get username;
  @override
  String? get email;
  @override
  String? get token;
  @override
  @JsonKey(ignore: true)
  _$$LoginAdminAuthDtoImplCopyWith<_$LoginAdminAuthDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
