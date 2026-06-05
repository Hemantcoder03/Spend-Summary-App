import 'package:flutter/material.dart';

class SpendCategory {
  final String id;
  final String name;
  final String emoji;
  final double amount;
  final double budget;
  final Color color;
  final Color lightColor;

  const SpendCategory({
    required this.id,
    required this.name,
    required this.emoji,
    required this.amount,
    required this.budget,
    required this.color,
    required this.lightColor,
  });

  double get percentage => (amount / budget).clamp(0.0, 1.0);
  bool get isOverBudget => amount > budget;
}
