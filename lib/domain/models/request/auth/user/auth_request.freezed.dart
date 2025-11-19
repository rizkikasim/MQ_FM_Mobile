// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AuthRequest _$AuthRequestFromJson(Map<String, dynamic> json) {
  return _AuthRequest.fromJson(json);
}

/// @nodoc
mixin _$AuthRequest {
  String? get email => throw _privateConstructorUsedError;
  String? get username => throw _privateConstructorUsedError;
  String? get phone => throw _privateConstructorUsedError;
  String? get identifier => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AuthRequestCopyWith<AuthRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AuthRequestCopyWith<$Res> {
  factory $AuthRequestCopyWith(
          AuthRequest value, $Res Function(AuthRequest) then) =
      _$AuthRequestCopyWithImpl<$Res, AuthRequest>;
  @useResult
  $Res call(
      {String? email,
      String? username,
      String? phone,
      String? identifier,
      String password});
}

/// @nodoc
class _$AuthRequestCopyWithImpl<$Res, $Val extends AuthRequest>
    implements $AuthRequestCopyWith<$Res> {
  _$AuthRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = freezed,
    Object? username = freezed,
    Object? phone = freezed,
    Object? identifier = freezed,
    Object? password = null,
  }) {
    return _then(_value.copyWith(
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
      identifier: freezed == identifier
          ? _value.identifier
          : identifier // ignore: cast_nullable_to_non_nullable
              as String?,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AuthRequestImplCopyWith<$Res>
    implements $AuthRequestCopyWith<$Res> {
  factory _$$AuthRequestImplCopyWith(
          _$AuthRequestImpl value, $Res Function(_$AuthRequestImpl) then) =
      __$$AuthRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? email,
      String? username,
      String? phone,
      String? identifier,
      String password});
}

/// @nodoc
class __$$AuthRequestImplCopyWithImpl<$Res>
    extends _$AuthRequestCopyWithImpl<$Res, _$AuthRequestImpl>
    implements _$$AuthRequestImplCopyWith<$Res> {
  __$$AuthRequestImplCopyWithImpl(
      _$AuthRequestImpl _value, $Res Function(_$AuthRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = freezed,
    Object? username = freezed,
    Object? phone = freezed,
    Object? identifier = freezed,
    Object? password = null,
  }) {
    return _then(_$AuthRequestImpl(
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
      identifier: freezed == identifier
          ? _value.identifier
          : identifier // ignore: cast_nullable_to_non_nullable
              as String?,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AuthRequestImpl extends _AuthRequest {
  const _$AuthRequestImpl(
      {this.email,
      this.username,
      this.phone,
      this.identifier,
      required this.password})
      : super._();

  factory _$AuthRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$AuthRequestImplFromJson(json);

  @override
  final String? email;
  @override
  final String? username;
  @override
  final String? phone;
  @override
  final String? identifier;
  @override
  final String password;

  @override
  String toString() {
    return 'AuthRequest(email: $email, username: $username, phone: $phone, identifier: $identifier, password: $password)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AuthRequestImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.identifier, identifier) ||
                other.identifier == identifier) &&
            (identical(other.password, password) ||
                other.password == password));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, email, username, phone, identifier, password);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AuthRequestImplCopyWith<_$AuthRequestImpl> get copyWith =>
      __$$AuthRequestImplCopyWithImpl<_$AuthRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AuthRequestImplToJson(
      this,
    );
  }
}

abstract class _AuthRequest extends AuthRequest {
  const factory _AuthRequest(
      {final String? email,
      final String? username,
      final String? phone,
      final String? identifier,
      required final String password}) = _$AuthRequestImpl;
  const _AuthRequest._() : super._();

  factory _AuthRequest.fromJson(Map<String, dynamic> json) =
      _$AuthRequestImpl.fromJson;

  @override
  String? get email;
  @override
  String? get username;
  @override
  String? get phone;
  @override
  String? get identifier;
  @override
  String get password;
  @override
  @JsonKey(ignore: true)
  _$$AuthRequestImplCopyWith<_$AuthRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

LogoutRequest _$LogoutRequestFromJson(Map<String, dynamic> json) {
  return _LogoutRequest.fromJson(json);
}

/// @nodoc
mixin _$LogoutRequest {
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LogoutRequestCopyWith<$Res> {
  factory $LogoutRequestCopyWith(
          LogoutRequest value, $Res Function(LogoutRequest) then) =
      _$LogoutRequestCopyWithImpl<$Res, LogoutRequest>;
}

/// @nodoc
class _$LogoutRequestCopyWithImpl<$Res, $Val extends LogoutRequest>
    implements $LogoutRequestCopyWith<$Res> {
  _$LogoutRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$LogoutRequestImplCopyWith<$Res> {
  factory _$$LogoutRequestImplCopyWith(
          _$LogoutRequestImpl value, $Res Function(_$LogoutRequestImpl) then) =
      __$$LogoutRequestImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LogoutRequestImplCopyWithImpl<$Res>
    extends _$LogoutRequestCopyWithImpl<$Res, _$LogoutRequestImpl>
    implements _$$LogoutRequestImplCopyWith<$Res> {
  __$$LogoutRequestImplCopyWithImpl(
      _$LogoutRequestImpl _value, $Res Function(_$LogoutRequestImpl) _then)
      : super(_value, _then);
}

/// @nodoc
@JsonSerializable()
class _$LogoutRequestImpl extends _LogoutRequest {
  const _$LogoutRequestImpl() : super._();

  factory _$LogoutRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$LogoutRequestImplFromJson(json);

  @override
  String toString() {
    return 'LogoutRequest()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is _$LogoutRequestImpl);
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  Map<String, dynamic> toJson() {
    return _$$LogoutRequestImplToJson(
      this,
    );
  }
}

abstract class _LogoutRequest extends LogoutRequest {
  const factory _LogoutRequest() = _$LogoutRequestImpl;
  const _LogoutRequest._() : super._();

  factory _LogoutRequest.fromJson(Map<String, dynamic> json) =
      _$LogoutRequestImpl.fromJson;
}

UpdateAuthRequest _$UpdateAuthRequestFromJson(Map<String, dynamic> json) {
  return _UpdateAuthRequest.fromJson(json);
}

/// @nodoc
mixin _$UpdateAuthRequest {
  @JsonKey(name: 'new_email')
  String? get email => throw _privateConstructorUsedError;
  @JsonKey(name: 'new_username')
  String? get username => throw _privateConstructorUsedError;
  @JsonKey(name: 'new_phone')
  String? get phone => throw _privateConstructorUsedError;
  @JsonKey(name: 'new_password')
  String? get password => throw _privateConstructorUsedError;

  /// 🔥 file yang user pilih
  @JsonKey(ignore: true)
  File? get profileImage => throw _privateConstructorUsedError;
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
  $UpdateAuthRequestCopyWith<UpdateAuthRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UpdateAuthRequestCopyWith<$Res> {
  factory $UpdateAuthRequestCopyWith(
          UpdateAuthRequest value, $Res Function(UpdateAuthRequest) then) =
      _$UpdateAuthRequestCopyWithImpl<$Res, UpdateAuthRequest>;
  @useResult
  $Res call(
      {@JsonKey(name: 'new_email') String? email,
      @JsonKey(name: 'new_username') String? username,
      @JsonKey(name: 'new_phone') String? phone,
      @JsonKey(name: 'new_password') String? password,
      @JsonKey(ignore: true) File? profileImage,
      String? initial,
      @JsonKey(name: 'primary_color') String? primaryColor,
      @JsonKey(name: 'background_top') String? backgroundTop,
      @JsonKey(name: 'background_down') String? backgroundDown,
      @JsonKey(name: 'text_color') String? textColor});
}

/// @nodoc
class _$UpdateAuthRequestCopyWithImpl<$Res, $Val extends UpdateAuthRequest>
    implements $UpdateAuthRequestCopyWith<$Res> {
  _$UpdateAuthRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = freezed,
    Object? username = freezed,
    Object? phone = freezed,
    Object? password = freezed,
    Object? profileImage = freezed,
    Object? initial = freezed,
    Object? primaryColor = freezed,
    Object? backgroundTop = freezed,
    Object? backgroundDown = freezed,
    Object? textColor = freezed,
  }) {
    return _then(_value.copyWith(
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
              as File?,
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
abstract class _$$UpdateAuthRequestImplCopyWith<$Res>
    implements $UpdateAuthRequestCopyWith<$Res> {
  factory _$$UpdateAuthRequestImplCopyWith(_$UpdateAuthRequestImpl value,
          $Res Function(_$UpdateAuthRequestImpl) then) =
      __$$UpdateAuthRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'new_email') String? email,
      @JsonKey(name: 'new_username') String? username,
      @JsonKey(name: 'new_phone') String? phone,
      @JsonKey(name: 'new_password') String? password,
      @JsonKey(ignore: true) File? profileImage,
      String? initial,
      @JsonKey(name: 'primary_color') String? primaryColor,
      @JsonKey(name: 'background_top') String? backgroundTop,
      @JsonKey(name: 'background_down') String? backgroundDown,
      @JsonKey(name: 'text_color') String? textColor});
}

/// @nodoc
class __$$UpdateAuthRequestImplCopyWithImpl<$Res>
    extends _$UpdateAuthRequestCopyWithImpl<$Res, _$UpdateAuthRequestImpl>
    implements _$$UpdateAuthRequestImplCopyWith<$Res> {
  __$$UpdateAuthRequestImplCopyWithImpl(_$UpdateAuthRequestImpl _value,
      $Res Function(_$UpdateAuthRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? email = freezed,
    Object? username = freezed,
    Object? phone = freezed,
    Object? password = freezed,
    Object? profileImage = freezed,
    Object? initial = freezed,
    Object? primaryColor = freezed,
    Object? backgroundTop = freezed,
    Object? backgroundDown = freezed,
    Object? textColor = freezed,
  }) {
    return _then(_$UpdateAuthRequestImpl(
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
              as File?,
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
class _$UpdateAuthRequestImpl extends _UpdateAuthRequest {
  const _$UpdateAuthRequestImpl(
      {@JsonKey(name: 'new_email') this.email,
      @JsonKey(name: 'new_username') this.username,
      @JsonKey(name: 'new_phone') this.phone,
      @JsonKey(name: 'new_password') this.password,
      @JsonKey(ignore: true) this.profileImage,
      this.initial,
      @JsonKey(name: 'primary_color') this.primaryColor,
      @JsonKey(name: 'background_top') this.backgroundTop,
      @JsonKey(name: 'background_down') this.backgroundDown,
      @JsonKey(name: 'text_color') this.textColor})
      : super._();

  factory _$UpdateAuthRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UpdateAuthRequestImplFromJson(json);

  @override
  @JsonKey(name: 'new_email')
  final String? email;
  @override
  @JsonKey(name: 'new_username')
  final String? username;
  @override
  @JsonKey(name: 'new_phone')
  final String? phone;
  @override
  @JsonKey(name: 'new_password')
  final String? password;

  /// 🔥 file yang user pilih
  @override
  @JsonKey(ignore: true)
  final File? profileImage;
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
    return 'UpdateAuthRequest(email: $email, username: $username, phone: $phone, password: $password, profileImage: $profileImage, initial: $initial, primaryColor: $primaryColor, backgroundTop: $backgroundTop, backgroundDown: $backgroundDown, textColor: $textColor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UpdateAuthRequestImpl &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.phone, phone) || other.phone == phone) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.profileImage, profileImage) ||
                other.profileImage == profileImage) &&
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
  int get hashCode => Object.hash(
      runtimeType,
      email,
      username,
      phone,
      password,
      profileImage,
      initial,
      primaryColor,
      backgroundTop,
      backgroundDown,
      textColor);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UpdateAuthRequestImplCopyWith<_$UpdateAuthRequestImpl> get copyWith =>
      __$$UpdateAuthRequestImplCopyWithImpl<_$UpdateAuthRequestImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UpdateAuthRequestImplToJson(
      this,
    );
  }
}

abstract class _UpdateAuthRequest extends UpdateAuthRequest {
  const factory _UpdateAuthRequest(
          {@JsonKey(name: 'new_email') final String? email,
          @JsonKey(name: 'new_username') final String? username,
          @JsonKey(name: 'new_phone') final String? phone,
          @JsonKey(name: 'new_password') final String? password,
          @JsonKey(ignore: true) final File? profileImage,
          final String? initial,
          @JsonKey(name: 'primary_color') final String? primaryColor,
          @JsonKey(name: 'background_top') final String? backgroundTop,
          @JsonKey(name: 'background_down') final String? backgroundDown,
          @JsonKey(name: 'text_color') final String? textColor}) =
      _$UpdateAuthRequestImpl;
  const _UpdateAuthRequest._() : super._();

  factory _UpdateAuthRequest.fromJson(Map<String, dynamic> json) =
      _$UpdateAuthRequestImpl.fromJson;

  @override
  @JsonKey(name: 'new_email')
  String? get email;
  @override
  @JsonKey(name: 'new_username')
  String? get username;
  @override
  @JsonKey(name: 'new_phone')
  String? get phone;
  @override
  @JsonKey(name: 'new_password')
  String? get password;
  @override

  /// 🔥 file yang user pilih
  @JsonKey(ignore: true)
  File? get profileImage;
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
  _$$UpdateAuthRequestImplCopyWith<_$UpdateAuthRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
