import 'package:flutter/material.dart';

/// Health status of a plant.
enum PlantHealth { healthy, atRisk, diseased }

extension PlantHealthX on PlantHealth {
  String get label => switch (this) {
        PlantHealth.healthy  => 'Healthy',
        PlantHealth.atRisk   => 'At Risk',
        PlantHealth.diseased => 'Diseased',
      };

  Color get color => switch (this) {
        PlantHealth.healthy  => const Color(0xFF2E7D32),
        PlantHealth.atRisk   => const Color(0xFFE65100),
        PlantHealth.diseased => const Color(0xFFC62828),
      };

  Color get bgColor => switch (this) {
        PlantHealth.healthy  => const Color(0xFFE8F5E9),
        PlantHealth.atRisk   => const Color(0xFFFFF3E0),
        PlantHealth.diseased => const Color(0xFFFFEBEE),
      };
}

class PlantModel {
  final String id;
  final String name;
  final String type;
  final String datePlanted;
  final PlantHealth health;
  final IconData icon;
  final String note;

  const PlantModel({
    required this.id,
    required this.name,
    required this.type,
    required this.datePlanted,
    required this.health,
    required this.icon,
    required this.note,
  });

  PlantModel copyWith({
    String? id,
    String? name,
    String? type,
    String? datePlanted,
    PlantHealth? health,
    IconData? icon,
    String? note,
  }) {
    return PlantModel(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      datePlanted: datePlanted ?? this.datePlanted,
      health: health ?? this.health,
      icon: icon ?? this.icon,
      note: note ?? this.note,
    );
  }
}
