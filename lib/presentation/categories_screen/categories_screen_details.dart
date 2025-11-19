import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:mq_apps/application/auth/user/auth_bloc/auth_bloc.dart';
import 'package:mq_apps/application/podcast/category/category_by_id_bloc/category_by_id_bloc.dart';
import 'package:mq_apps/locator.dart';
import 'package:mq_apps/presentation/categories_screen/part/_category_header_section.dart';
import 'package:mq_apps/presentation/categories_screen/part/_category_horizontal_list.dart';
import 'package:mq_apps/presentation/categories_screen/part/_category_user_profile.dart';
import 'package:mq_apps/depedencies.dart';

class CategoriesScreenDetails extends StatelessWidget {
  final String categoryName;
  final int categoryId;

  const CategoriesScreenDetails({
    super.key,
    required this.categoryName,
    required this.categoryId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          locator<CategoryByIdBloc>()
            ..add(CategoryByIdEvent.fetchById(categoryId)),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: BlocBuilder<CategoryByIdBloc, CategoryByIdState>(
          builder: (context, state) {
            return state.when(
              initial: () => const Center(child: CircularProgressIndicator()),
              loadInProgress: () => const Center(child: CircularProgressIndicator()),
              loadFailure: (failure) => Center(
                child: Text(
                  failure.message ?? 'Terjadi kesalahan',
                  style: const TextStyle(color: Colors.redAccent),
                ),
              ),
              loadSuccess: (category) {
                final categoryData = category.data?.isNotEmpty == true
                    ? category.data!.first
                    : null;

                final imageUrl =
                    categoryData?.image != null && categoryData!.image!.isNotEmpty
                        ? 'https://angella-nevoid-becalmingly.ngrok-free.dev/storage/categories/${categoryData.image}'
                        : 'https://picsum.photos/800/600';

                final name = categoryData?.name ?? categoryName;

                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CategoryHeaderSection(
                        categoryName: name,
                        description: categoryData?.description ?? '',
                        imageUrl: imageUrl,
                        onBack: () => Navigator.pop(context),
                      ),
                      SizedBox(height: 16.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CategoryUserProfile(categoryId: categoryId),
                            SizedBox(height: 24.h),
                            Container(
                              width: double.infinity,
                              height: 180.h,
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E1E1E),
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.music_note_rounded,
                                  color: Colors.white24,
                                  size: 50,
                                ),
                              ),
                            ),
                            SizedBox(height: 24.h),
                            BlocBuilder<AuthBloc, AuthState>(
                              builder: (context, state) {
                                String titleText = "Khusus Buat Kamu";

                                state.maybeWhen(
                                  loadSuccess: (user) {
                                    final username = user.data?.username;
                                    if (username != null && username.isNotEmpty) {
                                      titleText = "Khusus Buat $username";
                                    }
                                  },
                                  orElse: () {},
                                );

                                return Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      titleText,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16.sp,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      "Lihat semua",
                                      style: TextStyle(
                                        color: Colors.grey,
                                        fontSize: 12.sp,
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                            SizedBox(height: 16.h),
                          ],
                        ),
                      ),
                      CategoryHorizontalList(categoryId: categoryId),
                      SizedBox(height: 30.h),
                    ],
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
