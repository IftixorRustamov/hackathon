import 'package:flutter/material.dart';

enum IconType { math, science, uzbek, english }

class Subject {
  final String id;
  final String title;
  final int lessons;
  final double progress; // 0.0 to 1.0
  final String colorScheme; // 'purple', 'green', 'orange', 'blue'
  final IconType iconType;
  final bool hasRedDot;
  final bool hasCheckMark;

  Subject({
    required this.id,
    required this.title,
    required this.lessons,
    required this.progress,
    required this.colorScheme,
    required this.iconType,
    this.hasRedDot = false,
    this.hasCheckMark = false,
  });

  Subject copyWith({
    String? title,
    int? lessons,
    double? progress,
    String? colorScheme,
    IconType? iconType,
    bool? hasRedDot,
    bool? hasCheckMark,
  }) {
    return Subject(
      id: id,
      title: title ?? this.title,
      lessons: lessons ?? this.lessons,
      progress: progress ?? this.progress,
      colorScheme: colorScheme ?? this.colorScheme,
      iconType: iconType ?? this.iconType,
      hasRedDot: hasRedDot ?? this.hasRedDot,
      hasCheckMark: hasCheckMark ?? this.hasCheckMark,
    );
  }
}
