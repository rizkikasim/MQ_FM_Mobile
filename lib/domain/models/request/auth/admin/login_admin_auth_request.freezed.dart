// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'login_admin_auth_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LoginAdminAuthRequest _$LoginAdminAuthRequestFromJson(
    Map<String, dynamic> json) {
  return _LoginAdminAuthRequest.fromJson(json);
}

/// @nodoc
mixin _$LoginAdminAuthRequest {
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LoginAdminAuthRequestCopyWith<LoginAdminAuthRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LoginAdminAuthRequestCopyWith<$Res> {
  factory $LoginAdminAuthRequestCopyWith(LoginAdminAuthRequest value,
          $Res Function(LoginAdminAuthRequest) then) =
      _$LoginAdminAuthRequestCopyWithImpl<$Res, LoginAdminAuthRequest>;
  @useResult
  $Res call({String email, String password});
}

/// @nodoc
class _$LoginAdminAuthRequestCopyWithImpl<$Res,
        $Val extends LoginAdminAuthRequest>
    implements $LoginAdminAuthRequestCopyWith<$Res> {
  _$LoginAdminAuthRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
  }) {
    return _then(_value.copyWith(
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
abstract class _$$LoginAdminAuthRequestImplCopyWith<$Res>
    implements $LoginAdminAuthRequestCopyWith<$Res> {
  factory _$$LoginAdminAuthRequestImplCopyWith(
          _$LoginAdminAuthRequestImpl value,
          $Res Function(_$LoginAdminAuthRequestImpl) then) =
      __$$LoginAdminAuthRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String email, String password});
}

/// @nodoc
class __$$LoginAdminAuthRequestImplCopyWithImpl<$Res>
    extends _$LoginAdminAuthRequestCopyWithImpl<$Res,
        _$LoginAdminAuthRequestImpl>
    implements _$$LoginAdminAuthRequestImplCopyWith<$Res> {
  __$$LoginAdminAuthRequestImplCopyWithImpl(_$LoginAdminAuthRequestImpl _value,
      $Res Function(_$LoginAdminAuthRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = null,
    Object? password = null,
  }) {
    return _then(_$LoginAdminAuthRequestImpl(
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
class _$LoginAdminAuthRequestImpl extends _LoginAdminAuthRequest {
  const _$LoginAdminAuthRequestImpl(
      {required this.email, required this.password})
      : super._();

  factory _$LoginAdminAuthRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$LoginAdminAuthRequestImplFromJson(json);

  @override
  final String email;
  @override
  final String password;

  @override
  String toString() {
    return 'LoginAdminAuthRequest(email: $email, password: $password)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LoginAdminAuthRequestImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, email, password);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LoginAdminAuthRequestImplCopyWith<_$LoginAdminAuthRequestImpl>
      get copyWith => __$$LoginAdminAuthRequestImplCopyWithImpl<
          _$LoginAdminAuthRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LoginAdminAuthRequestImplToJson(
      this,
    );
  }
}

abstract class _LoginAdminAuthRequest extends LoginAdminAuthRequest {
  const factory _LoginAdminAuthRequest(
      {required final String email,
      required final String password}) = _$LoginAdminAuthRequestImpl;
  const _LoginAdminAuthRequest._() : super._();

  factory _LoginAdminAuthRequest.fromJson(Map<String, dynamic> json) =
      _$LoginAdminAuthRequestImpl.fromJson;

  @override
  String get email;
  @override
  String get password;
  @override
  @JsonKey(ignore: true)
  _$$LoginAdminAuthRequestImplCopyWith<_$LoginAdminAuthRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
