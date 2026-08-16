import 'package:flutter/material.dart';

/// A single fertiliser suggestion entry.
class FertiliserSuggestion {
  final String name;
  final String detail;
  final Color color;

  const FertiliserSuggestion({
    required this.name,
    required this.detail,
    required this.color,
  });
}

/// Per-plant care data shown on the Care screen.
class PlantCareModel {
  final String plantName;
  /// Days of week (0=Mon) that need watering.
  final Set<int> waterDays;
  /// Days of week that need fertilising.
  final Set<int> fertiliserDays;
  final String waterFrequency;
  final String waterAmount;
  final double soilMoisture;     // 0–1
  final String waterTip;
  final List<FertiliserSuggestion> fertilisers;
  final String sunlightLabel;
  final String sunlightDetail;
  final double sunlightProgress; // 0–1
  /// Growth heights in cm, one per month.
  final List<double> growthHeights;
  final List<String> growthMonths;

  const PlantCareModel({
    required this.plantName,
    required this.waterDays,
    required this.fertiliserDays,
    required this.waterFrequency,
    required this.waterAmount,
    required this.soilMoisture,
    required this.waterTip,
    required this.fertilisers,
    required this.sunlightLabel,
    required this.sunlightDetail,
    required this.sunlightProgress,
    required this.growthHeights,
    required this.growthMonths,
  });
}
