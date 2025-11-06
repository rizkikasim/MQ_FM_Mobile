import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

class EditProfileImagePicker extends StatefulWidget {
  final File? imageFile;
  final ValueChanged<File?> onImageSelected;

  const EditProfileImagePicker({
    super.key,
    required this.imageFile,
    required this.onImageSelected,
  });

  @override
  State<EditProfileImagePicker> createState() => _EditProfileImagePickerState();
}

class _EditProfileImagePickerState extends State<EditProfileImagePicker> {
  Future<void> _pickImage() async {
    final picker = ImagePicker();

    await showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(Icons.camera_alt, color: Colors.white70),
                  title: const Text("Ambil dari Kamera",
                      style: TextStyle(color: Colors.white)),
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
                  title: const Text("Pilih dari Galeri",
                      style: TextStyle(color: Colors.white)),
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
    return GestureDetector(
      onTap: _pickImage,
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          CircleAvatar(
            radius: 60.r,
            backgroundColor: Colors.grey.shade300,
            backgroundImage:
                widget.imageFile != null ? FileImage(widget.imageFile!) : null,
            child: widget.imageFile == null
                ? Icon(Icons.camera_alt, size: 30.sp, color: Colors.grey.shade800)
                : null,
          ),
          Container(
            height: 32.h,
            width: 32.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.black.withOpacity(0.6),
            ),
            child: const Icon(Icons.edit, color: Colors.white, size: 16),
          ),
        ],
      ),
    );
  }
}
