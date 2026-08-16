import 'package:flutter/material.dart';

/// Status of a completed plant scan.
enum ScanStatus { healthy, diseased, warning }

extension ScanStatusX on ScanStatus {
  String get label => switch (this) {
        ScanStatus.healthy  => 'Healthy',
        ScanStatus.diseased => 'Diseased',
        ScanStatus.warning  => 'Warning',
      };

  Color get color => switch (this) {
        ScanStatus.healthy  => const Color(0xFF2E7D32),
        ScanStatus.diseased => const Color(0xFFC62828),
        ScanStatus.warning  => const Color(0xFFE65100),
      };

  Color get bgColor => switch (this) {
        ScanStatus.healthy  => const Color(0xFFE8F5E9),
        ScanStatus.diseased => const Color(0xFFFFEBEE),
        ScanStatus.warning  => const Color(0xFFFFF3E0),
      };

  IconData get icon => switch (this) {
        ScanStatus.healthy  => Icons.check_circle_rounded,
        ScanStatus.diseased => Icons.cancel_rounded,
        ScanStatus.warning  => Icons.warning_amber_rounded,
      };
}

class ScanRecordModel {
  final String id;
  final String plantName;
  final String issueSummary;
  final String date;
  final ScanStatus status;
  final IconData plantIcon;
  final String confidence;
  /// Optional id linking to a full DiagnosisModel.
  final String? diagnosisId;

  const ScanRecordModel({
    required this.id,
    required this.plantName,
    required this.issueSummary,
    required this.date,
    required this.status,
    required this.plantIcon,
    required this.confidence,
    this.diagnosisId,
  });
}
