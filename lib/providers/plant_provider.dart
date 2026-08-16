import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
import '../models/stored_plant.dart';
import '../models/plant_model.dart';
import '../services/dummy_data_service.dart';

const _kBoxName = 'plants';
const _uuid = Uuid();

/// Maps healthIndex int ↔ PlantHealth enum.
extension PlantHealthIndex on PlantHealth {
  int get index2 => switch (this) {
        PlantHealth.healthy  => 0,
        PlantHealth.atRisk   => 1,
        PlantHealth.diseased => 2,
      };

  static PlantHealth fromIndex(int i) => switch (i) {
        0 => PlantHealth.healthy,
        1 => PlantHealth.atRisk,
        _ => PlantHealth.diseased,
      };
}

/// Reactive plant list backed by Hive.
/// Seed data from DummyDataService is written on first launch (empty box).
class PlantProvider extends ChangeNotifier {
  PlantProvider(this._box) {
    _seedIfEmpty();
  }

  final Box<StoredPlant> _box;

  // ── Public read ──────────────────────────────────────────────────────────

  List<StoredPlant> get plants =>
      _box.values.toList().reversed.toList();

  int get totalCount    => _box.length;
  int get healthyCount  => _box.values.where((p) => p.healthIndex == 0).length;
  int get atRiskCount   => _box.values.where((p) => p.healthIndex == 1).length;
  int get diseasedCount => _box.values.where((p) => p.healthIndex == 2).length;

  /// For the Home summary card — mirrors DummyDataService shape.
  List<PlantModel> get plantModels => _box.values.map(_toModel).toList();

  // ── CRUD ─────────────────────────────────────────────────────────────────

  Future<void> addPlant({
    required String name,
    required String type,
    required PlantHealth health,
    required IconData icon,
    String note = '',
  }) async {
    final now = DateTime.now();
    final label =
        '${_monthName(now.month)} ${now.day}, ${now.year}';
    final plant = StoredPlant(
      id: _uuid.v4(),
      name: name,
      type: type,
      datePlanted: label,
      healthIndex: health.index2,
      iconCodePoint: icon.codePoint,
      note: note,
    );
    await _box.put(plant.id, plant);
    notifyListeners();
  }

  Future<void> updatePlant(StoredPlant plant) async {
    await plant.save();
    notifyListeners();
  }

  Future<void> deletePlant(String id) async {
    await _box.delete(id);
    notifyListeners();
  }

  // ── Seed ─────────────────────────────────────────────────────────────────

  void _seedIfEmpty() {
    if (_box.isNotEmpty) return;
    for (final p in DummyDataService.plants) {
      final stored = StoredPlant(
        id: p.id,
        name: p.name,
        type: p.type,
        datePlanted: p.datePlanted,
        healthIndex: p.health.index2,
        iconCodePoint: p.icon.codePoint,
        note: p.note,
      );
      _box.put(stored.id, stored);
    }
    // No notifyListeners — called during construction before first frame.
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  static PlantModel _toModel(StoredPlant p) => PlantModel(
        id: p.id,
        name: p.name,
        type: p.type,
        datePlanted: p.datePlanted,
        health: PlantHealthIndex.fromIndex(p.healthIndex),
        icon: p.icon,
        note: p.note,
      );

  static String _monthName(int m) => const [
        '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ][m];

  /// Converts a StoredPlant to PlantHealth enum.
  PlantHealth healthOf(StoredPlant p) =>
      PlantHealthIndex.fromIndex(p.healthIndex);

  static Box<StoredPlant> get boxName => Hive.box<StoredPlant>(_kBoxName);
  static String get boxKey => _kBoxName;
}
