import 'package:flutter/material.dart';
import 'scan_record_model.dart';

/// A single recommended treatment step.
class TreatmentStep {
  final IconData icon;
  final Color color;
  final String title;
  final String detail;

  const TreatmentStep({
    required this.icon,
    required this.color,
    required this.title,
    required this.detail,
  });
}

/// One health indicator tile (water / nutrient / sunlight).
class HealthIndicator {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;

  const HealthIndicator({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });
}

/// Full AI diagnosis result for a single scan.
class DiagnosisModel {
  final String id;
  final String plantName;
  final ScanStatus healthStatus;
  final String healthLabel;    // e.g. 'Needs Attention'
  final double confidence;     // 0.0 – 1.0
  final String diseaseName;
  final String diseaseScientific;
  final String severity;
  final String affectedArea;
  final String stage;
  final List<String> symptoms;
  final List<HealthIndicator> indicators;
  final List<TreatmentStep> treatmentSteps;
  /// Human-readable label shown in the image placeholder.
  final String imagePlantLabel;
  final String imageScanLabel;

  const DiagnosisModel({
    required this.id,
    required this.plantName,
    required this.healthStatus,
    required this.healthLabel,
    required this.confidence,
    required this.diseaseName,
    required this.diseaseScientific,
    required this.severity,
    required this.affectedArea,
    required this.stage,
    required this.symptoms,
    required this.indicators,
    required this.treatmentSteps,
    required this.imagePlantLabel,
    required this.imageScanLabel,
  });
}
