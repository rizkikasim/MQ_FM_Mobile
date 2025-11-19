// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_podcast.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

UserAudioPodcast _$UserAudioPodcastFromJson(Map<String, dynamic> json) {
  return _UserAudioPodcast.fromJson(json);
}

/// @nodoc
mixin _$UserAudioPodcast {
  int? get status => throw _privateConstructorUsedError;
  String? get message => throw _privateConstructorUsedError;
  List<AudioData>? get data => throw _privateConstructorUsedError;
  String? get timestamp => throw _privateConstructorUsedError;
  @JsonKey(name: 'trace_id')
  String? get traceId =>
      throw _privateConstructorUsedError; // 🔥 KHUSUS TAMBAHAN UNTUK ADMIN RESPONSE
  @JsonKey(name: 'admin_id')
  int? get adminId => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $UserAudioPodcastCopyWith<UserAudioPodcast> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UserAudioPodcastCopyWith<$Res> {
  factory $UserAudioPodcastCopyWith(
          UserAudioPodcast value, $Res Function(UserAudioPodcast) then) =
      _$UserAudioPodcastCopyWithImpl<$Res, UserAudioPodcast>;
  @useResult
  $Res call(
      {int? status,
      String? message,
      List<AudioData>? data,
      String? timestamp,
      @JsonKey(name: 'trace_id') String? traceId,
      @JsonKey(name: 'admin_id') int? adminId});
}

/// @nodoc
class _$UserAudioPodcastCopyWithImpl<$Res, $Val extends UserAudioPodcast>
    implements $UserAudioPodcastCopyWith<$Res> {
  _$UserAudioPodcastCopyWithImpl(this._value, this._then);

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
    Object? traceId = freezed,
    Object? adminId = freezed,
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
              as List<AudioData>?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String?,
      traceId: freezed == traceId
          ? _value.traceId
          : traceId // ignore: cast_nullable_to_non_nullable
              as String?,
      adminId: freezed == adminId
          ? _value.adminId
          : adminId // ignore: cast_nullable_to_non_nullable
              as int?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$UserAudioPodcastImplCopyWith<$Res>
    implements $UserAudioPodcastCopyWith<$Res> {
  factory _$$UserAudioPodcastImplCopyWith(_$UserAudioPodcastImpl value,
          $Res Function(_$UserAudioPodcastImpl) then) =
      __$$UserAudioPodcastImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? status,
      String? message,
      List<AudioData>? data,
      String? timestamp,
      @JsonKey(name: 'trace_id') String? traceId,
      @JsonKey(name: 'admin_id') int? adminId});
}

