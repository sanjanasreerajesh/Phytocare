import '../models/prediction_model.dart';
import '../models/scan_record_model.dart';

class AIService {
  AIService._();
  static final AIService instance = AIService._();

  Future<PredictionResult> predict(dynamic imageFile) async {
    // DEMO AI inference
    await Future.delayed(const Duration(seconds: 2));

    return PredictionResult(
      rawLabel: 'Tomato___Early_blight',
      plantName: 'Tomato',
      diseaseName: 'Early Blight',
      isHealthy: false,
      confidence: 0.94,
      inferenceTime: const Duration(milliseconds: 420),
      imagePath: imageFile?.toString() ?? '',
      scannedAt: DateTime.now(),
      status: ScanStatus.diseased,
    );
  }

  static ({String plant, String disease, bool healthy}) parseLabel(
      String rawLabel) {
    return (
      plant: 'Tomato',
      disease: 'Early Blight',
      healthy: false,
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