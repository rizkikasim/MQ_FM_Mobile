// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'logout_admin_auth_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

LogoutAdminAuthDto _$LogoutAdminAuthDtoFromJson(Map<String, dynamic> json) {
  return _LogoutAdminAuthDto.fromJson(json);
}

/// @nodoc
mixin _$LogoutAdminAuthDto {
  String? get message => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $LogoutAdminAuthDtoCopyWith<LogoutAdminAuthDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LogoutAdminAuthDtoCopyWith<$Res> {
  factory $LogoutAdminAuthDtoCopyWith(
          LogoutAdminAuthDto value, $Res Function(LogoutAdminAuthDto) then) =
      _$LogoutAdminAuthDtoCopyWithImpl<$Res, LogoutAdminAuthDto>;
  @useResult
  $Res call({String? message});
}

/// @nodoc
class _$LogoutAdminAuthDtoCopyWithImpl<$Res, $Val extends LogoutAdminAuthDto>
    implements $LogoutAdminAuthDtoCopyWith<$Res> {
  _$LogoutAdminAuthDtoCopyWithImpl(this._value, this._then);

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
abstract class _$$LogoutAdminAuthDtoImplCopyWith<$Res>
    implements $LogoutAdminAuthDtoCopyWith<$Res> {
  factory _$$LogoutAdminAuthDtoImplCopyWith(_$LogoutAdminAuthDtoImpl value,
          $Res Function(_$LogoutAdminAuthDtoImpl) then) =
      __$$LogoutAdminAuthDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message});
}

/// @nodoc
class __$$LogoutAdminAuthDtoImplCopyWithImpl<$Res>
    extends _$LogoutAdminAuthDtoCopyWithImpl<$Res, _$LogoutAdminAuthDtoImpl>
    implements _$$LogoutAdminAuthDtoImplCopyWith<$Res> {
  __$$LogoutAdminAuthDtoImplCopyWithImpl(_$LogoutAdminAuthDtoImpl _value,
      $Res Function(_$LogoutAdminAuthDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
  }) {
    return _then(_$LogoutAdminAuthDtoImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$LogoutAdminAuthDtoImpl extends _LogoutAdminAuthDto {
  const _$LogoutAdminAuthDtoImpl({this.message}) : super._();

  factory _$LogoutAdminAuthDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$LogoutAdminAuthDtoImplFromJson(json);

  @override
  final String? message;

  @override
  String toString() {
    return 'LogoutAdminAuthDto(message: $message)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LogoutAdminAuthDtoImpl &&
            (identical(other.message, message) || other.message == message));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$LogoutAdminAuthDtoImplCopyWith<_$LogoutAdminAuthDtoImpl> get copyWith =>
      __$$LogoutAdminAuthDtoImplCopyWithImpl<_$LogoutAdminAuthDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$LogoutAdminAuthDtoImplToJson(
      this,
    );
  }
}

abstract class _LogoutAdminAuthDto extends LogoutAdminAuthDto {
  const factory _LogoutAdminAuthDto({final String? message}) =
      _$LogoutAdminAuthDtoImpl;
  const _LogoutAdminAuthDto._() : super._();

  factory _LogoutAdminAuthDto.fromJson(Map<String, dynamic> json) =
      _$LogoutAdminAuthDtoImpl.fromJson;

  @override
  String? get message;
  @override
  @JsonKey(ignore: true)
  _$$LogoutAdminAuthDtoImplCopyWith<_$LogoutAdminAuthDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
