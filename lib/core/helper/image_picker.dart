import 'dart:io';

import 'package:image_picker/image_picker.dart';

class MyImagePicker {
  final picker = ImagePicker();

  Future<File?> getImageFromGallery() async {
    return await _pickImage(ImageSource.gallery);
  }


  Future<File?> getImageFromCamera() async {
    return await _pickImage(ImageSource.camera);
  }

  Future<File?> _pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(
      source: source,
      imageQuality: 10,
    );
    return pickedFile != null ? File(pickedFile.path) : null;
  }
}
