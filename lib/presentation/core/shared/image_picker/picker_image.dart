import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

class PickerImage extends StatefulWidget {
  final File? imageFile;
  final ValueChanged<File?> onImageSelected;
  final double radius;

  const PickerImage({
    super.key,
    this.imageFile,
    required this.onImageSelected,
    this.radius = 60,
  });

  @override
  State<PickerImage> createState() => _PickerImageState();
}

class _PickerImageState extends State<PickerImage> {
  final picker = ImagePicker();

  Future<void> _showPickerSheet() async {
    await showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(Icons.camera_alt, color: Colors.white70),
                  title: const Text(
                    "Ambil dari Kamera",
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () async {
                    final pickedFile = await picker.pickImage(
                        source: ImageSource.camera, imageQuality: 85);
                    if (pickedFile != null) {
                      widget.onImageSelected(File(pickedFile.path));
                    }
                    if (mounted) Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading:
                      const Icon(Icons.photo_library, color: Colors.white70),
                  title: const Text(
                    "Pilih dari Galeri",
                    style: TextStyle(color: Colors.white),
                  ),
                  onTap: () async {
                    final pickedFile = await picker.pickImage(
                        source: ImageSource.gallery, imageQuality: 85);
                    if (pickedFile != null) {
                      widget.onImageSelected(File(pickedFile.path));
                    }
                    if (mounted) Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final imageFile = widget.imageFile;

    return GestureDetector(
      onTap: _showPickerSheet,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          CircleAvatar(
            radius: widget.radius.r,
            backgroundColor: Colors.grey.shade300,
            backgroundImage: imageFile != null ? FileImage(imageFile) : null,
            child: imageFile == null
                ? Icon(Icons.camera_alt, size: 30.sp, color: Colors.grey.shade800)
                : null,
          ),
          Positioned(
            bottom: 4.h,
            right: 4.w,
            child: Container(
              height: 32.h,
              width: 32.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withOpacity(0.6),
              ),
              child: const Icon(Icons.edit, color: Colors.white, size: 16),
            ),
          ),
        ],
      ),
    );
  }
}
