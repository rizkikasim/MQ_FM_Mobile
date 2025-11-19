import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mq_apps/presentation/core/shared/profile/profile_pic.dart';

class EditHeader extends StatelessWidget {
  final String initial;
  final Color bgColor;
  final Color textColor;

  /// Gambar lokal yang baru dipilih (kamera/galeri) — PRIORITY #1
  final File? imageFile;

  /// URL gambar dari server — PRIORITY #2
  final String? imageUrl;

  /// Callback saat user pilih gambar baru
  final void Function(File?) onImagePicked;

  const EditHeader({
    super.key,
    required this.initial,
    required this.bgColor,
    required this.textColor,
    required this.onImagePicked,
    this.imageFile,
    this.imageUrl, // <- tambahin ini
  });

  Future<void> _pickImage(BuildContext context) async {
    final picker = ImagePicker();

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A1A1A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return SizedBox(
          height: 180.h,
          child: Column(
            children: [
              SizedBox(height: 14.h),
              Container(
                height: 4,
                width: 60,
                decoration: BoxDecoration(
                  color: Colors.grey[700],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(height: 20.h),

              ListTile(
                leading: const Icon(Icons.camera_alt, color: Colors.white),
                title: const Text("Ambil dari Kamera",
                    style: TextStyle(color: Colors.white)),
                onTap: () async {
                  final file = await picker.pickImage(
                    source: ImageSource.camera,
                    imageQuality: 80,
                  );
                  if (context.mounted) Navigator.pop(context);
                  onImagePicked(file != null ? File(file.path) : null);
                },
              ),

              ListTile(
                leading: const Icon(Icons.photo, color: Colors.white),
                title: const Text("Pilih dari Galeri",
                    style: TextStyle(color: Colors.white)),
                onTap: () async {
                  final file = await picker.pickImage(
                    source: ImageSource.gallery,
                    imageQuality: 80,
                  );
                  if (context.mounted) Navigator.pop(context);
                  onImagePicked(file != null ? File(file.path) : null);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool showInitial = (imageFile == null) && (imageUrl == null || imageUrl!.isEmpty);

    return Center(
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          ProfilePic(
            initial: showInitial ? (initial.isEmpty ? '?' : initial) : '',
            bgColor: bgColor,
            textColor: textColor,

            /// Prioritas: imageFile > imageUrl > initial
            imageFile: imageFile,
            imageUrl: imageUrl,

            radius: 65.r,
            onTap: () => _pickImage(context),
          ),

          GestureDetector(
            onTap: () => _pickImage(context),
            child: Container(
              width: 32.r,
              height: 32.r,
              decoration: BoxDecoration(
                color: Colors.black,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1),
              ),
              child: Icon(Icons.edit, color: Colors.white, size: 16.sp),
            ),
          ),
        ],
      ),
    );
  }
}
