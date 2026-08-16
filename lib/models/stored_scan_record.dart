import 'package:hive/hive.dart';

part 'stored_scan_record.g.dart';

@HiveType(typeId: 1)
class StoredScanRecord extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String plantName;

  @HiveField(2)
  late String issueSummary;

  /// ISO-8601 string — format for display at read time.
  @HiveField(3)
  late String dateIso;

  /// 0 = healthy, 1 = diseased, 2 = warning
  @HiveField(4)
  late int statusIndex;

  /// Icon codepoint for the plant icon displayed in the timeline.
  @HiveField(5)
  late int iconCodePoint;

  /// e.g. "94%"
  @HiveField(6)
  late String confidence;

  /// Key into DummyDataService.diagnoses ("d1", "d2", …). May be null.
  @HiveField(7)
  late String? diagnosisId;

  /// Absolute path to the scanned image file. May be null for seed data.
  @HiveField(8)
  late String? imagePath;

  StoredScanRecord({
    required this.id,
    required this.plantName,
    required this.issueSummary,
    required this.dateIso,
    required this.statusIndex,
    required this.iconCodePoint,
    required this.confidence,
    this.diagnosisId,
    this.imagePath,
  });
}
