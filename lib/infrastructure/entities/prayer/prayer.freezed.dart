// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prayer.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Prayer _$PrayerFromJson(Map<String, dynamic> json) {
  return _Prayer.fromJson(json);
}

/// @nodoc
mixin _$Prayer {
  String? get message => throw _privateConstructorUsedError;
  PrayerData? get data => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PrayerCopyWith<Prayer> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerCopyWith<$Res> {
  factory $PrayerCopyWith(Prayer value, $Res Function(Prayer) then) =
      _$PrayerCopyWithImpl<$Res, Prayer>;
  @useResult
  $Res call({String? message, PrayerData? data});

  $PrayerDataCopyWith<$Res>? get data;
}

/// @nodoc
class _$PrayerCopyWithImpl<$Res, $Val extends Prayer>
    implements $PrayerCopyWith<$Res> {
  _$PrayerCopyWithImpl(this._value, this._then);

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
              as PrayerData?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $PrayerDataCopyWith<$Res>? get data {
    if (_value.data == null) {
      return null;
    }

    return $PrayerDataCopyWith<$Res>(_value.data!, (value) {
      return _then(_value.copyWith(data: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PrayerImplCopyWith<$Res> implements $PrayerCopyWith<$Res> {
  factory _$$PrayerImplCopyWith(
          _$PrayerImpl value, $Res Function(_$PrayerImpl) then) =
      __$$PrayerImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String? message, PrayerData? data});

  @override
  $PrayerDataCopyWith<$Res>? get data;
}

/// @nodoc
class __$$PrayerImplCopyWithImpl<$Res>
    extends _$PrayerCopyWithImpl<$Res, _$PrayerImpl>
    implements _$$PrayerImplCopyWith<$Res> {
  __$$PrayerImplCopyWithImpl(
      _$PrayerImpl _value, $Res Function(_$PrayerImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? message = freezed,
    Object? data = freezed,
  }) {
    return _then(_$PrayerImpl(
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value.data
          : data // ignore: cast_nullable_to_non_nullable
              as PrayerData?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PrayerImpl implements _Prayer {
  _$PrayerImpl({this.message, this.data});

  factory _$PrayerImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerImplFromJson(json);

  @override
  final String? message;
  @override
  final PrayerData? data;

  @override
  String toString() {
    return 'Prayer(message: $message, data: $data)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerImpl &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.data, data) || other.data == data));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, message, data);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PrayerImplCopyWith<_$PrayerImpl> get copyWith =>
      __$$PrayerImplCopyWithImpl<_$PrayerImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerImplToJson(
      this,
    );
  }
}

abstract class _Prayer implements Prayer {
  factory _Prayer({final String? message, final PrayerData? data}) =
      _$PrayerImpl;

  factory _Prayer.fromJson(Map<String, dynamic> json) = _$PrayerImpl.fromJson;

  @override
  String? get message;
  @override
  PrayerData? get data;
  @override
  @JsonKey(ignore: true)
  _$$PrayerImplCopyWith<_$PrayerImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PrayerData _$PrayerDataFromJson(Map<String, dynamic> json) {
  return _PrayerData.fromJson(json);
}

/// @nodoc
mixin _$PrayerData {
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
  $PrayerDataCopyWith<PrayerData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrayerDataCopyWith<$Res> {
  factory $PrayerDataCopyWith(
          PrayerData value, $Res Function(PrayerData) then) =
      _$PrayerDataCopyWithImpl<$Res, PrayerData>;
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
class _$PrayerDataCopyWithImpl<$Res, $Val extends PrayerData>
    implements $PrayerDataCopyWith<$Res> {
  _$PrayerDataCopyWithImpl(this._value, this._then);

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
abstract class _$$PrayerDataImplCopyWith<$Res>
    implements $PrayerDataCopyWith<$Res> {
  factory _$$PrayerDataImplCopyWith(
          _$PrayerDataImpl value, $Res Function(_$PrayerDataImpl) then) =
      __$$PrayerDataImplCopyWithImpl<$Res>;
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
class __$$PrayerDataImplCopyWithImpl<$Res>
    extends _$PrayerDataCopyWithImpl<$Res, _$PrayerDataImpl>
    implements _$$PrayerDataImplCopyWith<$Res> {
  __$$PrayerDataImplCopyWithImpl(
      _$PrayerDataImpl _value, $Res Function(_$PrayerDataImpl) _then)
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
    return _then(_$PrayerDataImpl(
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
class _$PrayerDataImpl implements _PrayerData {
  _$PrayerDataImpl(
      {this.fajr,
      this.dhuhr,
      this.asr,
      this.maghrib,
      this.isha,
      this.date,
      @JsonKey(name: 'countdown_next_prayer') this.countdownNextPrayer,
      this.created});

  factory _$PrayerDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrayerDataImplFromJson(json);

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
    return 'PrayerData(fajr: $fajr, dhuhr: $dhuhr, asr: $asr, maghrib: $maghrib, isha: $isha, date: $date, countdownNextPrayer: $countdownNextPrayer, created: $created)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrayerDataImpl &&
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
  _$$PrayerDataImplCopyWith<_$PrayerDataImpl> get copyWith =>
      __$$PrayerDataImplCopyWithImpl<_$PrayerDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrayerDataImplToJson(
      this,
    );
  }
}

abstract class _PrayerData implements PrayerData {
  factory _PrayerData(
      {final String? fajr,
      final String? dhuhr,
      final String? asr,
      final String? maghrib,
      final String? isha,
      final String? date,
      @JsonKey(name: 'countdown_next_prayer') final String? countdownNextPrayer,
      final String? created}) = _$PrayerDataImpl;

  factory _PrayerData.fromJson(Map<String, dynamic> json) =
      _$PrayerDataImpl.fromJson;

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
  _$$PrayerDataImplCopyWith<_$PrayerDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
