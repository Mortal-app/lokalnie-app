import 'package:image_picker/image_picker.dart';
import 'package:image_picker_android/image_picker_android.dart';
import 'package:image_picker_platform_interface/image_picker_platform_interface.dart';

import 'local_image_compressor.dart';

class AppImagePicker {
  const AppImagePicker();

  /// Systemowy Android Photo Picker — bez `READ_MEDIA_IMAGES`.
  static void ensureAndroidPhotoPicker() {
    final implementation = ImagePickerPlatform.instance;
    if (implementation is ImagePickerAndroid) {
      implementation.useAndroidPhotoPicker = true;
    }
  }

  Future<String?> pickFromGallery() async {
    ensureAndroidPhotoPicker();
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: LocalImageCompressor.jpegQuality,
      maxWidth: LocalImageCompressor.maxWidth.toDouble(),
    );
    if (file == null) return null;
    return await LocalImageCompressor.compressFile(file.path);
  }

  Future<String?> pickFromCamera() async {
    ensureAndroidPhotoPicker();
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.camera,
        imageQuality: LocalImageCompressor.jpegQuality,
        maxWidth: LocalImageCompressor.maxWidth.toDouble(),
      );
      if (file == null) return null;
      return await LocalImageCompressor.compressFile(file.path);
    } catch (_) {
      return await pickFromGallery();
    }
  }
}
