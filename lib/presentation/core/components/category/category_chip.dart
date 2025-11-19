import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mq_apps/application/podcast/category/category_bloc/category_bloc.dart';

class CategoryChipList extends StatefulWidget {
  final Function(String label)? onSelected;

  const CategoryChipList({
    super.key,
    this.onSelected,
  });

  @override
  State<CategoryChipList> createState() => _CategoryChipListState();
}

class _CategoryChipListState extends State<CategoryChipList>
    with AutomaticKeepAliveClientMixin {
  String? _selectedLabel;
  bool _isFetched = false;

  @override
  void initState() {
    super.initState();
    // 🔹 Pastikan hanya fetch sekali saja
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_isFetched) {
        context.read<CategoryBloc>().add(const CategoryEvent.fetchAll());
        _isFetched = true;
      }
    });
  }

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context); // penting buat AutomaticKeepAlive jalan
    const Color chipBg = Color(0xFF1C1C1C);

    return Padding(
      padding: EdgeInsets.only(top: 4.h),
      child: SizedBox(
        height: 36.h,
        child: BlocBuilder<CategoryBloc, CategoryState>(
          builder: (context, state) {
            return state.maybeWhen(
              // 🔹 Loading skeleton
              loadInProgress: () => ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemCount: 4,
                separatorBuilder: (_, __) => SizedBox(width: 8.w),
                itemBuilder: (_, __) => Container(
                  width: 90.w,
                  decoration: BoxDecoration(
                    color: Colors.white12,
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                ),
              ),

              // 🔹 Success
              loadSuccess: (categories) {
                final items = categories.data ?? [];

                if (items.isEmpty) {
                  return Center(
                    child: Text(
                      'Tidak ada kategori',
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 12.sp,
                      ),
                    ),
                  );
                }

                return ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => SizedBox(width: 8.w),
                  itemBuilder: (context, index) {
                    final category = items[index];
                    final label = category.name ?? '-';
                    final isSelected = _selectedLabel == label;

                    return GestureDetector(
                      onTap: () {
                        setState(() => _selectedLabel = label);
                        widget.onSelected?.call(label);

                        // 🔥 Navigasi ke halaman detail kategori
                        context.pushNamed(
                          'categoryDetails',
                          extra: {
                            'categoryName': label,
                            'categoryId': category.id ?? 0,
                          },
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 14.w,
                          vertical: 7.h,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.white : chipBg,
                          borderRadius: BorderRadius.circular(6.r),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          label,
                          style: TextStyle(
                            color: isSelected ? Colors.black : Colors.white,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                            height: 1.1,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },

              // 🔹 Failure
              loadFailure: (failure) => Center(
                child: Text(
                  'Gagal memuat kategori',
                  style: TextStyle(
                    color: Colors.white60,
                    fontSize: 12.sp,
                  ),
                ),
              ),

              // 🔹 Default / Empty
              orElse: () => Container(),
            );
          },
        ),
      ),
    );
  }
}
