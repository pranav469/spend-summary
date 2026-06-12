import 'package:flutter/material.dart';

class Category {
  final String name;
  final IconData icon;
  final double amount;
  final double budget;
  final Color color;

  const Category({
    required this.name,
    required this.icon,
    required this.amount,
    required this.budget,
    required this.color,
  });

  double get percentUsed => (amount / budget).clamp(0.0, 1.0);
}

class Transaction {
  final String id;
  final String merchant;
  final String category;
  final IconData icon;
  final Color iconColor;
  final double amount;
  final DateTime date;
  final bool isCredit;
  final String? subtitle;

  const Transaction({
    required this.id,
    required this.merchant,
    required this.category,
    required this.icon,
    required this.iconColor,
    required this.amount,
    required this.date,
    this.isCredit = false,
    this.subtitle,
  });
}