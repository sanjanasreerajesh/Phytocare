import 'package:flutter/material.dart';

/// A single plant-care reminder shown on the Home dashboard.
class ReminderModel {
  final IconData icon;
  final Color color;
  final String text;

  const ReminderModel({
    required this.icon,
    required this.color,
    required this.text,
  });
}
