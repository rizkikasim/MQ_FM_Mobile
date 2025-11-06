import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_admin_category_request.freezed.dart';
part 'create_admin_category_request.g.dart';

@freezed
class CreateAdminCategoryRequest with _$CreateAdminCategoryRequest {
  const CreateAdminCategoryRequest._();

  const factory CreateAdminCategoryRequest({
    required String name,
  }) = _CreateAdminCategoryRequest;

  /// Parsing dari JSON (kalau perlu reconstruct dari storage)
  factory CreateAdminCategoryRequest.fromJson(Map<String, dynamic> json) =>
      _$CreateAdminCategoryRequestFromJson(json);

  /// Ubah object ke Map untuk request body Dio
  Map<String, dynamic> toBody() => toJson();
}
