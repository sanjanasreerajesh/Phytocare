import 'scan_record_model.dart';

/// The structured result returned by [AIService] after running inference.
class PredictionResult {
  /// Raw class label from labels.txt, e.g. "Tomato___Early_blight"
  final String rawLabel;

  /// Human-readable plant name, e.g. "Tomato"
  final String plantName;

  /// Human-readable disease name, e.g. "Early Blight"
  final String diseaseName;

  /// Whether the label ends with "healthy"
  final bool isHealthy;

  /// Softmax probability 0.0–1.0
  final double confidence;

  /// Wall-clock inference duration
  final Duration inferenceTime;

  /// Absolute path to the image file that was analysed
  final String imagePath;

  /// Date/time the prediction was made
  final DateTime scannedAt;

  /// Mapped status for colouring / history
  final ScanStatus status;

  const PredictionResult({
    required this.rawLabel,
    required this.plantName,
    required this.diseaseName,
    required this.isHealthy,
    required this.confidence,
    required this.inferenceTime,
    required this.imagePath,
    required this.scannedAt,
    required this.status,
  });

  /// True if confidence is below the 70 % threshold.
  bool get isLowConfidence => confidence < 0.70;

  /// Formatted confidence string, e.g. "87.3 %"
  String get confidenceLabel =>
      '${(confidence * 100).toStringAsFixed(1)} %';

  /// Formatted inference time, e.g. "312 ms"
  String get inferenceTimeLabel => '${inferenceTime.inMilliseconds} ms';

  /// Brief issue summary used for the history timeline.
  String get issueSummary =>
      isHealthy ? 'Healthy – no issues found' : '$diseaseName detected';
}
