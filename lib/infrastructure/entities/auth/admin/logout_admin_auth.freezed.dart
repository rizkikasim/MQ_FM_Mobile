// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logout_admin_auth.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LogoutAdminAuth _$LogoutAdminAuthFromJson(Map<String, dynamic> json) {
  return _LogoutAdminAuth.fromJson(json);
}

/// @nodoc
mixin _$LogoutAdminAuth {
  String? get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LogoutAdminAuthCopyWith<LogoutAdminAuth> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LogoutAdminAuthCopyWith<$Res> {
  factory $LogoutAdminAuthCopyWith(
          LogoutAdminAuth value, $Res Function(LogoutAdminAuth) then) =
      _$LogoutAdminAuthCopyWithImpl<$Res, LogoutAdminAuth>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$LogoutAdminAuthCopyWithImpl<$Res, $Val extends LogoutAdminAuth>
    implements $LogoutAdminAuthCopyWith<$Res> {
  _$LogoutAdminAuthCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$LogoutAdminAuthImplCopyWith<$Res>
    implements $LogoutAdminAuthCopyWith<$Res> {
  factory _$$LogoutAdminAuthImplCopyWith(_$LogoutAdminAuthImpl value,
          $Res Function(_$LogoutAdminAuthImpl) then) =
      __$$LogoutAdminAuthImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$LogoutAdminAuthImplCopyWithImpl<$Res>
    extends _$LogoutAdminAuthCopyWithImpl<$Res, _$LogoutAdminAuthImpl>
    implements _$$LogoutAdminAuthImplCopyWith<$Res> {
  __$$LogoutAdminAuthImplCopyWithImpl(
      _$LogoutAdminAuthImpl _value, $Res Function(_$LogoutAdminAuthImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$LogoutAdminAuthImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LogoutAdminAuthImpl implements _LogoutAdminAuth {
  _$LogoutAdminAuthImpl({this.message});

  factory _$LogoutAdminAuthImpl.fromJson(Map<String, dynamic> json) =>
      _$$LogoutAdminAuthImplFromJson(json);

  @override
  final String? message;

  @override
  String toString() {
    return 'LogoutAdminAuth(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LogoutAdminAuthImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LogoutAdminAuthImplCopyWith<_$LogoutAdminAuthImpl> get copyWith =>
      __$$LogoutAdminAuthImplCopyWithImpl<_$LogoutAdminAuthImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LogoutAdminAuthImplToJson(
      this,
    );
  }
}

abstract class _LogoutAdminAuth implements LogoutAdminAuth {
  factory _LogoutAdminAuth({final String? message}) = _$LogoutAdminAuthImpl;

  factory _LogoutAdminAuth.fromJson(Map<String, dynamic> json) =
      _$LogoutAdminAuthImpl.fromJson;

  @override
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$LogoutAdminAuthImplCopyWith<_$LogoutAdminAuthImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
