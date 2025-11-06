// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_admin_auth.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UpdateAdminAuth _$UpdateAdminAuthFromJson(Map<String, dynamic> json) {
  return _UpdateAdminAuth.fromJson(json);
}

/// @nodoc
mixin _$UpdateAdminAuth {
  String? get message => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get profileImage => throw _privateConstructorUsedError;
  String? get password => throw _privateConstructorUsedError;
  String? get confirmPassword => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UpdateAdminAuthCopyWith<UpdateAdminAuth> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateAdminAuthCopyWith<$Res> {
  factory $UpdateAdminAuthCopyWith(
          UpdateAdminAuth value, $Res Function(UpdateAdminAuth) then) =
      _$UpdateAdminAuthCopyWithImpl<$Res, UpdateAdminAuth>;
  @useResult
  $Res call(
      {String? message,
      String? username,
      String? email,
      String? phone,
      String? profileImage,
      String? password,
      String? confirmPassword});
}

/// @nodoc
class _$UpdateAdminAuthCopyWithImpl<$Res, $Val extends UpdateAdminAuth>
    implements $UpdateAdminAuthCopyWith<$Res> {
  _$UpdateAdminAuthCopyWithImpl(this._value, this._then);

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
    Object? password = freezed,
    Object? confirmPassword = freezed,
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
abstract class _$$UpdateAdminAuthImplCopyWith<$Res>
    implements $UpdateAdminAuthCopyWith<$Res> {
  factory _$$UpdateAdminAuthImplCopyWith(_$UpdateAdminAuthImpl value,
          $Res Function(_$UpdateAdminAuthImpl) then) =
      __$$UpdateAdminAuthImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? message,
      String? username,
      String? email,
      String? phone,
      String? profileImage,
      String? password,
      String? confirmPassword});
}

/// @nodoc
class __$$UpdateAdminAuthImplCopyWithImpl<$Res>
    extends _$UpdateAdminAuthCopyWithImpl<$Res, _$UpdateAdminAuthImpl>
    implements _$$UpdateAdminAuthImplCopyWith<$Res> {
  __$$UpdateAdminAuthImplCopyWithImpl(
      _$UpdateAdminAuthImpl _value, $Res Function(_$UpdateAdminAuthImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? username = freezed,
    Object? email = freezed,
    Object? phone = freezed,
    Object? profileImage = freezed,
    Object? password = freezed,
    Object? confirmPassword = freezed,
  }) {
    return _then(_$UpdateAdminAuthImpl(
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
class _$UpdateAdminAuthImpl implements _UpdateAdminAuth {
  _$UpdateAdminAuthImpl(
      {this.message,
      this.username,
      this.email,
      this.phone,
      this.profileImage,
      this.password,
      this.confirmPassword});

  factory _$UpdateAdminAuthImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateAdminAuthImplFromJson(json);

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
  final String? password;
  @override
  final String? confirmPassword;

  @override
  String toString() {
    return 'UpdateAdminAuth(message: $message, username: $username, email: $email, phone: $phone, profileImage: $profileImage, password: $password, confirmPassword: $confirmPassword)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateAdminAuthImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.profileImage, profileImage) ||
                other.profileImage == profileImage) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.confirmPassword, confirmPassword) ||
                other.confirmPassword == confirmPassword));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message, username, email, phone,
      profileImage, password, confirmPassword);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateAdminAuthImplCopyWith<_$UpdateAdminAuthImpl> get copyWith =>
      __$$UpdateAdminAuthImplCopyWithImpl<_$UpdateAdminAuthImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateAdminAuthImplToJson(
      this,
    );
  }
}

abstract class _UpdateAdminAuth implements UpdateAdminAuth {
  factory _UpdateAdminAuth(
      {final String? message,
      final String? username,
      final String? email,
      final String? phone,
      final String? profileImage,
      final String? password,
      final String? confirmPassword}) = _$UpdateAdminAuthImpl;

  factory _UpdateAdminAuth.fromJson(Map<String, dynamic> json) =
      _$UpdateAdminAuthImpl.fromJson;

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
  String? get password;
  @override
  String? get confirmPassword;
  @override
  @JsonKey(ignore: true)
  _$$UpdateAdminAuthImplCopyWith<_$UpdateAdminAuthImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
