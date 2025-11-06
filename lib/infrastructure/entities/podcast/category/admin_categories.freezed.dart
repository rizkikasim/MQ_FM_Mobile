// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_categories.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AdminCategories _$AdminCategoriesFromJson(Map<String, dynamic> json) {
  return _AdminCategories.fromJson(json);
}

/// @nodoc
mixin _$AdminCategories {
  String? get message => throw _privateConstructorUsedError;
  @JsonKey(name: 'categories')
  List<AdminCategoryItem>? get categories => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AdminCategoriesCopyWith<AdminCategories> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminCategoriesCopyWith<$Res> {
  factory $AdminCategoriesCopyWith(
          AdminCategories value, $Res Function(AdminCategories) then) =
      _$AdminCategoriesCopyWithImpl<$Res, AdminCategories>;
  @useResult
  $Res call(
      {String? message,
      @JsonKey(name: 'categories') List<AdminCategoryItem>? categories});
}

/// @nodoc
class _$AdminCategoriesCopyWithImpl<$Res, $Val extends AdminCategories>
    implements $AdminCategoriesCopyWith<$Res> {
  _$AdminCategoriesCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? categories = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      categories: freezed == categories
          ? _value.categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<AdminCategoryItem>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AdminCategoriesImplCopyWith<$Res>
    implements $AdminCategoriesCopyWith<$Res> {
  factory _$$AdminCategoriesImplCopyWith(_$AdminCategoriesImpl value,
          $Res Function(_$AdminCategoriesImpl) then) =
      __$$AdminCategoriesImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? message,
      @JsonKey(name: 'categories') List<AdminCategoryItem>? categories});
}

/// @nodoc
class __$$AdminCategoriesImplCopyWithImpl<$Res>
    extends _$AdminCategoriesCopyWithImpl<$Res, _$AdminCategoriesImpl>
    implements _$$AdminCategoriesImplCopyWith<$Res> {
  __$$AdminCategoriesImplCopyWithImpl(
      _$AdminCategoriesImpl _value, $Res Function(_$AdminCategoriesImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? categories = freezed,
  }) {
    return _then(_$AdminCategoriesImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      categories: freezed == categories
          ? _value._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<AdminCategoryItem>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminCategoriesImpl implements _AdminCategories {
  const _$AdminCategoriesImpl(
      {this.message,
      @JsonKey(name: 'categories') final List<AdminCategoryItem>? categories})
      : _categories = categories;

  factory _$AdminCategoriesImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminCategoriesImplFromJson(json);

  @override
  final String? message;
  final List<AdminCategoryItem>? _categories;
  @override
  @JsonKey(name: 'categories')
  List<AdminCategoryItem>? get categories {
    final value = _categories;
    if (value == null) return null;
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'AdminCategories(message: $message, categories: $categories)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminCategoriesImpl &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality()
                .equals(other._categories, _categories));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, message, const DeepCollectionEquality().hash(_categories));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AdminCategoriesImplCopyWith<_$AdminCategoriesImpl> get copyWith =>
      __$$AdminCategoriesImplCopyWithImpl<_$AdminCategoriesImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminCategoriesImplToJson(
      this,
    );
  }
}

abstract class _AdminCategories implements AdminCategories {
  const factory _AdminCategories(
      {final String? message,
      @JsonKey(name: 'categories')
      final List<AdminCategoryItem>? categories}) = _$AdminCategoriesImpl;

  factory _AdminCategories.fromJson(Map<String, dynamic> json) =
      _$AdminCategoriesImpl.fromJson;

  @override
  String? get message;
  @override
  @JsonKey(name: 'categories')
  List<AdminCategoryItem>? get categories;
  @override
  @JsonKey(ignore: true)
  _$$AdminCategoriesImplCopyWith<_$AdminCategoriesImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
