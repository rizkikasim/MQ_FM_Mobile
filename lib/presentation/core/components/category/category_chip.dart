import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mq_apps/application/podcast/category/admin_category_bloc/admin_category_bloc.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/admin_categories.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/admin_category_item.dart';
import 'package:mq_apps/presentation/core/shared/shimmer/category_chip_shimmer.dart';
import 'package:mq_apps/presentation/routes/app_router_path.dart';

class CategoryChipUI extends StatefulWidget {
  const CategoryChipUI({super.key});

  @override
  State<CategoryChipUI> createState() => _CategoryChipUIState();
}

class _CategoryChipUIState extends State<CategoryChipUI> {
  List<AdminCategoryItem> _cachedCategories = [];

  @override
  void initState() {
    super.initState();
    _loadCachedCategories();
    context
        .read<AdminCategoryBloc>()
        .add(const AdminCategoryEvent.getAllCategories());
  }

  Future<void> _loadCachedCategories() async {
    final cached = await getStringFromPreference(
      key: PreferenceConstants.lastCreatedCategory,
    );
    if (cached != null && cached.isNotEmpty) {
      try {
        final List<dynamic> decoded = json.decode(cached);
        setState(() {
          _cachedCategories = decoded
              .map((e) => AdminCategoryItem.fromJson(e))
              .toList();
        });
      } catch (e) {
        debugPrint("⚠️ Gagal decode cache kategori: $e");
      }
    }
  }

  Future<void> _saveCategoriesToCache(List<AdminCategoryItem> categories) async {
    await addStringToPreference(
      key: PreferenceConstants.lastCreatedCategory,
      value: json.encode(categories.map((e) => e.toJson()).toList()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AdminCategoryBloc, AdminCategoryState>(
      listener: (context, state) async {
        await state.maybeWhen(
          loadSuccess: (AdminCategories data) async {
            final items = data.categories ?? [];
            if (items.isNotEmpty) {
              await _saveCategoriesToCache(items);
              if (mounted) {
                setState(() => _cachedCategories = items);
              }
            }
          },
          orElse: () async {},
        );
      },
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          loadInProgress: () => true,
          orElse: () => false,
        );

        if (isLoading && _cachedCategories.isEmpty) {
          return const CategoryChipShimmer();
        }

        final displayCategories = _cachedCategories.isNotEmpty
            ? _cachedCategories
            : state.maybeWhen(
                loadSuccess: (AdminCategories data) => data.categories ?? [],
                orElse: () => [],
              );

        if (displayCategories.isEmpty) {
          return const Center(
            child: Text(
              'Belum ada kategori',
              style: TextStyle(color: Colors.white54),
            ),
          );
        }

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const ClampingScrollPhysics(),
          child: Row(
            children: [
              SizedBox(width: 16.w),
              ...displayCategories.map((category) {
                final name = category.name ?? 'Tanpa Nama';
                return Padding(
                  padding: EdgeInsets.only(right: 8.w),
                  child: _buildCategoryChip(context, category, name),
                );
              }).toList(),
              SizedBox(width: 4.w),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCategoryChip(
      BuildContext context, AdminCategoryItem category, String label) {
    return InkWell(
      onTap: () {
        // ✅ Navigate ke DetailCategoryScreen dengan membawa data
        context.pushNamed(
          'createCategory',
          extra: category,
        );
      },
      borderRadius: BorderRadius.circular(3.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 9.h),
        decoration: BoxDecoration(
          color: const Color(0xFF363434),
          borderRadius: BorderRadius.circular(3.r),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontSize: 13.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
