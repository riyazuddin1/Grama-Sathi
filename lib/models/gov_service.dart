import 'package:flutter/material.dart';

class GovServiceInfo {
  const GovServiceInfo({
    required this.id,
    required this.title,
    required this.icon,
    required this.description,
    required this.steps,
    required this.documents,
  });

  final String id;
  final String title;
  final IconData icon;
  final String description;
  final List<String> steps;
  final List<String> documents;
}

