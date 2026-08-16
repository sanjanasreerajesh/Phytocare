// Real image processing implementation using dart:io and the image package.

import 'dart:io';
import 'dart:typed_data';
import 'package:image/image.dart' as img;
import 'model_manager.dart';

/// Thrown when image decoding or resizing fails.
class ImageProcessingException implements Exception {
  final String message;
  const ImageProcessingException(this.message);
  @override
  String toString() => 'ImageProcessingException: $message';
}

/// Converts a [File] image into a normalised [Float32List] tensor
/// shaped [inputSize × inputSize × 3] ready for TFLite inference.
class ImageProcessor {
  ImageProcessor._();
  static final ImageProcessor instance = ImageProcessor._();

  static const int _inputSize = ModelManager.inputSize;

  /// 4-D nested list [1, H, W, 3] with values in [0.0, 1.0].
  Future<List<List<List<List<double>>>>> process(File imageFile) async {
    final decoded = _decode(await imageFile.readAsBytes(), imageFile.path);    final resized = img.copyResize(decoded,
        width: _inputSize,
        height: _inputSize,
        interpolation: img.Interpolation.linear);

    return [
      List.generate(_inputSize, (y) => List.generate(_inputSize, (x) {
            final p = resized.getPixel(x, y);
            return [p.r / 255.0, p.g / 255.0, p.b / 255.0];
          }))
    ];
  }

  /// Flat [Float32List] [H × W × 3] — low-allocation path for TFLite.
  Future<Float32List> processFlat(File imageFile) async {
    final decoded = _decode(await imageFile.readAsBytes(), imageFile.path);    final resized = img.copyResize(decoded,
        width: _inputSize,
        height: _inputSize,
        interpolation: img.Interpolation.linear);

    final buffer = Float32List(_inputSize * _inputSize * 3);
    var idx = 0;
    for (var y = 0; y < _inputSize; y++) {
      for (var x = 0; x < _inputSize; x++) {
        final p = resized.getPixel(x, y);
        buffer[idx++] = p.r / 255.0;
        buffer[idx++] = p.g / 255.0;
        buffer[idx++] = p.b / 255.0;
      }
    }
    return buffer;
  }

  img.Image _decode(Uint8List bytes, String path) {
    final decoded = img.decodeImage(bytes);
    if (decoded == null) {
      throw ImageProcessingException('Could not decode image: $path');
    }
    return decoded;
  }
}