/// @nodoc
class __$$UserAudioPodcastImplCopyWithImpl<$Res>
    extends _$UserAudioPodcastCopyWithImpl<$Res, _$UserAudioPodcastImpl>
    implements _$$UserAudioPodcastImplCopyWith<$Res> {
  __$$UserAudioPodcastImplCopyWithImpl(_$UserAudioPodcastImpl _value,
      $Res Function(_$UserAudioPodcastImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = freezed,
    Object? message = freezed,
    Object? data = freezed,
    Object? timestamp = freezed,
    Object? traceId = freezed,
    Object? adminId = freezed,
  }) {
    return _then(_$UserAudioPodcastImpl(
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as int?,
      message: freezed == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String?,
      data: freezed == data
          ? _value._data
          : data // ignore: cast_nullable_to_non_nullable
              as List<AudioData>?,
      timestamp: freezed == timestamp
          ? _value.timestamp
          : timestamp // ignore: cast_nullable_to_non_nullable
              as String?,
      traceId: freezed == traceId
          ? _value.traceId
          : traceId // ignore: cast_nullable_to_non_nullable
              as String?,
      adminId: freezed == adminId
          ? _value.adminId
          : adminId // ignore: cast_nullable_to_non_nullable
              as int?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$UserAudioPodcastImpl implements _UserAudioPodcast {
  _$UserAudioPodcastImpl(
      {this.status,
      this.message,
      final List<AudioData>? data,
      this.timestamp,
      @JsonKey(name: 'trace_id') this.traceId,
      @JsonKey(name: 'admin_id') this.adminId})
      : _data = data;

  factory _$UserAudioPodcastImpl.fromJson(Map<String, dynamic> json) =>
      _$$UserAudioPodcastImplFromJson(json);

  @override
  final int? status;
  @override
  final String? message;
  final List<AudioData>? _data;
  @override
  List<AudioData>? get data {
    final value = _data;
    if (value == null) return null;
    if (_data is EqualUnmodifiableListView) return _data;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? timestamp;
  @override
  @JsonKey(name: 'trace_id')
  final String? traceId;
// 🔥 KHUSUS TAMBAHAN UNTUK ADMIN RESPONSE
  @override
  @JsonKey(name: 'admin_id')
  final int? adminId;

  @override
  String toString() {
    return 'UserAudioPodcast(status: $status, message: $message, data: $data, timestamp: $timestamp, traceId: $traceId, adminId: $adminId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UserAudioPodcastImpl &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.message, message) || other.message == message) &&
            const DeepCollectionEquality().equals(other._data, _data) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.traceId, traceId) || other.traceId == traceId) &&
            (identical(other.adminId, adminId) || other.adminId == adminId));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, status, message,
      const DeepCollectionEquality().hash(_data), timestamp, traceId, adminId);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$UserAudioPodcastImplCopyWith<_$UserAudioPodcastImpl> get copyWith =>
      __$$UserAudioPodcastImplCopyWithImpl<_$UserAudioPodcastImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UserAudioPodcastImplToJson(
      this,
    );
  }
}

abstract class _UserAudioPodcast implements UserAudioPodcast {
  factory _UserAudioPodcast(
      {final int? status,
      final String? message,
      final List<AudioData>? data,
      final String? timestamp,
      @JsonKey(name: 'trace_id') final String? traceId,
      @JsonKey(name: 'admin_id') final int? adminId}) = _$UserAudioPodcastImpl;

  factory _UserAudioPodcast.fromJson(Map<String, dynamic> json) =
      _$UserAudioPodcastImpl.fromJson;

  @override
  int? get status;
  @override
  String? get message;
  @override
  List<AudioData>? get data;
  @override
  String? get timestamp;
  @override
  @JsonKey(name: 'trace_id')
  String? get traceId;
  @override // 🔥 KHUSUS TAMBAHAN UNTUK ADMIN RESPONSE
  @JsonKey(name: 'admin_id')
  int? get adminId;
  @override
  @JsonKey(ignore: true)
  _$$UserAudioPodcastImplCopyWith<_$UserAudioPodcastImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

AudioData _$AudioDataFromJson(Map<String, dynamic> json) {
  return _AudioData.fromJson(json);
}

/// @nodoc
mixin _$AudioData {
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
  $AudioDataCopyWith<AudioData> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AudioDataCopyWith<$Res> {
  factory $AudioDataCopyWith(AudioData value, $Res Function(AudioData) then) =
      _$AudioDataCopyWithImpl<$Res, AudioData>;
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
class _$AudioDataCopyWithImpl<$Res, $Val extends AudioData>
    implements $AudioDataCopyWith<$Res> {
  _$AudioDataCopyWithImpl(this._value, this._then);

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
abstract class _$$AudioDataImplCopyWith<$Res>
    implements $AudioDataCopyWith<$Res> {
  factory _$$AudioDataImplCopyWith(
          _$AudioDataImpl value, $Res Function(_$AudioDataImpl) then) =
      __$$AudioDataImplCopyWithImpl<$Res>;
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
class __$$AudioDataImplCopyWithImpl<$Res>
    extends _$AudioDataCopyWithImpl<$Res, _$AudioDataImpl>
    implements _$$AudioDataImplCopyWith<$Res> {
  __$$AudioDataImplCopyWithImpl(
      _$AudioDataImpl _value, $Res Function(_$AudioDataImpl) _then)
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
    return _then(_$AudioDataImpl(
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
class _$AudioDataImpl implements _AudioData {
  _$AudioDataImpl(
      {this.id,
      this.title,
      this.description,
      @JsonKey(name: 'audio_url') this.audioUrl,
      this.duration,
      @JsonKey(name: 'duration_formatted') this.durationFormatted,
      @JsonKey(name: 'category_id') this.categoryId,
      this.thumbnail,
      @JsonKey(name: 'created_at') this.createdAt,
      @JsonKey(name: 'updated_at') this.updatedAt});

  factory _$AudioDataImpl.fromJson(Map<String, dynamic> json) =>
      _$$AudioDataImplFromJson(json);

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
    return 'AudioData(id: $id, title: $title, description: $description, audioUrl: $audioUrl, duration: $duration, durationFormatted: $durationFormatted, categoryId: $categoryId, thumbnail: $thumbnail, createdAt: $createdAt, updatedAt: $updatedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AudioDataImpl &&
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
  _$$AudioDataImplCopyWith<_$AudioDataImpl> get copyWith =>
      __$$AudioDataImplCopyWithImpl<_$AudioDataImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AudioDataImplToJson(
      this,
    );
  }
}

abstract class _AudioData implements AudioData {
  factory _AudioData(
      {final int? id,
      final String? title,
      final String? description,
      @JsonKey(name: 'audio_url') final String? audioUrl,
      final int? duration,
      @JsonKey(name: 'duration_formatted') final String? durationFormatted,
      @JsonKey(name: 'category_id') final int? categoryId,
      final String? thumbnail,
      @JsonKey(name: 'created_at') final String? createdAt,
      @JsonKey(name: 'updated_at') final String? updatedAt}) = _$AudioDataImpl;

  factory _AudioData.fromJson(Map<String, dynamic> json) =
      _$AudioDataImpl.fromJson;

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
  _$$AudioDataImplCopyWith<_$AudioDataImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
