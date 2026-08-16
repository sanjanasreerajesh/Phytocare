import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

/// Manages image selection for the active scan session.
///
/// Uses XFile instead of dart:io File so that the same code works
/// on Android, iOS, desktop and Flutter Web.
class ScanProvider extends ChangeNotifier {
  final ImagePicker _picker = ImagePicker();

  XFile? _selectedImage;

  /// The currently selected image.
  XFile? get selectedImage => _selectedImage;

  /// Kept as an alias in case other parts of the app use imageFile.
  XFile? get imageFile => _selectedImage;

  /// Path of the selected image.
  String? get imagePath => _selectedImage?.path;

  /// Whether an image has been selected.
  bool get hasImage => _selectedImage != null;

  // ---------------------------------------------------------------------------
  // Camera
  // ---------------------------------------------------------------------------

  Future<void> pickFromCamera() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
        maxWidth: 1200,
      );

      _apply(image);
    } catch (e) {
      debugPrint('Camera error: $e');
    }
  }

  // ---------------------------------------------------------------------------
  // Gallery
  // ---------------------------------------------------------------------------

  Future<void> pickFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
        maxWidth: 1200,
      );

      _apply(image);
    } catch (e) {
      debugPrint('Gallery error: $e');
    }
  }

  // ---------------------------------------------------------------------------
  // Apply selected image
  // ---------------------------------------------------------------------------

  void _apply(XFile? image) {
    if (image == null) return;

    _selectedImage = image;
    notifyListeners();
  }

  // ---------------------------------------------------------------------------
  // Reset
  // ---------------------------------------------------------------------------

  void reset() {
    _selectedImage = null;
    notifyListeners();
  }
}