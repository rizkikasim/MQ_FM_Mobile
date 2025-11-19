// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'category_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserCategoryDto _$UserCategoryDtoFromJson(Map<String, dynamic> json) {
  return _UserCategoryDto.fromJson(json);
}

/// @nodoc
mixin _$UserCategoryDto {
  int? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  dynamic get data =>
      throw _privateConstructorUsedError; // bisa list atau object tunggal
  String? get timestamp => throw _privateConstructorUsedError;
  @JsonKey(name: 'admin_id')
  int? get adminId => throw _privateConstructorUsedError;
  @JsonKey(name: 'trace_id')
  String? get traceId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserCategoryDtoCopyWith<UserCategoryDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserCategoryDtoCopyWith<$Res> {
  factory $UserCategoryDtoCopyWith(
          UserCategoryDto value, $Res Function(UserCategoryDto) then) =
      _$UserCategoryDtoCopyWithImpl<$Res, UserCategoryDto>;
  @useResult
  $Res call(
      {int? status,
      String? message,
      dynamic data,
      String? timestamp,
      @JsonKey(name: 'admin_id') int? adminId,
      @JsonKey(name: 'trace_id') String? traceId});
}

/// @nodoc
class _$UserCategoryDtoCopyWithImpl<$Res, $Val extends UserCategoryDto>
    implements $UserCategoryDtoCopyWith<$Res> {
  _$UserCategoryDtoCopyWithImpl(this._value, this._then);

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
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as dynamic,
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
abstract class _$$UserCategoryDtoImplCopyWith<$Res>
    implements $UserCategoryDtoCopyWith<$Res> {
  factory _$$UserCategoryDtoImplCopyWith(_$UserCategoryDtoImpl value,
          $Res Function(_$UserCategoryDtoImpl) then) =
      __$$UserCategoryDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? status,
      String? message,
      dynamic data,
      String? timestamp,
      @JsonKey(name: 'admin_id') int? adminId,
      @JsonKey(name: 'trace_id') String? traceId});
}

