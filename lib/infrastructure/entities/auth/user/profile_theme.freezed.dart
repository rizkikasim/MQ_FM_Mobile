// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_theme.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ProfileTheme _$ProfileThemeFromJson(Map<String, dynamic> json) {
  return _ProfileTheme.fromJson(json);
}

/// @nodoc
mixin _$ProfileTheme {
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
  $ProfileThemeCopyWith<ProfileTheme> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProfileThemeCopyWith<$Res> {
  factory $ProfileThemeCopyWith(
          ProfileTheme value, $Res Function(ProfileTheme) then) =
      _$ProfileThemeCopyWithImpl<$Res, ProfileTheme>;
  @useResult
  $Res call(
      {String? initial,
      @JsonKey(name: 'primary_color') String? primaryColor,
      @JsonKey(name: 'background_top') String? backgroundTop,
      @JsonKey(name: 'background_down') String? backgroundDown,
      @JsonKey(name: 'text_color') String? textColor});
}

/// @nodoc
class _$ProfileThemeCopyWithImpl<$Res, $Val extends ProfileTheme>
    implements $ProfileThemeCopyWith<$Res> {
  _$ProfileThemeCopyWithImpl(this._value, this._then);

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
abstract class _$$ProfileThemeImplCopyWith<$Res>
    implements $ProfileThemeCopyWith<$Res> {
  factory _$$ProfileThemeImplCopyWith(
          _$ProfileThemeImpl value, $Res Function(_$ProfileThemeImpl) then) =
      __$$ProfileThemeImplCopyWithImpl<$Res>;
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
class __$$ProfileThemeImplCopyWithImpl<$Res>
    extends _$ProfileThemeCopyWithImpl<$Res, _$ProfileThemeImpl>
    implements _$$ProfileThemeImplCopyWith<$Res> {
  __$$ProfileThemeImplCopyWithImpl(
      _$ProfileThemeImpl _value, $Res Function(_$ProfileThemeImpl) _then)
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
    return _then(_$ProfileThemeImpl(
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
class _$ProfileThemeImpl implements _ProfileTheme {
  _$ProfileThemeImpl(
      {this.initial,
      @JsonKey(name: 'primary_color') this.primaryColor,
      @JsonKey(name: 'background_top') this.backgroundTop,
      @JsonKey(name: 'background_down') this.backgroundDown,
      @JsonKey(name: 'text_color') this.textColor});

  factory _$ProfileThemeImpl.fromJson(Map<String, dynamic> json) =>
      _$$ProfileThemeImplFromJson(json);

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
    return 'ProfileTheme(initial: $initial, primaryColor: $primaryColor, backgroundTop: $backgroundTop, backgroundDown: $backgroundDown, textColor: $textColor)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProfileThemeImpl &&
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
  _$$ProfileThemeImplCopyWith<_$ProfileThemeImpl> get copyWith =>
      __$$ProfileThemeImplCopyWithImpl<_$ProfileThemeImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ProfileThemeImplToJson(
      this,
    );
  }
}

abstract class _ProfileTheme implements ProfileTheme {
  factory _ProfileTheme(
          {final String? initial,
          @JsonKey(name: 'primary_color') final String? primaryColor,
          @JsonKey(name: 'background_top') final String? backgroundTop,
          @JsonKey(name: 'background_down') final String? backgroundDown,
          @JsonKey(name: 'text_color') final String? textColor}) =
      _$ProfileThemeImpl;

  factory _ProfileTheme.fromJson(Map<String, dynamic> json) =
      _$ProfileThemeImpl.fromJson;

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
  _$$ProfileThemeImplCopyWith<_$ProfileThemeImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
