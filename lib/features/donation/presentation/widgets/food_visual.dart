import 'package:flutter/material.dart';

/// Ikon untuk setiap jenis pangan. Urutan pengecekan penting: "minyak" dicek sebelum "mi".
IconData foodIconFor(String name) {
  final n = name.toLowerCase();
  if (n.contains('beras')) return Icons.rice_bowl;
  if (n.contains('minyak')) return Icons.water_drop;
  if (n.contains('gula')) return Icons.grain;
  if (n.contains('garam')) return Icons.blur_on;
  if (n.contains('mi ') || n.startsWith('mi')) return Icons.ramen_dining;
  if (n.contains('kaleng')) return Icons.inventory_2;
  return Icons.fastfood;
}