/// @nodoc
class __$$UserCategoryDtoImplCopyWithImpl<$Res>
    extends _$UserCategoryDtoCopyWithImpl<$Res, _$UserCategoryDtoImpl>
    implements _$$UserCategoryDtoImplCopyWith<$Res> {
  __$$UserCategoryDtoImplCopyWithImpl(
      _$UserCategoryDtoImpl _value, $Res Function(_$UserCategoryDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
    Object? timestamp = freezed,
    Object? adminId = freezed,
    Object? traceId = freezed,
  }) {
    return _then(_$UserCategoryDtoImpl(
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
              as dynamic,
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
class _$UserCategoryDtoImpl extends _UserCategoryDto {
  const _$UserCategoryDtoImpl(
      {this.status,
      this.message,
      this.data,
      this.timestamp,
      @JsonKey(name: 'admin_id') this.adminId,
      @JsonKey(name: 'trace_id') this.traceId})
      : super._();

  factory _$UserCategoryDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserCategoryDtoImplFromJson(json);

  @override
  final int? status;
  @override
  final String? message;
  @override
  final dynamic data;
// bisa list atau object tunggal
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
    return 'UserCategoryDto(status: $status, message: $message, data: $data, timestamp: $timestamp, adminId: $adminId, traceId: $traceId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserCategoryDtoImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other.data, data) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.adminId, adminId) || other.adminId == adminId) &&
            (identical(other.traceId, traceId) || other.traceId == traceId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message,
      const DeepCollectionEquality().hash(data), timestamp, adminId, traceId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserCategoryDtoImplCopyWith<_$UserCategoryDtoImpl> get copyWith =>
      __$$UserCategoryDtoImplCopyWithImpl<_$UserCategoryDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserCategoryDtoImplToJson(
      this,
    );
  }
}

abstract class _UserCategoryDto extends UserCategoryDto {
  const factory _UserCategoryDto(
          {final int? status,
          final String? message,
          final dynamic data,
          final String? timestamp,
          @JsonKey(name: 'admin_id') final int? adminId,
          @JsonKey(name: 'trace_id') final String? traceId}) =
      _$UserCategoryDtoImpl;
  const _UserCategoryDto._() : super._();

  factory _UserCategoryDto.fromJson(Map<String, dynamic> json) =
      _$UserCategoryDtoImpl.fromJson;

  @override
  int? get status;
  @override
  String? get message;
  @override
  dynamic get data;
  @override // bisa list atau object tunggal
  String? get timestamp;
  @override
  @JsonKey(name: 'admin_id')
  int? get adminId;
  @override
  @JsonKey(name: 'trace_id')
  String? get traceId;
  @override
  @JsonKey(ignore: true)
  _$$UserCategoryDtoImplCopyWith<_$UserCategoryDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

CategoryDataDto _$CategoryDataDtoFromJson(Map<String, dynamic> json) {
  return _CategoryDataDto.fromJson(json);
}

/// @nodoc
mixin _$CategoryDataDto {
  int? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String? get updatedAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'last_viewed_at')
  String? get lastViewedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CategoryDataDtoCopyWith<CategoryDataDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CategoryDataDtoCopyWith<$Res> {
  factory $CategoryDataDtoCopyWith(
          CategoryDataDto value, $Res Function(CategoryDataDto) then) =
      _$CategoryDataDtoCopyWithImpl<$Res, CategoryDataDto>;
  @useResult
  $Res call(
      {int? id,
      String? name,
      String? description,
      String? image,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'last_viewed_at') String? lastViewedAt});
}

/// @nodoc
class _$CategoryDataDtoCopyWithImpl<$Res, $Val extends CategoryDataDto>
    implements $CategoryDataDtoCopyWith<$Res> {
  _$CategoryDataDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? description = freezed,
    Object? image = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? lastViewedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      image: freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      lastViewedAt: freezed == lastViewedAt
          ? _value.lastViewedAt
          : lastViewedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CategoryDataDtoImplCopyWith<$Res>
    implements $CategoryDataDtoCopyWith<$Res> {
  factory _$$CategoryDataDtoImplCopyWith(_$CategoryDataDtoImpl value,
          $Res Function(_$CategoryDataDtoImpl) then) =
      __$$CategoryDataDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? id,
      String? name,
      String? description,
      String? image,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt,
      @JsonKey(name: 'last_viewed_at') String? lastViewedAt});
}

/// @nodoc
class __$$CategoryDataDtoImplCopyWithImpl<$Res>
    extends _$CategoryDataDtoCopyWithImpl<$Res, _$CategoryDataDtoImpl>
    implements _$$CategoryDataDtoImplCopyWith<$Res> {
  __$$CategoryDataDtoImplCopyWithImpl(
      _$CategoryDataDtoImpl _value, $Res Function(_$CategoryDataDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? description = freezed,
    Object? image = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? lastViewedAt = freezed,
  }) {
    return _then(_$CategoryDataDtoImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      image: freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
      lastViewedAt: freezed == lastViewedAt
          ? _value.lastViewedAt
          : lastViewedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CategoryDataDtoImpl extends _CategoryDataDto {
  const _$CategoryDataDtoImpl(
      {this.id,
      this.name,
      this.description,
      this.image,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt,
      @JsonKey(name: 'last_viewed_at') this.lastViewedAt})
      : super._();

  factory _$CategoryDataDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CategoryDataDtoImplFromJson(json);

  @override
  final int? id;
  @override
  final String? name;
  @override
  final String? description;
  @override
  final String? image;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String? updatedAt;
  @override
  @JsonKey(name: 'last_viewed_at')
  final String? lastViewedAt;

  @override
  String toString() {
    return 'CategoryDataDto(id: $id, name: $name, description: $description, image: $image, createdAt: $createdAt, updatedAt: $updatedAt, lastViewedAt: $lastViewedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CategoryDataDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt) &&
            (identical(other.lastViewedAt, lastViewedAt) ||
                other.lastViewedAt == lastViewedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, description, image,
      createdAt, updatedAt, lastViewedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CategoryDataDtoImplCopyWith<_$CategoryDataDtoImpl> get copyWith =>
      __$$CategoryDataDtoImplCopyWithImpl<_$CategoryDataDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CategoryDataDtoImplToJson(
      this,
    );
  }
}

abstract class _CategoryDataDto extends CategoryDataDto {
  const factory _CategoryDataDto(
          {final int? id,
          final String? name,
          final String? description,
          final String? image,
          @JsonKey(name: 'created_at') final String? createdAt,
          @JsonKey(name: 'updated_at') final String? updatedAt,
          @JsonKey(name: 'last_viewed_at') final String? lastViewedAt}) =
      _$CategoryDataDtoImpl;
  const _CategoryDataDto._() : super._();

  factory _CategoryDataDto.fromJson(Map<String, dynamic> json) =
      _$CategoryDataDtoImpl.fromJson;

  @override
  int? get id;
  @override
  String? get name;
  @override
  String? get description;
  @override
  String? get image;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String? get updatedAt;
  @override
  @JsonKey(name: 'last_viewed_at')
  String? get lastViewedAt;
  @override
  @JsonKey(ignore: true)
  _$$CategoryDataDtoImplCopyWith<_$CategoryDataDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
