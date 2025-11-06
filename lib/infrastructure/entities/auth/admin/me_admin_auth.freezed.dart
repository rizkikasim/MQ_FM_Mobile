// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'me_admin_auth.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MeAdminAuth _$MeAdminAuthFromJson(Map<String, dynamic> json) {
  return _MeAdminAuth.fromJson(json);
}

/// @nodoc
mixin _$MeAdminAuth {
  String? get message => throw _privateConstructorUsedError;
  int? get id => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get role =>
      throw _privateConstructorUsedError; // ✅ deteksi admin/user
  @JsonKey(name: 'profile_image')
  String? get profileImage => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MeAdminAuthCopyWith<MeAdminAuth> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MeAdminAuthCopyWith<$Res> {
  factory $MeAdminAuthCopyWith(
          MeAdminAuth value, $Res Function(MeAdminAuth) then) =
      _$MeAdminAuthCopyWithImpl<$Res, MeAdminAuth>;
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
class _$MeAdminAuthCopyWithImpl<$Res, $Val extends MeAdminAuth>
    implements $MeAdminAuthCopyWith<$Res> {
  _$MeAdminAuthCopyWithImpl(this._value, this._then);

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
abstract class _$$MeAdminAuthImplCopyWith<$Res>
    implements $MeAdminAuthCopyWith<$Res> {
  factory _$$MeAdminAuthImplCopyWith(
          _$MeAdminAuthImpl value, $Res Function(_$MeAdminAuthImpl) then) =
      __$$MeAdminAuthImplCopyWithImpl<$Res>;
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
class __$$MeAdminAuthImplCopyWithImpl<$Res>
    extends _$MeAdminAuthCopyWithImpl<$Res, _$MeAdminAuthImpl>
    implements _$$MeAdminAuthImplCopyWith<$Res> {
  __$$MeAdminAuthImplCopyWithImpl(
      _$MeAdminAuthImpl _value, $Res Function(_$MeAdminAuthImpl) _then)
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
    return _then(_$MeAdminAuthImpl(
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
class _$MeAdminAuthImpl implements _MeAdminAuth {
  _$MeAdminAuthImpl(
      {this.message,
      this.id,
      this.username,
      this.email,
      this.role,
      @JsonKey(name: 'profile_image') this.profileImage});

  factory _$MeAdminAuthImpl.fromJson(Map<String, dynamic> json) =>
      _$$MeAdminAuthImplFromJson(json);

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
// ✅ deteksi admin/user
  @override
  @JsonKey(name: 'profile_image')
  final String? profileImage;

  @override
  String toString() {
    return 'MeAdminAuth(message: $message, id: $id, username: $username, email: $email, role: $role, profileImage: $profileImage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MeAdminAuthImpl &&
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
  _$$MeAdminAuthImplCopyWith<_$MeAdminAuthImpl> get copyWith =>
      __$$MeAdminAuthImplCopyWithImpl<_$MeAdminAuthImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MeAdminAuthImplToJson(
      this,
    );
  }
}

abstract class _MeAdminAuth implements MeAdminAuth {
  factory _MeAdminAuth(
          {final String? message,
          final int? id,
          final String? username,
          final String? email,
          final String? role,
          @JsonKey(name: 'profile_image') final String? profileImage}) =
      _$MeAdminAuthImpl;

  factory _MeAdminAuth.fromJson(Map<String, dynamic> json) =
      _$MeAdminAuthImpl.fromJson;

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
  @override // ✅ deteksi admin/user
  @JsonKey(name: 'profile_image')
  String? get profileImage;
  @override
  @JsonKey(ignore: true)
  _$$MeAdminAuthImplCopyWith<_$MeAdminAuthImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
