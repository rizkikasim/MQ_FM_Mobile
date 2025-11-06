// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'admin_category_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

AdminCategoryDto _$AdminCategoryDtoFromJson(Map<String, dynamic> json) {
  return _AdminCategoryDto.fromJson(json);
}

/// @nodoc
mixin _$AdminCategoryDto {
  String? get message => throw _privateConstructorUsedError;
  @JsonKey(name: 'categories')
  List<AdminCategoryItemDto>? get categories =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AdminCategoryDtoCopyWith<AdminCategoryDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AdminCategoryDtoCopyWith<$Res> {
  factory $AdminCategoryDtoCopyWith(
          AdminCategoryDto value, $Res Function(AdminCategoryDto) then) =
      _$AdminCategoryDtoCopyWithImpl<$Res, AdminCategoryDto>;
  @useResult
  $Res call(
      {String? message,
      @JsonKey(name: 'categories') List<AdminCategoryItemDto>? categories});
}

/// @nodoc
class _$AdminCategoryDtoCopyWithImpl<$Res, $Val extends AdminCategoryDto>
    implements $AdminCategoryDtoCopyWith<$Res> {
  _$AdminCategoryDtoCopyWithImpl(this._value, this._then);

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
              as List<AdminCategoryItemDto>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AdminCategoryDtoImplCopyWith<$Res>
    implements $AdminCategoryDtoCopyWith<$Res> {
  factory _$$AdminCategoryDtoImplCopyWith(_$AdminCategoryDtoImpl value,
          $Res Function(_$AdminCategoryDtoImpl) then) =
      __$$AdminCategoryDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? message,
      @JsonKey(name: 'categories') List<AdminCategoryItemDto>? categories});
}

/// @nodoc
class __$$AdminCategoryDtoImplCopyWithImpl<$Res>
    extends _$AdminCategoryDtoCopyWithImpl<$Res, _$AdminCategoryDtoImpl>
    implements _$$AdminCategoryDtoImplCopyWith<$Res> {
  __$$AdminCategoryDtoImplCopyWithImpl(_$AdminCategoryDtoImpl _value,
      $Res Function(_$AdminCategoryDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? categories = freezed,
  }) {
    return _then(_$AdminCategoryDtoImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      categories: freezed == categories
          ? _value._categories
          : categories // ignore: cast_nullable_to_non_nullable
              as List<AdminCategoryItemDto>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AdminCategoryDtoImpl extends _AdminCategoryDto {
  const _$AdminCategoryDtoImpl(
      {this.message,
      @JsonKey(name: 'categories')
      final List<AdminCategoryItemDto>? categories})
      : _categories = categories,
        super._();

  factory _$AdminCategoryDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$AdminCategoryDtoImplFromJson(json);

  @override
  final String? message;
  final List<AdminCategoryItemDto>? _categories;
  @override
  @JsonKey(name: 'categories')
  List<AdminCategoryItemDto>? get categories {
    final value = _categories;
    if (value == null) return null;
    if (_categories is EqualUnmodifiableListView) return _categories;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'AdminCategoryDto(message: $message, categories: $categories)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AdminCategoryDtoImpl &&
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
  _$$AdminCategoryDtoImplCopyWith<_$AdminCategoryDtoImpl> get copyWith =>
      __$$AdminCategoryDtoImplCopyWithImpl<_$AdminCategoryDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AdminCategoryDtoImplToJson(
      this,
    );
  }
}

abstract class _AdminCategoryDto extends AdminCategoryDto {
  const factory _AdminCategoryDto(
      {final String? message,
      @JsonKey(name: 'categories')
      final List<AdminCategoryItemDto>? categories}) = _$AdminCategoryDtoImpl;
  const _AdminCategoryDto._() : super._();

  factory _AdminCategoryDto.fromJson(Map<String, dynamic> json) =
      _$AdminCategoryDtoImpl.fromJson;

  @override
  String? get message;
  @override
  @JsonKey(name: 'categories')
  List<AdminCategoryItemDto>? get categories;
  @override
  @JsonKey(ignore: true)
  _$$AdminCategoryDtoImplCopyWith<_$AdminCategoryDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
