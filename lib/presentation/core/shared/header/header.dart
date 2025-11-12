import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mq_apps/domain/core/helper/preference_helper.dart';
import 'package:mq_apps/domain/core/constant/preference_constants.dart';

class Header extends StatefulWidget {
  const Header({super.key});

  @override
  State<Header> createState() => _HeaderState();
}

class _HeaderState extends State<Header> {
  final List<String> _chipLabels = ['All', 'Podcast', 'Dakwah'];
  final ValueNotifier<String> _selectedChipNotifier = ValueNotifier('All');

  // 🧩 profile theme data
  String _initial = '';
  Color _primaryColor = const Color(0xFFFFD600);
  Color _textColor = Colors.black;

  @override
  void initState() {
    super.initState();
    _loadProfileTheme();
  }

  Future<void> _loadProfileTheme() async {
    final initial =
        await getStringFromPreference(key: PreferenceConstants.profileInitial);
    final primaryHex =
        await getStringFromPreference(key: PreferenceConstants.profilePrimaryColor);
    final textHex =
        await getStringFromPreference(key: PreferenceConstants.profileTextColor);

    setState(() {
      _initial = (initial != null && initial.isNotEmpty) ? initial : '?';
      _primaryColor = _hexToColor(primaryHex ?? '#FFD600');
      _textColor = _hexToColor(textHex ?? '#000000');
    });
  }

  Color _hexToColor(String hex) {
    final buffer = StringBuffer();
    if (hex.length == 6 || hex.length == 7) buffer.write('ff');
    buffer.write(hex.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  @override
  void dispose() {
    _selectedChipNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color selectedChipBg = Color(0xFFF5A623);
    const Color unselectedChipBg = Color(0xFF4A4A4A);

    return Material(
      color: Colors.transparent,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        child: Row(
          children: [
            // 🔹 avatar dari theme hasil register
            CircleAvatar(
              radius: 22.r,
              backgroundColor: _primaryColor,
              child: Text(
                _initial,
                style: TextStyle(
                  color: _textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16.sp,
                ),
              ),
            ),
            SizedBox(width: 12.w),

            // 🔹 chip filter
            Expanded(
              child: SizedBox(
                height: 36.h,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _chipLabels.length,
                  separatorBuilder: (context, index) => SizedBox(width: 8.w),
                  itemBuilder: (context, index) {
                    final label = _chipLabels[index];
                    return ValueListenableBuilder<String>(
                      valueListenable: _selectedChipNotifier,
                      builder: (context, selected, _) {
                        final isSelected = selected == label;
                        return ChoiceChip(
                          label: Text(label),
                          selected: isSelected,
                          onSelected: (selected) {
                            if (selected) _selectedChipNotifier.value = label;
                          },
                          backgroundColor: unselectedChipBg,
                          selectedColor: selectedChipBg,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.black : Colors.white,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w500,
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          showCheckmark: false,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.r),
                            side: BorderSide.none,
                          ),
                        );
                      },
                    );
                  },
                  padding: EdgeInsets.only(right: 16.w),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
