import 'dart:io';

import '../models/prediction_model.dart';
import '../models/scan_record_model.dart';

class AIService {
  AIService._();
  static final AIService instance = AIService._();

  Future<PredictionResult> predict(File imageFile) async {
    // DEMO MODE
    await Future.delayed(const Duration(seconds: 2));

    return PredictionResult(
      rawLabel: 'Tomato___Early_blight',
      plantName: 'Tomato',
      diseaseName: 'Early Blight',
      isHealthy: false,
      confidence: 0.94,
      inferenceTime: const Duration(milliseconds: 420),
      imagePath: imageFile.path,
      scannedAt: DateTime.now(),
      status: ScanStatus.diseased,
    );
  }
}

class InferenceException implements Exception {
  final String message;
  const InferenceException(this.message);

  @override
  String toString() => 'InferenceException: $message';
}

class ModelNotInitialisedException implements Exception {
  final String message;
  const ModelNotInitialisedException(this.message);

  @override
  String toString() => 'ModelNotInitialisedException: $message';
}