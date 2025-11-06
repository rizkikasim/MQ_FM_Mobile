// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_admin_category_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CreateAdminCategoryRequest _$CreateAdminCategoryRequestFromJson(
    Map<String, dynamic> json) {
  return _CreateAdminCategoryRequest.fromJson(json);
}

/// @nodoc
mixin _$CreateAdminCategoryRequest {
  String get name => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateAdminCategoryRequestCopyWith<CreateAdminCategoryRequest>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateAdminCategoryRequestCopyWith<$Res> {
  factory $CreateAdminCategoryRequestCopyWith(CreateAdminCategoryRequest value,
          $Res Function(CreateAdminCategoryRequest) then) =
      _$CreateAdminCategoryRequestCopyWithImpl<$Res,
          CreateAdminCategoryRequest>;
  @useResult
  $Res call({String name});
}

/// @nodoc
class _$CreateAdminCategoryRequestCopyWithImpl<$Res,
        $Val extends CreateAdminCategoryRequest>
    implements $CreateAdminCategoryRequestCopyWith<$Res> {
  _$CreateAdminCategoryRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreateAdminCategoryRequestImplCopyWith<$Res>
    implements $CreateAdminCategoryRequestCopyWith<$Res> {
  factory _$$CreateAdminCategoryRequestImplCopyWith(
          _$CreateAdminCategoryRequestImpl value,
          $Res Function(_$CreateAdminCategoryRequestImpl) then) =
      __$$CreateAdminCategoryRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name});
}

/// @nodoc
class __$$CreateAdminCategoryRequestImplCopyWithImpl<$Res>
    extends _$CreateAdminCategoryRequestCopyWithImpl<$Res,
        _$CreateAdminCategoryRequestImpl>
    implements _$$CreateAdminCategoryRequestImplCopyWith<$Res> {
  __$$CreateAdminCategoryRequestImplCopyWithImpl(
      _$CreateAdminCategoryRequestImpl _value,
      $Res Function(_$CreateAdminCategoryRequestImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
  }) {
    return _then(_$CreateAdminCategoryRequestImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateAdminCategoryRequestImpl extends _CreateAdminCategoryRequest {
  const _$CreateAdminCategoryRequestImpl({required this.name}) : super._();

  factory _$CreateAdminCategoryRequestImpl.fromJson(
          Map<String, dynamic> json) =>
      _$$CreateAdminCategoryRequestImplFromJson(json);

  @override
  final String name;

  @override
  String toString() {
    return 'CreateAdminCategoryRequest(name: $name)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateAdminCategoryRequestImpl &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, name);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateAdminCategoryRequestImplCopyWith<_$CreateAdminCategoryRequestImpl>
      get copyWith => __$$CreateAdminCategoryRequestImplCopyWithImpl<
          _$CreateAdminCategoryRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateAdminCategoryRequestImplToJson(
      this,
    );
  }
}

abstract class _CreateAdminCategoryRequest extends CreateAdminCategoryRequest {
  const factory _CreateAdminCategoryRequest({required final String name}) =
      _$CreateAdminCategoryRequestImpl;
  const _CreateAdminCategoryRequest._() : super._();

  factory _CreateAdminCategoryRequest.fromJson(Map<String, dynamic> json) =
      _$CreateAdminCategoryRequestImpl.fromJson;

  @override
  String get name;
  @override
  @JsonKey(ignore: true)
  _$$CreateAdminCategoryRequestImplCopyWith<_$CreateAdminCategoryRequestImpl>
      get copyWith => throw _privateConstructorUsedError;
}
