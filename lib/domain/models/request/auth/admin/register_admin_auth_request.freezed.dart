// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'register_admin_auth_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

RegisterAdminAuthRequest _$RegisterAdminAuthRequestFromJson(
    Map<String, dynamic> json) {
  return _RegisterAdminAuthRequest.fromJson(json);
}

/// @nodoc
mixin _$RegisterAdminAuthRequest {
  String get username => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $RegisterAdminAuthRequestCopyWith<RegisterAdminAuthRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RegisterAdminAuthRequestCopyWith<$Res> {
  factory $RegisterAdminAuthRequestCopyWith(RegisterAdminAuthRequest value,
          $Res Function(RegisterAdminAuthRequest) then) =
      _$RegisterAdminAuthRequestCopyWithImpl<$Res, RegisterAdminAuthRequest>;
  @useResult
  $Res call({String username, String email, String password});
}

/// @nodoc
class _$RegisterAdminAuthRequestCopyWithImpl<$Res,
        $Val extends RegisterAdminAuthRequest>
    implements $RegisterAdminAuthRequestCopyWith<$Res> {
  _$RegisterAdminAuthRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = null,
    Object? email = null,
    Object? password = null,
  }) {
    return _then(_value.copyWith(
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$RegisterAdminAuthRequestImplCopyWith<$Res>
    implements $RegisterAdminAuthRequestCopyWith<$Res> {
  factory _$$RegisterAdminAuthRequestImplCopyWith(
          _$RegisterAdminAuthRequestImpl value,
          $Res Function(_$RegisterAdminAuthRequestImpl) then) =
      __$$RegisterAdminAuthRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String username, String email, String password});
}

/// @nodoc
class __$$RegisterAdminAuthRequestImplCopyWithImpl<$Res>
    extends _$RegisterAdminAuthRequestCopyWithImpl<$Res,
        _$RegisterAdminAuthRequestImpl>
    implements _$$RegisterAdminAuthRequestImplCopyWith<$Res> {
  __$$RegisterAdminAuthRequestImplCopyWithImpl(
      _$RegisterAdminAuthRequestImpl _value,
      $Res Function(_$RegisterAdminAuthRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = null,
    Object? email = null,
    Object? password = null,
  }) {
    return _then(_$RegisterAdminAuthRequestImpl(
      username: null == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$RegisterAdminAuthRequestImpl extends _RegisterAdminAuthRequest {
  const _$RegisterAdminAuthRequestImpl(
      {required this.username, required this.email, required this.password})
      : super._();

  factory _$RegisterAdminAuthRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$RegisterAdminAuthRequestImplFromJson(json);

  @override
  final String username;
  @override
  final String email;
  @override
  final String password;

  @override
  String toString() {
    return 'RegisterAdminAuthRequest(username: $username, email: $email, password: $password)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RegisterAdminAuthRequestImpl &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, username, email, password);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$RegisterAdminAuthRequestImplCopyWith<_$RegisterAdminAuthRequestImpl>
      get copyWith => __$$RegisterAdminAuthRequestImplCopyWithImpl<
          _$RegisterAdminAuthRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RegisterAdminAuthRequestImplToJson(
      this,
    );
  }
}

abstract class _RegisterAdminAuthRequest extends RegisterAdminAuthRequest {
  const factory _RegisterAdminAuthRequest(
      {required final String username,
      required final String email,
      required final String password}) = _$RegisterAdminAuthRequestImpl;
  const _RegisterAdminAuthRequest._() : super._();

  factory _RegisterAdminAuthRequest.fromJson(Map<String, dynamic> json) =
      _$RegisterAdminAuthRequestImpl.fromJson;

  @override
  String get username;
  @override
  String get email;
  @override
  String get password;
  @override
  @JsonKey(ignore: true)
  _$$RegisterAdminAuthRequestImplCopyWith<_$RegisterAdminAuthRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
