import 'package:flutter/material.dart';

class Lesson {
  const Lesson({
    required this.id,
    required this.title,
    required this.shortDescription,
    required this.icon,
    required this.body,
    required this.tips,
    this.videoUrl,
  });

  final String id;
  final String title;
  final String shortDescription;
  final IconData icon;
  final String body;
  final List<String> tips;
  final String? videoUrl;
}

