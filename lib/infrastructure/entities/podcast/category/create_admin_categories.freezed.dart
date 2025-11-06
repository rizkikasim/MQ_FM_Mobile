// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_admin_categories.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CreateAdminCategories _$CreateAdminCategoriesFromJson(
    Map<String, dynamic> json) {
  return _CreateAdminCategories.fromJson(json);
}

/// @nodoc
mixin _$CreateAdminCategories {
  String? get message => throw _privateConstructorUsedError;
  int? get categoryId => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get image => throw _privateConstructorUsedError;
  String? get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreateAdminCategoriesCopyWith<CreateAdminCategories> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateAdminCategoriesCopyWith<$Res> {
  factory $CreateAdminCategoriesCopyWith(CreateAdminCategories value,
          $Res Function(CreateAdminCategories) then) =
      _$CreateAdminCategoriesCopyWithImpl<$Res, CreateAdminCategories>;
  @useResult
  $Res call(
      {String? message,
      int? categoryId,
      String? name,
      String? image,
      String? createdAt});
}

/// @nodoc
class _$CreateAdminCategoriesCopyWithImpl<$Res,
        $Val extends CreateAdminCategories>
    implements $CreateAdminCategoriesCopyWith<$Res> {
  _$CreateAdminCategoriesCopyWithImpl(this._value, this._then);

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
abstract class _$$CreateAdminCategoriesImplCopyWith<$Res>
    implements $CreateAdminCategoriesCopyWith<$Res> {
  factory _$$CreateAdminCategoriesImplCopyWith(
          _$CreateAdminCategoriesImpl value,
          $Res Function(_$CreateAdminCategoriesImpl) then) =
      __$$CreateAdminCategoriesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? message,
      int? categoryId,
      String? name,
      String? image,
      String? createdAt});
}

/// @nodoc
class __$$CreateAdminCategoriesImplCopyWithImpl<$Res>
    extends _$CreateAdminCategoriesCopyWithImpl<$Res,
        _$CreateAdminCategoriesImpl>
    implements _$$CreateAdminCategoriesImplCopyWith<$Res> {
  __$$CreateAdminCategoriesImplCopyWithImpl(_$CreateAdminCategoriesImpl _value,
      $Res Function(_$CreateAdminCategoriesImpl) _then)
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
    return _then(_$CreateAdminCategoriesImpl(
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
class _$CreateAdminCategoriesImpl implements _CreateAdminCategories {
  _$CreateAdminCategoriesImpl(
      {this.message, this.categoryId, this.name, this.image, this.createdAt});

  factory _$CreateAdminCategoriesImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateAdminCategoriesImplFromJson(json);

  @override
  final String? message;
  @override
  final int? categoryId;
  @override
  final String? name;
  @override
  final String? image;
  @override
  final String? createdAt;

  @override
  String toString() {
    return 'CreateAdminCategories(message: $message, categoryId: $categoryId, name: $name, image: $image, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateAdminCategoriesImpl &&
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
  _$$CreateAdminCategoriesImplCopyWith<_$CreateAdminCategoriesImpl>
      get copyWith => __$$CreateAdminCategoriesImplCopyWithImpl<
          _$CreateAdminCategoriesImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateAdminCategoriesImplToJson(
      this,
    );
  }
}

abstract class _CreateAdminCategories implements CreateAdminCategories {
  factory _CreateAdminCategories(
      {final String? message,
      final int? categoryId,
      final String? name,
      final String? image,
      final String? createdAt}) = _$CreateAdminCategoriesImpl;

  factory _CreateAdminCategories.fromJson(Map<String, dynamic> json) =
      _$CreateAdminCategoriesImpl.fromJson;

  @override
  String? get message;
  @override
  int? get categoryId;
  @override
  String? get name;
  @override
  String? get image;
  @override
  String? get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$CreateAdminCategoriesImplCopyWith<_$CreateAdminCategoriesImpl>
      get copyWith => throw _privateConstructorUsedError;
}
