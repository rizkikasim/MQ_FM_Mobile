// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserAuthDto _$UserAuthDtoFromJson(Map<String, dynamic> json) {
  return _UserAuthDto.fromJson(json);
}

/// @nodoc
mixin _$UserAuthDto {
  int? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  UserDataDto? get data => throw _privateConstructorUsedError;
  String? get timestamp => throw _privateConstructorUsedError;
  @JsonKey(name: 'trace_id')
  String? get traceId =>
      throw _privateConstructorUsedError; // 🔥 KHUSUS TAMBAHAN UNTUK UPDATE RESPONSE
  @JsonKey(name: 'admin_id')
  int? get adminId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserAuthDtoCopyWith<UserAuthDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserAuthDtoCopyWith<$Res> {
  factory $UserAuthDtoCopyWith(
          UserAuthDto value, $Res Function(UserAuthDto) then) =
      _$UserAuthDtoCopyWithImpl<$Res, UserAuthDto>;
  @useResult
  $Res call(
      {int? status,
      String? message,
      UserDataDto? data,
      String? timestamp,
      @JsonKey(name: 'trace_id') String? traceId,
      @JsonKey(name: 'admin_id') int? adminId});

  $UserDataDtoCopyWith<$Res>? get data;
}

/// @nodoc
class _$UserAuthDtoCopyWithImpl<$Res, $Val extends UserAuthDto>
    implements $UserAuthDtoCopyWith<$Res> {
  _$UserAuthDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
    Object? timestamp = freezed,
    Object? traceId = freezed,
    Object? adminId = freezed,
  }) {
    return _then(_value.copyWith(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as UserDataDto?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String?,
      traceId: freezed == traceId
          ? _value.traceId
          : traceId // ignore: cast_nullable_to_non_nullable
              as String?,
      adminId: freezed == adminId
          ? _value.adminId
          : adminId // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $UserDataDtoCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $UserDataDtoCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserAuthDtoImplCopyWith<$Res>
    implements $UserAuthDtoCopyWith<$Res> {
  factory _$$UserAuthDtoImplCopyWith(
          _$UserAuthDtoImpl value, $Res Function(_$UserAuthDtoImpl) then) =
      __$$UserAuthDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? status,
      String? message,
      UserDataDto? data,
      String? timestamp,
      @JsonKey(name: 'trace_id') String? traceId,
      @JsonKey(name: 'admin_id') int? adminId});

  @override
  $UserDataDtoCopyWith<$Res>? get data;
}

/// @nodoc
class __$$UserAuthDtoImplCopyWithImpl<$Res>
    extends _$UserAuthDtoCopyWithImpl<$Res, _$UserAuthDtoImpl>
    implements _$$UserAuthDtoImplCopyWith<$Res> {
  __$$UserAuthDtoImplCopyWithImpl(
      _$UserAuthDtoImpl _value, $Res Function(_$UserAuthDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
    Object? timestamp = freezed,
    Object? traceId = freezed,
    Object? adminId = freezed,
  }) {
    return _then(_$UserAuthDtoImpl(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as UserDataDto?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String?,
      traceId: freezed == traceId
          ? _value.traceId
          : traceId // ignore: cast_nullable_to_non_nullable
              as String?,
      adminId: freezed == adminId
          ? _value.adminId
          : adminId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserAuthDtoImpl extends _UserAuthDto {
  const _$UserAuthDtoImpl(
      {this.status,
      this.message,
      this.data,
      this.timestamp,
      @JsonKey(name: 'trace_id') this.traceId,
      @JsonKey(name: 'admin_id') this.adminId})
      : super._();

  factory _$UserAuthDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserAuthDtoImplFromJson(json);

  @override
  final int? status;
  @override
  final String? message;
  @override
  final UserDataDto? data;
  @override
  final String? timestamp;
  @override
  @JsonKey(name: 'trace_id')
  final String? traceId;
// 🔥 KHUSUS TAMBAHAN UNTUK UPDATE RESPONSE
  @override
  @JsonKey(name: 'admin_id')
  final int? adminId;

  @override
  String toString() {
    return 'UserAuthDto(status: $status, message: $message, data: $data, timestamp: $timestamp, traceId: $traceId, adminId: $adminId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserAuthDtoImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.traceId, traceId) || other.traceId == traceId) &&
            (identical(other.adminId, adminId) || other.adminId == adminId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, status, message, data, timestamp, traceId, adminId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserAuthDtoImplCopyWith<_$UserAuthDtoImpl> get copyWith =>
      __$$UserAuthDtoImplCopyWithImpl<_$UserAuthDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserAuthDtoImplToJson(
      this,
    );
  }
}

abstract class _UserAuthDto extends UserAuthDto {
  const factory _UserAuthDto(
      {final int? status,
      final String? message,
      final UserDataDto? data,
      final String? timestamp,
      @JsonKey(name: 'trace_id') final String? traceId,
      @JsonKey(name: 'admin_id') final int? adminId}) = _$UserAuthDtoImpl;
  const _UserAuthDto._() : super._();

  factory _UserAuthDto.fromJson(Map<String, dynamic> json) =
      _$UserAuthDtoImpl.fromJson;

  @override
  int? get status;
  @override
  String? get message;
  @override
  UserDataDto? get data;
  @override
  String? get timestamp;
  @override
  @JsonKey(name: 'trace_id')
  String? get traceId;
  @override // 🔥 KHUSUS TAMBAHAN UNTUK UPDATE RESPONSE
  @JsonKey(name: 'admin_id')
  int? get adminId;
  @override
  @JsonKey(ignore: true)
  _$$UserAuthDtoImplCopyWith<_$UserAuthDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

UserDataDto _$UserDataDtoFromJson(Map<String, dynamic> json) {
  return _UserDataDto.fromJson(json);
}

/// @nodoc
mixin _$UserDataDto {
  @JsonKey(name: 'UserID')
  int? get userId => throw _privateConstructorUsedError;
  @JsonKey(name: 'Email')
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'Username')
  String? get username => throw _privateConstructorUsedError;
  @JsonKey(name: 'Phone')
  String? get phone => throw _privateConstructorUsedError;
  @JsonKey(name: 'Password')
  String? get password => throw _privateConstructorUsedError;
  @JsonKey(name: 'ProfileImage')
  String? get profileImage => throw _privateConstructorUsedError;
  @JsonKey(name: 'ProfileTheme')
  ProfileThemeDto? get profileTheme => throw _privateConstructorUsedError;
  @JsonKey(name: 'Token')
  String? get token => throw _privateConstructorUsedError;
  @JsonKey(name: 'CreatedAt')
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'UpdatedAt')
  String? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserDataDtoCopyWith<UserDataDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserDataDtoCopyWith<$Res> {
  factory $UserDataDtoCopyWith(
          UserDataDto value, $Res Function(UserDataDto) then) =
      _$UserDataDtoCopyWithImpl<$Res, UserDataDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'UserID') int? userId,
      @JsonKey(name: 'Email') String? email,
      @JsonKey(name: 'Username') String? username,
      @JsonKey(name: 'Phone') String? phone,
      @JsonKey(name: 'Password') String? password,
      @JsonKey(name: 'ProfileImage') String? profileImage,
      @JsonKey(name: 'ProfileTheme') ProfileThemeDto? profileTheme,
      @JsonKey(name: 'Token') String? token,
      @JsonKey(name: 'CreatedAt') String? createdAt,
      @JsonKey(name: 'UpdatedAt') String? updatedAt});

  $ProfileThemeDtoCopyWith<$Res>? get profileTheme;
}

/// @nodoc
class _$UserDataDtoCopyWithImpl<$Res, $Val extends UserDataDto>
    implements $UserDataDtoCopyWith<$Res> {
  _$UserDataDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? email = freezed,
    Object? username = freezed,
    Object? phone = freezed,
    Object? password = freezed,
    Object? profileImage = freezed,
    Object? profileTheme = freezed,
    Object? token = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      password: freezed == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImage: freezed == profileImage
          ? _value.profileImage
          : profileImage // ignore: cast_nullable_to_non_nullable
              as String?,
      profileTheme: freezed == profileTheme
          ? _value.profileTheme
          : profileTheme // ignore: cast_nullable_to_non_nullable
              as ProfileThemeDto?,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $ProfileThemeDtoCopyWith<$Res>? get profileTheme {
    if (_value.profileTheme == null) {
      return null;
    }

    return $ProfileThemeDtoCopyWith<$Res>(_value.profileTheme!, (value) {
      return _then(_value.copyWith(profileTheme: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$UserDataDtoImplCopyWith<$Res>
    implements $UserDataDtoCopyWith<$Res> {
  factory _$$UserDataDtoImplCopyWith(
          _$UserDataDtoImpl value, $Res Function(_$UserDataDtoImpl) then) =
      __$$UserDataDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'UserID') int? userId,
      @JsonKey(name: 'Email') String? email,
      @JsonKey(name: 'Username') String? username,
      @JsonKey(name: 'Phone') String? phone,
      @JsonKey(name: 'Password') String? password,
      @JsonKey(name: 'ProfileImage') String? profileImage,
      @JsonKey(name: 'ProfileTheme') ProfileThemeDto? profileTheme,
      @JsonKey(name: 'Token') String? token,
      @JsonKey(name: 'CreatedAt') String? createdAt,
      @JsonKey(name: 'UpdatedAt') String? updatedAt});

  @override
  $ProfileThemeDtoCopyWith<$Res>? get profileTheme;
}

/// @nodoc
class __$$UserDataDtoImplCopyWithImpl<$Res>
    extends _$UserDataDtoCopyWithImpl<$Res, _$UserDataDtoImpl>
    implements _$$UserDataDtoImplCopyWith<$Res> {
  __$$UserDataDtoImplCopyWithImpl(
      _$UserDataDtoImpl _value, $Res Function(_$UserDataDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? userId = freezed,
    Object? email = freezed,
    Object? username = freezed,
    Object? phone = freezed,
    Object? password = freezed,
    Object? profileImage = freezed,
    Object? profileTheme = freezed,
    Object? token = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$UserDataDtoImpl(
      userId: freezed == userId
          ? _value.userId
          : userId // ignore: cast_nullable_to_non_nullable
              as int?,
      email: freezed == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String?,
      username: freezed == username
          ? _value.username
          : username // ignore: cast_nullable_to_non_nullable
              as String?,
      phone: freezed == phone
          ? _value.phone
          : phone // ignore: cast_nullable_to_non_nullable
              as String?,
      password: freezed == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String?,
      profileImage: freezed == profileImage
          ? _value.profileImage
          : profileImage // ignore: cast_nullable_to_non_nullable
              as String?,
      profileTheme: freezed == profileTheme
          ? _value.profileTheme
          : profileTheme // ignore: cast_nullable_to_non_nullable
              as ProfileThemeDto?,
      token: freezed == token
          ? _value.token
          : token // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserDataDtoImpl extends _UserDataDto {
  const _$UserDataDtoImpl(
      {@JsonKey(name: 'UserID') this.userId,
      @JsonKey(name: 'Email') this.email,
      @JsonKey(name: 'Username') this.username,
      @JsonKey(name: 'Phone') this.phone,
      @JsonKey(name: 'Password') this.password,
      @JsonKey(name: 'ProfileImage') this.profileImage,
      @JsonKey(name: 'ProfileTheme') this.profileTheme,
      @JsonKey(name: 'Token') this.token,
      @JsonKey(name: 'CreatedAt') this.createdAt,
      @JsonKey(name: 'UpdatedAt') this.updatedAt})
      : super._();

  factory _$UserDataDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserDataDtoImplFromJson(json);

  @override
  @JsonKey(name: 'UserID')
  final int? userId;
  @override
  @JsonKey(name: 'Email')
  final String? email;
  @override
  @JsonKey(name: 'Username')
  final String? username;
  @override
  @JsonKey(name: 'Phone')
  final String? phone;
  @override
  @JsonKey(name: 'Password')
  final String? password;
  @override
  @JsonKey(name: 'ProfileImage')
  final String? profileImage;
  @override
  @JsonKey(name: 'ProfileTheme')
  final ProfileThemeDto? profileTheme;
  @override
  @JsonKey(name: 'Token')
  final String? token;
  @override
  @JsonKey(name: 'CreatedAt')
  final String? createdAt;
  @override
  @JsonKey(name: 'UpdatedAt')
  final String? updatedAt;

  @override
  String toString() {
    return 'UserDataDto(userId: $userId, email: $email, username: $username, phone: $phone, password: $password, profileImage: $profileImage, profileTheme: $profileTheme, token: $token, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserDataDtoImpl &&
            (identical(other.userId, userId) || other.userId == userId) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.profileImage, profileImage) ||
                other.profileImage == profileImage) &&
            (identical(other.profileTheme, profileTheme) ||
                other.profileTheme == profileTheme) &&
            (identical(other.token, token) || other.token == token) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, userId, email, username, phone,
      password, profileImage, profileTheme, token, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserDataDtoImplCopyWith<_$UserDataDtoImpl> get copyWith =>
      __$$UserDataDtoImplCopyWithImpl<_$UserDataDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserDataDtoImplToJson(
      this,
    );
  }
}

abstract class _UserDataDto extends UserDataDto {
  const factory _UserDataDto(
      {@JsonKey(name: 'UserID') final int? userId,
      @JsonKey(name: 'Email') final String? email,
      @JsonKey(name: 'Username') final String? username,
      @JsonKey(name: 'Phone') final String? phone,
      @JsonKey(name: 'Password') final String? password,
      @JsonKey(name: 'ProfileImage') final String? profileImage,
      @JsonKey(name: 'ProfileTheme') final ProfileThemeDto? profileTheme,
      @JsonKey(name: 'Token') final String? token,
      @JsonKey(name: 'CreatedAt') final String? createdAt,
      @JsonKey(name: 'UpdatedAt') final String? updatedAt}) = _$UserDataDtoImpl;
  const _UserDataDto._() : super._();

  factory _UserDataDto.fromJson(Map<String, dynamic> json) =
      _$UserDataDtoImpl.fromJson;

  @override
  @JsonKey(name: 'UserID')
  int? get userId;
  @override
  @JsonKey(name: 'Email')
  String? get email;
  @override
  @JsonKey(name: 'Username')
  String? get username;
  @override
  @JsonKey(name: 'Phone')
  String? get phone;
  @override
  @JsonKey(name: 'Password')
  String? get password;
  @override
  @JsonKey(name: 'ProfileImage')
  String? get profileImage;
  @override
  @JsonKey(name: 'ProfileTheme')
  ProfileThemeDto? get profileTheme;
  @override
  @JsonKey(name: 'Token')
  String? get token;
  @override
  @JsonKey(name: 'CreatedAt')
  String? get createdAt;
  @override
  @JsonKey(name: 'UpdatedAt')
  String? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$UserDataDtoImplCopyWith<_$UserDataDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ProfileThemeDto _$ProfileThemeDtoFromJson(Map<String, dynamic> json) {
  return _ProfileThemeDto.fromJson(json);
}

/// @nodoc
mixin _$ProfileThemeDto {
  String? get initial => throw _privateConstructorUsedError;
  @JsonKey(name: 'primary_color')
  String? get primaryColor => throw _privateConstructorUsedError;
  @JsonKey(name: 'background_top')
  String? get backgroundTop => throw _privateConstructorUsedError;
  @JsonKey(name: 'background_down')
  String? get backgroundDown => throw _privateConstructorUsedError;
  @JsonKey(name: 'text_color')
  String? get textColor => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ProfileThemeDtoCopyWith<ProfileThemeDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileThemeDtoCopyWith<$Res> {
  factory $ProfileThemeDtoCopyWith(
          ProfileThemeDto value, $Res Function(ProfileThemeDto) then) =
      _$ProfileThemeDtoCopyWithImpl<$Res, ProfileThemeDto>;
  @useResult
  $Res call(
      {String? initial,
      @JsonKey(name: 'primary_color') String? primaryColor,
      @JsonKey(name: 'background_top') String? backgroundTop,
      @JsonKey(name: 'background_down') String? backgroundDown,
      @JsonKey(name: 'text_color') String? textColor});
}

/// @nodoc
class _$ProfileThemeDtoCopyWithImpl<$Res, $Val extends ProfileThemeDto>
    implements $ProfileThemeDtoCopyWith<$Res> {
  _$ProfileThemeDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? initial = freezed,
    Object? primaryColor = freezed,
    Object? backgroundTop = freezed,
    Object? backgroundDown = freezed,
    Object? textColor = freezed,
  }) {
    return _then(_value.copyWith(
      initial: freezed == initial
          ? _value.initial
          : initial // ignore: cast_nullable_to_non_nullable
              as String?,
      primaryColor: freezed == primaryColor
          ? _value.primaryColor
          : primaryColor // ignore: cast_nullable_to_non_nullable
              as String?,
      backgroundTop: freezed == backgroundTop
          ? _value.backgroundTop
          : backgroundTop // ignore: cast_nullable_to_non_nullable
              as String?,
      backgroundDown: freezed == backgroundDown
          ? _value.backgroundDown
          : backgroundDown // ignore: cast_nullable_to_non_nullable
              as String?,
      textColor: freezed == textColor
          ? _value.textColor
          : textColor // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ProfileThemeDtoImplCopyWith<$Res>
    implements $ProfileThemeDtoCopyWith<$Res> {
  factory _$$ProfileThemeDtoImplCopyWith(_$ProfileThemeDtoImpl value,
          $Res Function(_$ProfileThemeDtoImpl) then) =
      __$$ProfileThemeDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? initial,
      @JsonKey(name: 'primary_color') String? primaryColor,
      @JsonKey(name: 'background_top') String? backgroundTop,
      @JsonKey(name: 'background_down') String? backgroundDown,
      @JsonKey(name: 'text_color') String? textColor});
}

/// @nodoc
class __$$ProfileThemeDtoImplCopyWithImpl<$Res>
    extends _$ProfileThemeDtoCopyWithImpl<$Res, _$ProfileThemeDtoImpl>
    implements _$$ProfileThemeDtoImplCopyWith<$Res> {
  __$$ProfileThemeDtoImplCopyWithImpl(
      _$ProfileThemeDtoImpl _value, $Res Function(_$ProfileThemeDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? initial = freezed,
    Object? primaryColor = freezed,
    Object? backgroundTop = freezed,
    Object? backgroundDown = freezed,
    Object? textColor = freezed,
  }) {
    return _then(_$ProfileThemeDtoImpl(
      initial: freezed == initial
          ? _value.initial
          : initial // ignore: cast_nullable_to_non_nullable
              as String?,
      primaryColor: freezed == primaryColor
          ? _value.primaryColor
          : primaryColor // ignore: cast_nullable_to_non_nullable
              as String?,
      backgroundTop: freezed == backgroundTop
          ? _value.backgroundTop
          : backgroundTop // ignore: cast_nullable_to_non_nullable
              as String?,
      backgroundDown: freezed == backgroundDown
          ? _value.backgroundDown
          : backgroundDown // ignore: cast_nullable_to_non_nullable
              as String?,
      textColor: freezed == textColor
          ? _value.textColor
          : textColor // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ProfileThemeDtoImpl extends _ProfileThemeDto {
  const _$ProfileThemeDtoImpl(
      {this.initial,
      @JsonKey(name: 'primary_color') this.primaryColor,
      @JsonKey(name: 'background_top') this.backgroundTop,
      @JsonKey(name: 'background_down') this.backgroundDown,
      @JsonKey(name: 'text_color') this.textColor})
      : super._();

  factory _$ProfileThemeDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileThemeDtoImplFromJson(json);

  @override
  final String? initial;
  @override
  @JsonKey(name: 'primary_color')
  final String? primaryColor;
  @override
  @JsonKey(name: 'background_top')
  final String? backgroundTop;
  @override
  @JsonKey(name: 'background_down')
  final String? backgroundDown;
  @override
  @JsonKey(name: 'text_color')
  final String? textColor;

  @override
  String toString() {
    return 'ProfileThemeDto(initial: $initial, primaryColor: $primaryColor, backgroundTop: $backgroundTop, backgroundDown: $backgroundDown, textColor: $textColor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileThemeDtoImpl &&
            (identical(other.initial, initial) || other.initial == initial) &&
            (identical(other.primaryColor, primaryColor) ||
                other.primaryColor == primaryColor) &&
            (identical(other.backgroundTop, backgroundTop) ||
                other.backgroundTop == backgroundTop) &&
            (identical(other.backgroundDown, backgroundDown) ||
                other.backgroundDown == backgroundDown) &&
            (identical(other.textColor, textColor) ||
                other.textColor == textColor));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, initial, primaryColor,
      backgroundTop, backgroundDown, textColor);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProfileThemeDtoImplCopyWith<_$ProfileThemeDtoImpl> get copyWith =>
      __$$ProfileThemeDtoImplCopyWithImpl<_$ProfileThemeDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileThemeDtoImplToJson(
      this,
    );
  }
}

abstract class _ProfileThemeDto extends ProfileThemeDto {
  const factory _ProfileThemeDto(
          {final String? initial,
          @JsonKey(name: 'primary_color') final String? primaryColor,
          @JsonKey(name: 'background_top') final String? backgroundTop,
          @JsonKey(name: 'background_down') final String? backgroundDown,
          @JsonKey(name: 'text_color') final String? textColor}) =
      _$ProfileThemeDtoImpl;
  const _ProfileThemeDto._() : super._();

  factory _ProfileThemeDto.fromJson(Map<String, dynamic> json) =
      _$ProfileThemeDtoImpl.fromJson;

  @override
  String? get initial;
  @override
  @JsonKey(name: 'primary_color')
  String? get primaryColor;
  @override
  @JsonKey(name: 'background_top')
  String? get backgroundTop;
  @override
  @JsonKey(name: 'background_down')
  String? get backgroundDown;
  @override
  @JsonKey(name: 'text_color')
  String? get textColor;
  @override
  @JsonKey(ignore: true)
  _$$ProfileThemeDtoImplCopyWith<_$ProfileThemeDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LogoutResponseDto _$LogoutResponseDtoFromJson(Map<String, dynamic> json) {
  return _LogoutResponseDto.fromJson(json);
}

/// @nodoc
mixin _$LogoutResponseDto {
  int? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  String? get timestamp => throw _privateConstructorUsedError;
  @JsonKey(name: 'admin_id')
  int? get adminId => throw _privateConstructorUsedError;
  @JsonKey(name: 'trace_id')
  String? get traceId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LogoutResponseDtoCopyWith<LogoutResponseDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LogoutResponseDtoCopyWith<$Res> {
  factory $LogoutResponseDtoCopyWith(
          LogoutResponseDto value, $Res Function(LogoutResponseDto) then) =
      _$LogoutResponseDtoCopyWithImpl<$Res, LogoutResponseDto>;
  @useResult
  $Res call(
      {int? status,
      String? message,
      String? timestamp,
      @JsonKey(name: 'admin_id') int? adminId,
      @JsonKey(name: 'trace_id') String? traceId});
}

/// @nodoc
class _$LogoutResponseDtoCopyWithImpl<$Res, $Val extends LogoutResponseDto>
    implements $LogoutResponseDtoCopyWith<$Res> {
  _$LogoutResponseDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? timestamp = freezed,
    Object? adminId = freezed,
    Object? traceId = freezed,
  }) {
    return _then(_value.copyWith(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String?,
      adminId: freezed == adminId
          ? _value.adminId
          : adminId // ignore: cast_nullable_to_non_nullable
              as int?,
      traceId: freezed == traceId
          ? _value.traceId
          : traceId // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LogoutResponseDtoImplCopyWith<$Res>
    implements $LogoutResponseDtoCopyWith<$Res> {
  factory _$$LogoutResponseDtoImplCopyWith(_$LogoutResponseDtoImpl value,
          $Res Function(_$LogoutResponseDtoImpl) then) =
      __$$LogoutResponseDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? status,
      String? message,
      String? timestamp,
      @JsonKey(name: 'admin_id') int? adminId,
      @JsonKey(name: 'trace_id') String? traceId});
}

/// @nodoc
class __$$LogoutResponseDtoImplCopyWithImpl<$Res>
    extends _$LogoutResponseDtoCopyWithImpl<$Res, _$LogoutResponseDtoImpl>
    implements _$$LogoutResponseDtoImplCopyWith<$Res> {
  __$$LogoutResponseDtoImplCopyWithImpl(_$LogoutResponseDtoImpl _value,
      $Res Function(_$LogoutResponseDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? timestamp = freezed,
    Object? adminId = freezed,
    Object? traceId = freezed,
  }) {
    return _then(_$LogoutResponseDtoImpl(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String?,
      adminId: freezed == adminId
          ? _value.adminId
          : adminId // ignore: cast_nullable_to_non_nullable
              as int?,
      traceId: freezed == traceId
          ? _value.traceId
          : traceId // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LogoutResponseDtoImpl extends _LogoutResponseDto {
  const _$LogoutResponseDtoImpl(
      {this.status,
      this.message,
      this.timestamp,
      @JsonKey(name: 'admin_id') this.adminId,
      @JsonKey(name: 'trace_id') this.traceId})
      : super._();

  factory _$LogoutResponseDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$LogoutResponseDtoImplFromJson(json);

  @override
  final int? status;
  @override
  final String? message;
  @override
  final String? timestamp;
  @override
  @JsonKey(name: 'admin_id')
  final int? adminId;
  @override
  @JsonKey(name: 'trace_id')
  final String? traceId;

  @override
  String toString() {
    return 'LogoutResponseDto(status: $status, message: $message, timestamp: $timestamp, adminId: $adminId, traceId: $traceId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LogoutResponseDtoImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.adminId, adminId) || other.adminId == adminId) &&
            (identical(other.traceId, traceId) || other.traceId == traceId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, status, message, timestamp, adminId, traceId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LogoutResponseDtoImplCopyWith<_$LogoutResponseDtoImpl> get copyWith =>
      __$$LogoutResponseDtoImplCopyWithImpl<_$LogoutResponseDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LogoutResponseDtoImplToJson(
      this,
    );
  }
}

abstract class _LogoutResponseDto extends LogoutResponseDto {
  const factory _LogoutResponseDto(
          {final int? status,
          final String? message,
          final String? timestamp,
          @JsonKey(name: 'admin_id') final int? adminId,
          @JsonKey(name: 'trace_id') final String? traceId}) =
      _$LogoutResponseDtoImpl;
  const _LogoutResponseDto._() : super._();

  factory _LogoutResponseDto.fromJson(Map<String, dynamic> json) =
      _$LogoutResponseDtoImpl.fromJson;

  @override
  int? get status;
  @override
  String? get message;
  @override
  String? get timestamp;
  @override
  @JsonKey(name: 'admin_id')
  int? get adminId;
  @override
  @JsonKey(name: 'trace_id')
  String? get traceId;
  @override
  @JsonKey(ignore: true)
  _$$LogoutResponseDtoImplCopyWith<_$LogoutResponseDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
