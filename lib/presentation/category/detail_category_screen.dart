import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/application/podcast/category/admin_category_bloc/admin_category_bloc.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/admin_categories.dart';
import 'package:mq_apps/infrastructure/entities/podcast/category/admin_category_item.dart';
import 'package:mq_apps/presentation/core/shared/shimmer/category_chip_shimmer.dart';

const _baseUrl = 'https://angella-nevoid-becalmingly.ngrok-free.dev';

class DetailCategoryScreen extends StatefulWidget {
  final AdminCategoryItem? category;

  const DetailCategoryScreen({super.key, this.category});

  @override
  State<DetailCategoryScreen> createState() => _DetailCategoryScreenState();
}

class _DetailCategoryScreenState extends State<DetailCategoryScreen> {
  AdminCategoryItem? _cachedCategory;

  @override
  void initState() {
    super.initState();
    _loadCachedCategory();
    context
        .read<AdminCategoryBloc>()
        .add(const AdminCategoryEvent.getAllCategories());
  }

  Future<void> _loadCachedCategory() async {
    final cached = await getStringFromPreference(
      key: PreferenceConstants.lastCreatedCategory,
    );
    if (cached != null && cached.isNotEmpty) {
      try {
        final decoded = json.decode(cached);
        if (decoded is Map<String, dynamic>) {
          setState(() {
            _cachedCategory = AdminCategoryItem.fromJson(decoded);
          });
        } else if (decoded is List && decoded.isNotEmpty) {
          setState(() {
            _cachedCategory = AdminCategoryItem.fromJson(
                Map<String, dynamic>.from(decoded.first));
          });
        }
      } catch (e) {
        debugPrint("⚠️ Gagal decode cache kategori: $e");
      }
    }
  }

  Future<void> _saveCategoryToCache(AdminCategoryItem category) async {
    await addStringToPreference(
      key: PreferenceConstants.lastCreatedCategory,
      value: json.encode(category.toJson()),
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
              final match = items.firstWhere(
                (e) =>
                    e.categoryId == widget.category?.categoryId &&
                    e.categoryId != null,
                orElse: () => widget.category ?? items.first,
              );
              await _saveCategoryToCache(match);
              if (mounted) {
                setState(() => _cachedCategory = match);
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

        if (isLoading && _cachedCategory == null) {
          return const CategoryChipShimmer();
        }

        final category = _cachedCategory ??
            state.maybeWhen(
              loadSuccess: (AdminCategories data) {
                final items = data.categories ?? [];
                return items.firstWhere(
                  (e) =>
                      e.categoryId == widget.category?.categoryId &&
                      e.categoryId != null,
                  orElse: () => widget.category ?? AdminCategoryItem(),
                );
              },
              orElse: () => widget.category ?? AdminCategoryItem(),
            );

        final name = category?.name ?? 'Kategori Tidak Diketahui';
        final imageUrl = _buildFullImageUrl(category?.image);

        return Scaffold(
          backgroundColor: const Color(0xFF101010),
          appBar: AppBar(
            backgroundColor: const Color(0xFF101010),
            elevation: 0,
            title: Text(
              name,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
            centerTitle: true,
          ),
          body: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (imageUrl != null && imageUrl.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12.r),
                    child: Image.network(
                      imageUrl,
                      width: double.infinity,
                      height: 200.h,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        height: 200.h,
                        alignment: Alignment.center,
                        color: Colors.grey.shade800,
                        child: const Icon(Icons.broken_image,
                            color: Colors.white30),
                      ),
                    ),
                  )
                else
                  Container(
                    width: double.infinity,
                    height: 200.h,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade800,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: const Icon(
                      Icons.image_not_supported,
                      color: Colors.white30,
                      size: 48,
                    ),
                  ),
                SizedBox(height: 20.h),
                Text(
                  name,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22.sp,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 8.h),
                Text(
                  'Kategori ini berisi konten seputar "$name"',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14.sp,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 32.h),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade900,
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: const Center(
                    child: Text(
                      'Konten kategori akan muncul di sini',
                      style: TextStyle(color: Colors.white38),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  static String? _buildFullImageUrl(String? imageUrl) {
    if (imageUrl == null || imageUrl.isEmpty) return null;
    if (imageUrl.startsWith('http')) return imageUrl;
    final separator = imageUrl.startsWith('/') ? '' : '/';
    return '$_baseUrl$separator$imageUrl';
  }
}
