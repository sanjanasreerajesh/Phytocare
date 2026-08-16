// Web / unsupported-platform stub for ImageProcessor.

import 'dart:typed_data';

/// Thrown when image decoding or resizing fails.
class ImageProcessingException implements Exception {
  final String message;
  const ImageProcessingException(this.message);
  @override
  String toString() => 'ImageProcessingException: $message';
}

class ImageProcessor {
  ImageProcessor._();
  static final ImageProcessor instance = ImageProcessor._();

  Future<List<List<List<List<double>>>>> process(dynamic imageFile) async {
    throw UnsupportedError(
        'ImageProcessor is not supported on this platform.');
  }

  Future<Float32List> processFlat(dynamic imageFile) async {
    throw UnsupportedError(
        'ImageProcessor is not supported on this platform.');
  }
}
