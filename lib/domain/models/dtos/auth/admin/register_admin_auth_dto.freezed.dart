// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'register_admin_auth_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RegisterAdminAuthDto _$RegisterAdminAuthDtoFromJson(Map<String, dynamic> json) {
  return _RegisterAdminAuthDto.fromJson(json);
}

/// @nodoc
mixin _$RegisterAdminAuthDto {
  String? get message => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get token => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RegisterAdminAuthDtoCopyWith<RegisterAdminAuthDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RegisterAdminAuthDtoCopyWith<$Res> {
  factory $RegisterAdminAuthDtoCopyWith(RegisterAdminAuthDto value,
          $Res Function(RegisterAdminAuthDto) then) =
      _$RegisterAdminAuthDtoCopyWithImpl<$Res, RegisterAdminAuthDto>;
  @useResult
  $Res call({String? message, String? username, String? email, String? token});
}

/// @nodoc
class _$RegisterAdminAuthDtoCopyWithImpl<$Res,
        $Val extends RegisterAdminAuthDto>
    implements $RegisterAdminAuthDtoCopyWith<$Res> {
  _$RegisterAdminAuthDtoCopyWithImpl(this._value, this._then);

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
abstract class _$$RegisterAdminAuthDtoImplCopyWith<$Res>
    implements $RegisterAdminAuthDtoCopyWith<$Res> {
  factory _$$RegisterAdminAuthDtoImplCopyWith(_$RegisterAdminAuthDtoImpl value,
          $Res Function(_$RegisterAdminAuthDtoImpl) then) =
      __$$RegisterAdminAuthDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message, String? username, String? email, String? token});
}

/// @nodoc
class __$$RegisterAdminAuthDtoImplCopyWithImpl<$Res>
    extends _$RegisterAdminAuthDtoCopyWithImpl<$Res, _$RegisterAdminAuthDtoImpl>
    implements _$$RegisterAdminAuthDtoImplCopyWith<$Res> {
  __$$RegisterAdminAuthDtoImplCopyWithImpl(_$RegisterAdminAuthDtoImpl _value,
      $Res Function(_$RegisterAdminAuthDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? username = freezed,
    Object? email = freezed,
    Object? token = freezed,
  }) {
    return _then(_$RegisterAdminAuthDtoImpl(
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
class _$RegisterAdminAuthDtoImpl extends _RegisterAdminAuthDto {
  const _$RegisterAdminAuthDtoImpl(
      {this.message, this.username, this.email, this.token})
      : super._();

  factory _$RegisterAdminAuthDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$RegisterAdminAuthDtoImplFromJson(json);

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
    return 'RegisterAdminAuthDto(message: $message, username: $username, email: $email, token: $token)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RegisterAdminAuthDtoImpl &&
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
  _$$RegisterAdminAuthDtoImplCopyWith<_$RegisterAdminAuthDtoImpl>
      get copyWith =>
          __$$RegisterAdminAuthDtoImplCopyWithImpl<_$RegisterAdminAuthDtoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RegisterAdminAuthDtoImplToJson(
      this,
    );
  }
}

abstract class _RegisterAdminAuthDto extends RegisterAdminAuthDto {
  const factory _RegisterAdminAuthDto(
      {final String? message,
      final String? username,
      final String? email,
      final String? token}) = _$RegisterAdminAuthDtoImpl;
  const _RegisterAdminAuthDto._() : super._();

  factory _RegisterAdminAuthDto.fromJson(Map<String, dynamic> json) =
      _$RegisterAdminAuthDtoImpl.fromJson;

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
  _$$RegisterAdminAuthDtoImplCopyWith<_$RegisterAdminAuthDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
