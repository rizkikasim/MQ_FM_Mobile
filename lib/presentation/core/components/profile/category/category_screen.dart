import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/application/podcast/category/create_admin_category_bloc/create_admin_category_bloc.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/create_admin_categories.dart';
import 'package:mq_apps/presentation/core/shared/image_picker/picker_image.dart';
import 'package:mq_apps/presentation/core/shared/form/form_text_field.dart';
import 'package:mq_apps/presentation/core/utils/constant/style_string.dart';
import 'package:mq_apps/presentation/core/utils/constant/dimension_string.dart';
import 'package:mq_apps/presentation/routes/app_router.dart';
import 'package:mq_apps/presentation/routes/app_router_path.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  File? _selectedImage;

  void _onSubmitPressed(BuildContext context) {
    final name = _nameController.text.trim();

    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Nama kategori tidak boleh kosong')),
      );
      return;
    }
    if (_selectedImage == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih gambar kategori terlebih dahulu')),
      );
      return;
    }

    context.read<CreateAdminCategoryBloc>().add(
          CreateAdminCategoryEvent.createCategory(
            name: name,
            imageFile: _selectedImage,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buat Kategori'),
        centerTitle: true,
        backgroundColor: AppColors.loginButton,
      ),
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: BlocConsumer<CreateAdminCategoryBloc, CreateAdminCategoryState>(
        listener: (context, state) async {
          await state.maybeWhen(
            loadSuccess: (CreateAdminCategories data) async {
              await addStringToPreference(
                key: PreferenceConstants.lastCreatedCategory,
                value: data.name ?? '',
              );

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Kategori "${data.name}" berhasil dibuat ✅'),
                  backgroundColor: Colors.green,
                ),
              );

              await Future.delayed(const Duration(milliseconds: 400));
              if (context.mounted) {
                appRouter.router.go(RoutePaths.bottomNavBar);
              }
            },
            loadFailure: (failure) async {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    failure.message ?? 'Gagal membuat kategori ❌',
                  ),
                  backgroundColor: Colors.red,
                ),
              );
            },
            orElse: () async {},
          );
        },
        builder: (context, state) {
          final isLoading = state.maybeWhen(
            loadInProgress: () => true,
            orElse: () => false,
          );

          return SingleChildScrollView(
            padding: EdgeInsets.all(AppDimens.paddingHScreen),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nama Kategori',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textWhite,
                  ),
                ),
                SizedBox(height: 8.h),
                FormTextField(
                  controller: _nameController,
                  hint: 'Masukkan nama kategori',
                  prefixIcon: Icons.category_outlined,
                ),
                SizedBox(height: 24.h),
                Text(
                  'Gambar Kategori',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textWhite,
                  ),
                ),
                SizedBox(height: 16.h),
                Center(
                  child: PickerImage(
                    imageFile: _selectedImage,
                    onImageSelected: (file) {
                      setState(() => _selectedImage = file);
                    },
                    radius: 70,
                  ),
                ),
                SizedBox(height: 32.h),
                SizedBox(
                  width: double.infinity,
                  height: 50.h,
                  child: ElevatedButton(
                    onPressed:
                        isLoading ? null : () => _onSubmitPressed(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.loginButton,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(AppDimens.borderRadiusM),
                      ),
                    ),
                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            'Simpan',
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
