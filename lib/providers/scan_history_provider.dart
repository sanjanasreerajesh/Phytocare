import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';

import '../models/prediction_model.dart';
import '../models/scan_record_model.dart';
import '../models/stored_scan_record.dart';
import '../services/dummy_data_service.dart';

const _kBoxName = 'scan_history';
const _uuid = Uuid();

// ── ScanStatus ↔ int ──────────────────────────────────────────────────────────

extension ScanStatusIndex on ScanStatus {
  int get idx => switch (this) {
        ScanStatus.healthy  => 0,
        ScanStatus.diseased => 1,
        ScanStatus.warning  => 2,
      };

  static ScanStatus fromIdx(int i) => switch (i) {
        0 => ScanStatus.healthy,
        1 => ScanStatus.diseased,
        _ => ScanStatus.warning,
      };
}

/// Reactive scan history backed by Hive.
/// Seeded with [DummyDataService] records on first launch.
class ScanHistoryProvider extends ChangeNotifier {
  ScanHistoryProvider(this._box) {
    _seedIfEmpty();
  }

  final Box<StoredScanRecord> _box;

  // ── Public getters ────────────────────────────────────────────────────────

  /// All records, most-recent first.
  List<StoredScanRecord> get records =>
      _box.values.toList().reversed.toList();

  int get totalCount   => _box.length;
  int get healthyCount => _box.values.where((r) => r.statusIndex == 0).length;
  int get issueCount   => _box.length - healthyCount;

  /// Convenience: most recent [n] records as lightweight view-models.
  List<ScanRecordModel> recentModels(int n) =>
      records.take(n).map(_toModel).toList();

  // ── Write ─────────────────────────────────────────────────────────────────

  /// Persists a result produced by [AIProvider] / [AIService].
  Future<void> addFromPrediction(PredictionResult prediction) async {
    final rec = StoredScanRecord(
      id: _uuid.v4(),
      plantName: prediction.plantName,
      issueSummary: prediction.issueSummary,
      dateIso: prediction.scannedAt.toIso8601String(),
      statusIndex: prediction.status.idx,
      // ignore: non_const_argument_for_const_parameter
      iconCodePoint: Icons.local_florist_rounded.codePoint,
      confidence: prediction.confidenceLabel,
      diagnosisId: null,
      imagePath: prediction.imagePath,
    );
    await _box.put(rec.id, rec);
    notifyListeners();
  }

  /// Low-level write path still used by [ScanProvider] (legacy mock flow).
  Future<void> addScan({
    required String plantName,
    required String issueSummary,
    required ScanStatus status,
    required IconData plantIcon,
    required String confidence,
    String? diagnosisId,
    String? imagePath,
  }) async {
    final rec = StoredScanRecord(
      id: _uuid.v4(),
      plantName: plantName,
      issueSummary: issueSummary,
      dateIso: DateTime.now().toIso8601String(),
      statusIndex: status.idx,
      iconCodePoint: plantIcon.codePoint,
      confidence: confidence,
      diagnosisId: diagnosisId,
      imagePath: imagePath,
    );
    await _box.put(rec.id, rec);
    notifyListeners();
  }

  Future<void> deleteScan(String id) async {
    await _box.delete(id);
    notifyListeners();
  }

  Future<void> clearAll() async {
    await _box.clear();
    notifyListeners();
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  static ScanRecordModel _toModel(StoredScanRecord r) {
    final dt = DateTime.tryParse(r.dateIso) ?? DateTime.now();
    return ScanRecordModel(
      id: r.id,
      plantName: r.plantName,
      issueSummary: r.issueSummary,
      date: _formatDate(dt),
      status: ScanStatusIndex.fromIdx(r.statusIndex),
      plantIcon:
          // ignore: non_const_argument_for_const_parameter
          IconData(r.iconCodePoint, fontFamily: 'MaterialIcons'),
      confidence: r.confidence,
      diagnosisId: r.diagnosisId,
    );
  }

  static String _formatDate(DateTime dt) {
    return formatDateStatic(dt);
  }

  static String formatDateStatic(DateTime dt) {
    final now   = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day   = DateTime(dt.year, dt.month, dt.day);
    final diff  = today.difference(day).inDays;
    final time  = DateFormat.jm().format(dt);
    if (diff == 0) return 'Today, $time';
    if (diff == 1) return 'Yesterday, $time';
    return '${DateFormat('MMM d').format(dt)}, $time';
  }

  void _seedIfEmpty() {
    if (_box.isNotEmpty) return;
    final history = DummyDataService.scanHistory;
    for (var i = 0; i < history.length; i++) {
      final r         = history[i];
      final seedDate  = DateTime.now().subtract(Duration(days: i));
      final stored    = StoredScanRecord(
        id: r.id,
        plantName: r.plantName,
        issueSummary: r.issueSummary,
        dateIso: seedDate.toIso8601String(),
        statusIndex: r.status.idx,
        iconCodePoint: r.plantIcon.codePoint,
        confidence: r.confidence,
        diagnosisId: r.diagnosisId,
        imagePath: null,
      );
      _box.put(stored.id, stored);
    }
  }

  static String get boxKey => _kBoxName;
}
