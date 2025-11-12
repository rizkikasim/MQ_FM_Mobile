import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_theme.freezed.dart';
part 'profile_theme.g.dart';

@freezed
class ProfileTheme with _$ProfileTheme {
  factory ProfileTheme({
    String? initial,
    @JsonKey(name: 'primary_color') String? primaryColor,
    @JsonKey(name: 'background_top') String? backgroundTop,
    @JsonKey(name: 'background_down') String? backgroundDown,
    @JsonKey(name: 'text_color') String? textColor,
  }) = _ProfileTheme;

  factory ProfileTheme.fromJson(Map<String, dynamic> json) =>
      _$ProfileThemeFromJson(json);
}
