import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'stored_plant.g.dart';

/// Hive type IDs — never change these once data is written.
/// 0 = StoredPlant  1 = StoredScanRecord  2 = PlantHealthIndex (adapter)

@HiveType(typeId: 0)
class StoredPlant extends HiveObject {
  @HiveField(0)
  late String id;

  @HiveField(1)
  late String name;

  @HiveField(2)
  late String type;

  @HiveField(3)
  late String datePlanted;

  /// 0 = healthy, 1 = atRisk, 2 = diseased
  @HiveField(4)
  late int healthIndex;

  /// Codepoint of the Material icon.
  @HiveField(5)
  late int iconCodePoint;

  @HiveField(6)
  late String note;

  StoredPlant({
    required this.id,
    required this.name,
    required this.type,
    required this.datePlanted,
    required this.healthIndex,
    required this.iconCodePoint,
    required this.note,
  });

  // Convenience getter so the rest of the app doesn't need to know about ints.
  // Not const because iconCodePoint is a runtime field value.
  // ignore: non_const_argument_for_const_parameter
  IconData get icon => IconData(iconCodePoint, fontFamily: 'MaterialIcons');
}
