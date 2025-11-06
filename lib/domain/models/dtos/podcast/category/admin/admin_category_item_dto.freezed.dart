// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_category_item_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AdminCategoryItemDto _$AdminCategoryItemDtoFromJson(Map<String, dynamic> json) {
  return _AdminCategoryItemDto.fromJson(json);
}

/// @nodoc
mixin _$AdminCategoryItemDto {
  String? get message => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_id')
  int? get categoryId => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AdminCategoryItemDtoCopyWith<AdminCategoryItemDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminCategoryItemDtoCopyWith<$Res> {
  factory $AdminCategoryItemDtoCopyWith(AdminCategoryItemDto value,
          $Res Function(AdminCategoryItemDto) then) =
      _$AdminCategoryItemDtoCopyWithImpl<$Res, AdminCategoryItemDto>;
  @useResult
  $Res call(
      {String? message,
      @JsonKey(name: 'category_id') int? categoryId,
      String? name,
      String? image,
      @JsonKey(name: 'created_at') String? createdAt});
}

/// @nodoc
class _$AdminCategoryItemDtoCopyWithImpl<$Res,
        $Val extends AdminCategoryItemDto>
    implements $AdminCategoryItemDtoCopyWith<$Res> {
  _$AdminCategoryItemDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? categoryId = freezed,
    Object? name = freezed,
    Object? image = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      image: freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AdminCategoryItemDtoImplCopyWith<$Res>
    implements $AdminCategoryItemDtoCopyWith<$Res> {
  factory _$$AdminCategoryItemDtoImplCopyWith(_$AdminCategoryItemDtoImpl value,
          $Res Function(_$AdminCategoryItemDtoImpl) then) =
      __$$AdminCategoryItemDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? message,
      @JsonKey(name: 'category_id') int? categoryId,
      String? name,
      String? image,
      @JsonKey(name: 'created_at') String? createdAt});
}

/// @nodoc
class __$$AdminCategoryItemDtoImplCopyWithImpl<$Res>
    extends _$AdminCategoryItemDtoCopyWithImpl<$Res, _$AdminCategoryItemDtoImpl>
    implements _$$AdminCategoryItemDtoImplCopyWith<$Res> {
  __$$AdminCategoryItemDtoImplCopyWithImpl(_$AdminCategoryItemDtoImpl _value,
      $Res Function(_$AdminCategoryItemDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? categoryId = freezed,
    Object? name = freezed,
    Object? image = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$AdminCategoryItemDtoImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      image: freezed == image
          ? _value.image
          : image // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminCategoryItemDtoImpl extends _AdminCategoryItemDto {
  const _$AdminCategoryItemDtoImpl(
      {this.message,
      @JsonKey(name: 'category_id') this.categoryId,
      this.name,
      this.image,
      @JsonKey(name: 'created_at') this.createdAt})
      : super._();

  factory _$AdminCategoryItemDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminCategoryItemDtoImplFromJson(json);

  @override
  final String? message;
  @override
  @JsonKey(name: 'category_id')
  final int? categoryId;
  @override
  final String? name;
  @override
  final String? image;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;

  @override
  String toString() {
    return 'AdminCategoryItemDto(message: $message, categoryId: $categoryId, name: $name, image: $image, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminCategoryItemDtoImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, message, categoryId, name, image, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminCategoryItemDtoImplCopyWith<_$AdminCategoryItemDtoImpl>
      get copyWith =>
          __$$AdminCategoryItemDtoImplCopyWithImpl<_$AdminCategoryItemDtoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminCategoryItemDtoImplToJson(
      this,
    );
  }
}

abstract class _AdminCategoryItemDto extends AdminCategoryItemDto {
  const factory _AdminCategoryItemDto(
          {final String? message,
          @JsonKey(name: 'category_id') final int? categoryId,
          final String? name,
          final String? image,
          @JsonKey(name: 'created_at') final String? createdAt}) =
      _$AdminCategoryItemDtoImpl;
  const _AdminCategoryItemDto._() : super._();

  factory _AdminCategoryItemDto.fromJson(Map<String, dynamic> json) =
      _$AdminCategoryItemDtoImpl.fromJson;

  @override
  String? get message;
  @override
  @JsonKey(name: 'category_id')
  int? get categoryId;
  @override
  String? get name;
  @override
  String? get image;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$AdminCategoryItemDtoImplCopyWith<_$AdminCategoryItemDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
