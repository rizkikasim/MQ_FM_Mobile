// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_admin_auth_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UpdateAdminAuthRequest _$UpdateAdminAuthRequestFromJson(
    Map<String, dynamic> json) {
  return _UpdateAdminAuthRequest.fromJson(json);
}

/// @nodoc
mixin _$UpdateAdminAuthRequest {
  String? get username => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get password => throw _privateConstructorUsedError;
  String? get confirmPassword => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateAdminAuthRequestCopyWith<UpdateAdminAuthRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateAdminAuthRequestCopyWith<$Res> {
  factory $UpdateAdminAuthRequestCopyWith(UpdateAdminAuthRequest value,
          $Res Function(UpdateAdminAuthRequest) then) =
      _$UpdateAdminAuthRequestCopyWithImpl<$Res, UpdateAdminAuthRequest>;
  @useResult
  $Res call(
      {String? username,
      String? email,
      String? phone,
      String? password,
      String? confirmPassword});
}

/// @nodoc
class _$UpdateAdminAuthRequestCopyWithImpl<$Res,
        $Val extends UpdateAdminAuthRequest>
    implements $UpdateAdminAuthRequestCopyWith<$Res> {
  _$UpdateAdminAuthRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? password = freezed,
    Object? confirmPassword = freezed,
  }) {
    return _then(_value.copyWith(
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
      password: freezed == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String?,
      confirmPassword: freezed == confirmPassword
          ? _value.confirmPassword
          : confirmPassword // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UpdateAdminAuthRequestImplCopyWith<$Res>
    implements $UpdateAdminAuthRequestCopyWith<$Res> {
  factory _$$UpdateAdminAuthRequestImplCopyWith(
          _$UpdateAdminAuthRequestImpl value,
          $Res Function(_$UpdateAdminAuthRequestImpl) then) =
      __$$UpdateAdminAuthRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? username,
      String? email,
      String? phone,
      String? password,
      String? confirmPassword});
}

/// @nodoc
class __$$UpdateAdminAuthRequestImplCopyWithImpl<$Res>
    extends _$UpdateAdminAuthRequestCopyWithImpl<$Res,
        _$UpdateAdminAuthRequestImpl>
    implements _$$UpdateAdminAuthRequestImplCopyWith<$Res> {
  __$$UpdateAdminAuthRequestImplCopyWithImpl(
      _$UpdateAdminAuthRequestImpl _value,
      $Res Function(_$UpdateAdminAuthRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? username = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? password = freezed,
    Object? confirmPassword = freezed,
  }) {
    return _then(_$UpdateAdminAuthRequestImpl(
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
      password: freezed == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String?,
      confirmPassword: freezed == confirmPassword
          ? _value.confirmPassword
          : confirmPassword // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UpdateAdminAuthRequestImpl extends _UpdateAdminAuthRequest {
  const _$UpdateAdminAuthRequestImpl(
      {this.username,
      this.email,
      this.phone,
      this.password,
      this.confirmPassword})
      : super._();

  factory _$UpdateAdminAuthRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateAdminAuthRequestImplFromJson(json);

  @override
  final String? username;
  @override
  final String? email;
  @override
  final String? phone;
  @override
  final String? password;
  @override
  final String? confirmPassword;

  @override
  String toString() {
    return 'UpdateAdminAuthRequest(username: $username, email: $email, phone: $phone, password: $password, confirmPassword: $confirmPassword)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateAdminAuthRequestImpl &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.confirmPassword, confirmPassword) ||
                other.confirmPassword == confirmPassword));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, username, email, phone, password, confirmPassword);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateAdminAuthRequestImplCopyWith<_$UpdateAdminAuthRequestImpl>
      get copyWith => __$$UpdateAdminAuthRequestImplCopyWithImpl<
          _$UpdateAdminAuthRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateAdminAuthRequestImplToJson(
      this,
    );
  }
}

abstract class _UpdateAdminAuthRequest extends UpdateAdminAuthRequest {
  const factory _UpdateAdminAuthRequest(
      {final String? username,
      final String? email,
      final String? phone,
      final String? password,
      final String? confirmPassword}) = _$UpdateAdminAuthRequestImpl;
  const _UpdateAdminAuthRequest._() : super._();

  factory _UpdateAdminAuthRequest.fromJson(Map<String, dynamic> json) =
      _$UpdateAdminAuthRequestImpl.fromJson;

  @override
  String? get username;
  @override
  String? get email;
  @override
  String? get phone;
  @override
  String? get password;
  @override
  String? get confirmPassword;
  @override
  @JsonKey(ignore: true)
  _$$UpdateAdminAuthRequestImplCopyWith<_$UpdateAdminAuthRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
