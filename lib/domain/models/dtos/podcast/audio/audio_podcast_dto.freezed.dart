// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_podcast_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserAudioPodcastDto _$UserAudioPodcastDtoFromJson(Map<String, dynamic> json) {
  return _UserAudioPodcastDto.fromJson(json);
}

/// @nodoc
mixin _$UserAudioPodcastDto {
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
  $UserAudioPodcastDtoCopyWith<UserAudioPodcastDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserAudioPodcastDtoCopyWith<$Res> {
  factory $UserAudioPodcastDtoCopyWith(
          UserAudioPodcastDto value, $Res Function(UserAudioPodcastDto) then) =
      _$UserAudioPodcastDtoCopyWithImpl<$Res, UserAudioPodcastDto>;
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
class _$UserAudioPodcastDtoCopyWithImpl<$Res, $Val extends UserAudioPodcastDto>
    implements $UserAudioPodcastDtoCopyWith<$Res> {
  _$UserAudioPodcastDtoCopyWithImpl(this._value, this._then);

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
abstract class _$$UserAudioPodcastDtoImplCopyWith<$Res>
    implements $UserAudioPodcastDtoCopyWith<$Res> {
  factory _$$UserAudioPodcastDtoImplCopyWith(_$UserAudioPodcastDtoImpl value,
          $Res Function(_$UserAudioPodcastDtoImpl) then) =
      __$$UserAudioPodcastDtoImplCopyWithImpl<$Res>;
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
class __$$UserAudioPodcastDtoImplCopyWithImpl<$Res>
    extends _$UserAudioPodcastDtoCopyWithImpl<$Res, _$UserAudioPodcastDtoImpl>
    implements _$$UserAudioPodcastDtoImplCopyWith<$Res> {
  __$$UserAudioPodcastDtoImplCopyWithImpl(_$UserAudioPodcastDtoImpl _value,
      $Res Function(_$UserAudioPodcastDtoImpl) _then)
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
    return _then(_$UserAudioPodcastDtoImpl(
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
class _$UserAudioPodcastDtoImpl extends _UserAudioPodcastDto {
  const _$UserAudioPodcastDtoImpl(
      {this.status,
      this.message,
      this.data,
      this.timestamp,
      @JsonKey(name: 'admin_id') this.adminId,
      @JsonKey(name: 'trace_id') this.traceId})
      : super._();

  factory _$UserAudioPodcastDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserAudioPodcastDtoImplFromJson(json);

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
    return 'UserAudioPodcastDto(status: $status, message: $message, data: $data, timestamp: $timestamp, adminId: $adminId, traceId: $traceId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserAudioPodcastDtoImpl &&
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
  _$$UserAudioPodcastDtoImplCopyWith<_$UserAudioPodcastDtoImpl> get copyWith =>
      __$$UserAudioPodcastDtoImplCopyWithImpl<_$UserAudioPodcastDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserAudioPodcastDtoImplToJson(
      this,
    );
  }
}

abstract class _UserAudioPodcastDto extends UserAudioPodcastDto {
  const factory _UserAudioPodcastDto(
          {final int? status,
          final String? message,
          final dynamic data,
          final String? timestamp,
          @JsonKey(name: 'admin_id') final int? adminId,
          @JsonKey(name: 'trace_id') final String? traceId}) =
      _$UserAudioPodcastDtoImpl;
  const _UserAudioPodcastDto._() : super._();

  factory _UserAudioPodcastDto.fromJson(Map<String, dynamic> json) =
      _$UserAudioPodcastDtoImpl.fromJson;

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
  _$$UserAudioPodcastDtoImplCopyWith<_$UserAudioPodcastDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AudioDataDto _$AudioDataDtoFromJson(Map<String, dynamic> json) {
  return _AudioDataDto.fromJson(json);
}

/// @nodoc
mixin _$AudioDataDto {
  int? get id => throw _privateConstructorUsedError;
  String? get title => throw _privateConstructorUsedError;
  String? get description => throw _privateConstructorUsedError;
  @JsonKey(name: 'audio_url')
  String? get audioUrl => throw _privateConstructorUsedError;
  int? get duration => throw _privateConstructorUsedError;
  @JsonKey(name: 'duration_formatted')
  String? get durationFormatted => throw _privateConstructorUsedError;
  @JsonKey(name: 'category_id')
  int? get categoryId => throw _privateConstructorUsedError;
  String? get thumbnail => throw _privateConstructorUsedError;
  @JsonKey(name: 'created_at')
  String? get createdAt => throw _privateConstructorUsedError;
  @JsonKey(name: 'updated_at')
  String? get updatedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $AudioDataDtoCopyWith<AudioDataDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AudioDataDtoCopyWith<$Res> {
  factory $AudioDataDtoCopyWith(
          AudioDataDto value, $Res Function(AudioDataDto) then) =
      _$AudioDataDtoCopyWithImpl<$Res, AudioDataDto>;
  @useResult
  $Res call(
      {int? id,
      String? title,
      String? description,
      @JsonKey(name: 'audio_url') String? audioUrl,
      int? duration,
      @JsonKey(name: 'duration_formatted') String? durationFormatted,
      @JsonKey(name: 'category_id') int? categoryId,
      String? thumbnail,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt});
}

/// @nodoc
class _$AudioDataDtoCopyWithImpl<$Res, $Val extends AudioDataDto>
    implements $AudioDataDtoCopyWith<$Res> {
  _$AudioDataDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? audioUrl = freezed,
    Object? duration = freezed,
    Object? durationFormatted = freezed,
    Object? categoryId = freezed,
    Object? thumbnail = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      audioUrl: freezed == audioUrl
          ? _value.audioUrl
          : audioUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      duration: freezed == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int?,
      durationFormatted: freezed == durationFormatted
          ? _value.durationFormatted
          : durationFormatted // ignore: cast_nullable_to_non_nullable
              as String?,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      thumbnail: freezed == thumbnail
          ? _value.thumbnail
          : thumbnail // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$AudioDataDtoImplCopyWith<$Res>
    implements $AudioDataDtoCopyWith<$Res> {
  factory _$$AudioDataDtoImplCopyWith(
          _$AudioDataDtoImpl value, $Res Function(_$AudioDataDtoImpl) then) =
      __$$AudioDataDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? id,
      String? title,
      String? description,
      @JsonKey(name: 'audio_url') String? audioUrl,
      int? duration,
      @JsonKey(name: 'duration_formatted') String? durationFormatted,
      @JsonKey(name: 'category_id') int? categoryId,
      String? thumbnail,
      @JsonKey(name: 'created_at') String? createdAt,
      @JsonKey(name: 'updated_at') String? updatedAt});
}

/// @nodoc
class __$$AudioDataDtoImplCopyWithImpl<$Res>
    extends _$AudioDataDtoCopyWithImpl<$Res, _$AudioDataDtoImpl>
    implements _$$AudioDataDtoImplCopyWith<$Res> {
  __$$AudioDataDtoImplCopyWithImpl(
      _$AudioDataDtoImpl _value, $Res Function(_$AudioDataDtoImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? title = freezed,
    Object? description = freezed,
    Object? audioUrl = freezed,
    Object? duration = freezed,
    Object? durationFormatted = freezed,
    Object? categoryId = freezed,
    Object? thumbnail = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
  }) {
    return _then(_$AudioDataDtoImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      description: freezed == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String?,
      audioUrl: freezed == audioUrl
          ? _value.audioUrl
          : audioUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      duration: freezed == duration
          ? _value.duration
          : duration // ignore: cast_nullable_to_non_nullable
              as int?,
      durationFormatted: freezed == durationFormatted
          ? _value.durationFormatted
          : durationFormatted // ignore: cast_nullable_to_non_nullable
              as String?,
      categoryId: freezed == categoryId
          ? _value.categoryId
          : categoryId // ignore: cast_nullable_to_non_nullable
              as int?,
      thumbnail: freezed == thumbnail
          ? _value.thumbnail
          : thumbnail // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as String?,
      updatedAt: freezed == updatedAt
          ? _value.updatedAt
          : updatedAt // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$AudioDataDtoImpl extends _AudioDataDto {
  const _$AudioDataDtoImpl(
      {this.id,
      this.title,
      this.description,
      @JsonKey(name: 'audio_url') this.audioUrl,
      this.duration,
      @JsonKey(name: 'duration_formatted') this.durationFormatted,
      @JsonKey(name: 'category_id') this.categoryId,
      this.thumbnail,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt})
      : super._();

  factory _$AudioDataDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$AudioDataDtoImplFromJson(json);

  @override
  final int? id;
  @override
  final String? title;
  @override
  final String? description;
  @override
  @JsonKey(name: 'audio_url')
  final String? audioUrl;
  @override
  final int? duration;
  @override
  @JsonKey(name: 'duration_formatted')
  final String? durationFormatted;
  @override
  @JsonKey(name: 'category_id')
  final int? categoryId;
  @override
  final String? thumbnail;
  @override
  @JsonKey(name: 'created_at')
  final String? createdAt;
  @override
  @JsonKey(name: 'updated_at')
  final String? updatedAt;

  @override
  String toString() {
    return 'AudioDataDto(id: $id, title: $title, description: $description, audioUrl: $audioUrl, duration: $duration, durationFormatted: $durationFormatted, categoryId: $categoryId, thumbnail: $thumbnail, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AudioDataDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.audioUrl, audioUrl) ||
                other.audioUrl == audioUrl) &&
            (identical(other.duration, duration) ||
                other.duration == duration) &&
            (identical(other.durationFormatted, durationFormatted) ||
                other.durationFormatted == durationFormatted) &&
            (identical(other.categoryId, categoryId) ||
                other.categoryId == categoryId) &&
            (identical(other.thumbnail, thumbnail) ||
                other.thumbnail == thumbnail) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.updatedAt, updatedAt) ||
                other.updatedAt == updatedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, description, audioUrl,
      duration, durationFormatted, categoryId, thumbnail, createdAt, updatedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$AudioDataDtoImplCopyWith<_$AudioDataDtoImpl> get copyWith =>
      __$$AudioDataDtoImplCopyWithImpl<_$AudioDataDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AudioDataDtoImplToJson(
      this,
    );
  }
}

abstract class _AudioDataDto extends AudioDataDto {
  const factory _AudioDataDto(
          {final int? id,
          final String? title,
          final String? description,
          @JsonKey(name: 'audio_url') final String? audioUrl,
          final int? duration,
          @JsonKey(name: 'duration_formatted') final String? durationFormatted,
          @JsonKey(name: 'category_id') final int? categoryId,
          final String? thumbnail,
          @JsonKey(name: 'created_at') final String? createdAt,
          @JsonKey(name: 'updated_at') final String? updatedAt}) =
      _$AudioDataDtoImpl;
  const _AudioDataDto._() : super._();

  factory _AudioDataDto.fromJson(Map<String, dynamic> json) =
      _$AudioDataDtoImpl.fromJson;

  @override
  int? get id;
  @override
  String? get title;
  @override
  String? get description;
  @override
  @JsonKey(name: 'audio_url')
  String? get audioUrl;
  @override
  int? get duration;
  @override
  @JsonKey(name: 'duration_formatted')
  String? get durationFormatted;
  @override
  @JsonKey(name: 'category_id')
  int? get categoryId;
  @override
  String? get thumbnail;
  @override
  @JsonKey(name: 'created_at')
  String? get createdAt;
  @override
  @JsonKey(name: 'updated_at')
  String? get updatedAt;
  @override
  @JsonKey(ignore: true)
  _$$AudioDataDtoImplCopyWith<_$AudioDataDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
