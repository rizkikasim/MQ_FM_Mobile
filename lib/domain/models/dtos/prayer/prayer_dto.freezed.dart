// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prayer_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PrayerDto _$PrayerDtoFromJson(Map<String, dynamic> json) {
  return _PrayerDto.fromJson(json);
}

/// @nodoc
mixin _$PrayerDto {
  String? get message => throw _privateConstructorUsedError;
  PrayerDataDto? get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PrayerDtoCopyWith<PrayerDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerDtoCopyWith<$Res> {
  factory $PrayerDtoCopyWith(PrayerDto value, $Res Function(PrayerDto) then) =
      _$PrayerDtoCopyWithImpl<$Res, PrayerDto>;
  @useResult
  $Res call({String? message, PrayerDataDto? data});

  $PrayerDataDtoCopyWith<$Res>? get data;
}

/// @nodoc
class _$PrayerDtoCopyWithImpl<$Res, $Val extends PrayerDto>
    implements $PrayerDtoCopyWith<$Res> {
  _$PrayerDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_value.copyWith(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as PrayerDataDto?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PrayerDataDtoCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $PrayerDataDtoCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PrayerDtoImplCopyWith<$Res>
    implements $PrayerDtoCopyWith<$Res> {
  factory _$$PrayerDtoImplCopyWith(
          _$PrayerDtoImpl value, $Res Function(_$PrayerDtoImpl) then) =
      __$$PrayerDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message, PrayerDataDto? data});

  @override
  $PrayerDataDtoCopyWith<$Res>? get data;
}

/// @nodoc
class __$$PrayerDtoImplCopyWithImpl<$Res>
    extends _$PrayerDtoCopyWithImpl<$Res, _$PrayerDtoImpl>
    implements _$$PrayerDtoImplCopyWith<$Res> {
  __$$PrayerDtoImplCopyWithImpl(
      _$PrayerDtoImpl _value, $Res Function(_$PrayerDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_$PrayerDtoImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as PrayerDataDto?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PrayerDtoImpl extends _PrayerDto {
  const _$PrayerDtoImpl({this.message, this.data}) : super._();

  factory _$PrayerDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerDtoImplFromJson(json);

  @override
  final String? message;
  @override
  final PrayerDataDto? data;

  @override
  String toString() {
    return 'PrayerDto(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerDtoImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerDtoImplCopyWith<_$PrayerDtoImpl> get copyWith =>
      __$$PrayerDtoImplCopyWithImpl<_$PrayerDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerDtoImplToJson(
      this,
    );
  }
}

abstract class _PrayerDto extends PrayerDto {
  const factory _PrayerDto({final String? message, final PrayerDataDto? data}) =
      _$PrayerDtoImpl;
  const _PrayerDto._() : super._();

  factory _PrayerDto.fromJson(Map<String, dynamic> json) =
      _$PrayerDtoImpl.fromJson;

  @override
  String? get message;
  @override
  PrayerDataDto? get data;
  @override
  @JsonKey(ignore: true)
  _$$PrayerDtoImplCopyWith<_$PrayerDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrayerDataDto _$PrayerDataDtoFromJson(Map<String, dynamic> json) {
  return _PrayerDataDto.fromJson(json);
}

/// @nodoc
mixin _$PrayerDataDto {
  String? get fajr => throw _privateConstructorUsedError;
  String? get dhuhr => throw _privateConstructorUsedError;
  String? get asr => throw _privateConstructorUsedError;
  String? get maghrib => throw _privateConstructorUsedError;
  String? get isha => throw _privateConstructorUsedError;
  String? get date => throw _privateConstructorUsedError;
  @JsonKey(name: 'countdown_next_prayer')
  String? get countdownNextPrayer => throw _privateConstructorUsedError;
  String? get created => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PrayerDataDtoCopyWith<PrayerDataDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerDataDtoCopyWith<$Res> {
  factory $PrayerDataDtoCopyWith(
          PrayerDataDto value, $Res Function(PrayerDataDto) then) =
      _$PrayerDataDtoCopyWithImpl<$Res, PrayerDataDto>;
  @useResult
  $Res call(
      {String? fajr,
      String? dhuhr,
      String? asr,
      String? maghrib,
      String? isha,
      String? date,
      @JsonKey(name: 'countdown_next_prayer') String? countdownNextPrayer,
      String? created});
}

/// @nodoc
class _$PrayerDataDtoCopyWithImpl<$Res, $Val extends PrayerDataDto>
    implements $PrayerDataDtoCopyWith<$Res> {
  _$PrayerDataDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fajr = freezed,
    Object? dhuhr = freezed,
    Object? asr = freezed,
    Object? maghrib = freezed,
    Object? isha = freezed,
    Object? date = freezed,
    Object? countdownNextPrayer = freezed,
    Object? created = freezed,
  }) {
    return _then(_value.copyWith(
      fajr: freezed == fajr
          ? _value.fajr
          : fajr // ignore: cast_nullable_to_non_nullable
              as String?,
      dhuhr: freezed == dhuhr
          ? _value.dhuhr
          : dhuhr // ignore: cast_nullable_to_non_nullable
              as String?,
      asr: freezed == asr
          ? _value.asr
          : asr // ignore: cast_nullable_to_non_nullable
              as String?,
      maghrib: freezed == maghrib
          ? _value.maghrib
          : maghrib // ignore: cast_nullable_to_non_nullable
              as String?,
      isha: freezed == isha
          ? _value.isha
          : isha // ignore: cast_nullable_to_non_nullable
              as String?,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      countdownNextPrayer: freezed == countdownNextPrayer
          ? _value.countdownNextPrayer
          : countdownNextPrayer // ignore: cast_nullable_to_non_nullable
              as String?,
      created: freezed == created
          ? _value.created
          : created // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PrayerDataDtoImplCopyWith<$Res>
    implements $PrayerDataDtoCopyWith<$Res> {
  factory _$$PrayerDataDtoImplCopyWith(
          _$PrayerDataDtoImpl value, $Res Function(_$PrayerDataDtoImpl) then) =
      __$$PrayerDataDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String? fajr,
      String? dhuhr,
      String? asr,
      String? maghrib,
      String? isha,
      String? date,
      @JsonKey(name: 'countdown_next_prayer') String? countdownNextPrayer,
      String? created});
}

/// @nodoc
class __$$PrayerDataDtoImplCopyWithImpl<$Res>
    extends _$PrayerDataDtoCopyWithImpl<$Res, _$PrayerDataDtoImpl>
    implements _$$PrayerDataDtoImplCopyWith<$Res> {
  __$$PrayerDataDtoImplCopyWithImpl(
      _$PrayerDataDtoImpl _value, $Res Function(_$PrayerDataDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? fajr = freezed,
    Object? dhuhr = freezed,
    Object? asr = freezed,
    Object? maghrib = freezed,
    Object? isha = freezed,
    Object? date = freezed,
    Object? countdownNextPrayer = freezed,
    Object? created = freezed,
  }) {
    return _then(_$PrayerDataDtoImpl(
      fajr: freezed == fajr
          ? _value.fajr
          : fajr // ignore: cast_nullable_to_non_nullable
              as String?,
      dhuhr: freezed == dhuhr
          ? _value.dhuhr
          : dhuhr // ignore: cast_nullable_to_non_nullable
              as String?,
      asr: freezed == asr
          ? _value.asr
          : asr // ignore: cast_nullable_to_non_nullable
              as String?,
      maghrib: freezed == maghrib
          ? _value.maghrib
          : maghrib // ignore: cast_nullable_to_non_nullable
              as String?,
      isha: freezed == isha
          ? _value.isha
          : isha // ignore: cast_nullable_to_non_nullable
              as String?,
      date: freezed == date
          ? _value.date
          : date // ignore: cast_nullable_to_non_nullable
              as String?,
      countdownNextPrayer: freezed == countdownNextPrayer
          ? _value.countdownNextPrayer
          : countdownNextPrayer // ignore: cast_nullable_to_non_nullable
              as String?,
      created: freezed == created
          ? _value.created
          : created // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PrayerDataDtoImpl extends _PrayerDataDto {
  const _$PrayerDataDtoImpl(
      {this.fajr,
      this.dhuhr,
      this.asr,
      this.maghrib,
      this.isha,
      this.date,
      @JsonKey(name: 'countdown_next_prayer') this.countdownNextPrayer,
      this.created})
      : super._();

  factory _$PrayerDataDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerDataDtoImplFromJson(json);

  @override
  final String? fajr;
  @override
  final String? dhuhr;
  @override
  final String? asr;
  @override
  final String? maghrib;
  @override
  final String? isha;
  @override
  final String? date;
  @override
  @JsonKey(name: 'countdown_next_prayer')
  final String? countdownNextPrayer;
  @override
  final String? created;

  @override
  String toString() {
    return 'PrayerDataDto(fajr: $fajr, dhuhr: $dhuhr, asr: $asr, maghrib: $maghrib, isha: $isha, date: $date, countdownNextPrayer: $countdownNextPrayer, created: $created)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerDataDtoImpl &&
            (identical(other.fajr, fajr) || other.fajr == fajr) &&
            (identical(other.dhuhr, dhuhr) || other.dhuhr == dhuhr) &&
            (identical(other.asr, asr) || other.asr == asr) &&
            (identical(other.maghrib, maghrib) || other.maghrib == maghrib) &&
            (identical(other.isha, isha) || other.isha == isha) &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.countdownNextPrayer, countdownNextPrayer) ||
                other.countdownNextPrayer == countdownNextPrayer) &&
            (identical(other.created, created) || other.created == created));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, fajr, dhuhr, asr, maghrib, isha,
      date, countdownNextPrayer, created);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerDataDtoImplCopyWith<_$PrayerDataDtoImpl> get copyWith =>
      __$$PrayerDataDtoImplCopyWithImpl<_$PrayerDataDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerDataDtoImplToJson(
      this,
    );
  }
}

abstract class _PrayerDataDto extends PrayerDataDto {
  const factory _PrayerDataDto(
      {final String? fajr,
      final String? dhuhr,
      final String? asr,
      final String? maghrib,
      final String? isha,
      final String? date,
      @JsonKey(name: 'countdown_next_prayer') final String? countdownNextPrayer,
      final String? created}) = _$PrayerDataDtoImpl;
  const _PrayerDataDto._() : super._();

  factory _PrayerDataDto.fromJson(Map<String, dynamic> json) =
      _$PrayerDataDtoImpl.fromJson;

  @override
  String? get fajr;
  @override
  String? get dhuhr;
  @override
  String? get asr;
  @override
  String? get maghrib;
  @override
  String? get isha;
  @override
  String? get date;
  @override
  @JsonKey(name: 'countdown_next_prayer')
  String? get countdownNextPrayer;
  @override
  String? get created;
  @override
  @JsonKey(ignore: true)
  _$$PrayerDataDtoImplCopyWith<_$PrayerDataDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
