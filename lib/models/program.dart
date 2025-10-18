import 'package:flutter/material.dart';

class Program {
  final String id;
  final String title;
  final String category;
  final Map<String, String> categoryColor;
  final String description;
  final String duration;
  final String durationHours;
  final DateTime startDate;
  final String difficulty;
  final List<String> skills;
  final ProgramRewards rewards;
  final String? thumbnailUrl;
  final String organizationName;
  final int spotsAvailable;
  final int spotsRemaining;
  final bool isFeatured;
  final DateTime createdAt;

  Program({
    required this.id,
    required this.title,
    required this.category,
    required this.categoryColor,
    required this.description,
    required this.duration,
    required this.durationHours,
    required this.startDate,
    required this.difficulty,
    required this.skills,
    required this.rewards,
    this.thumbnailUrl,
    required this.organizationName,
    required this.spotsAvailable,
    required this.spotsRemaining,
    required this.isFeatured,
    required this.createdAt,
  });

  factory Program.fromJson(Map<String, dynamic> json) {
    return Program(
      id: json['id'] as String,
      title: json['title'] as String,
      category: json['category'] as String,
      categoryColor: Map<String, String>.from(json['categoryColor'] as Map),
      description: json['description'] as String,
      duration: json['duration'] as String,
      durationHours: json['durationHours'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      difficulty: json['difficulty'] as String,
      skills: List<String>.from(json['skills'] as List),
      rewards: ProgramRewards.fromJson(json['rewards'] as Map<String, dynamic>),
      thumbnailUrl: json['thumbnailUrl'] as String?,
      organizationName: json['organizationName'] as String,
      spotsAvailable: json['spotsAvailable'] as int,
      spotsRemaining: json['spotsRemaining'] as int,
      isFeatured: json['isFeatured'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'category': category,
      'categoryColor': categoryColor,
      'description': description,
      'duration': duration,
      'durationHours': durationHours,
      'startDate': startDate.toIso8601String(),
      'difficulty': difficulty,
      'skills': skills,
      'rewards': rewards.toJson(),
      'thumbnailUrl': thumbnailUrl,
      'organizationName': organizationName,
      'spotsAvailable': spotsAvailable,
      'spotsRemaining': spotsRemaining,
      'isFeatured': isFeatured,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  Color get categoryBgColor {
    return Color(int.parse(categoryColor['background']!.substring(1), radix: 16) + 0xFF000000);
  }

  Color get categoryTextColor {
    return Color(int.parse(categoryColor['text']!.substring(1), radix: 16) + 0xFF000000);
  }

  String get formattedStartDate {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return '${months[startDate.month - 1]} ${startDate.day}';
  }

  bool get isAlmostFull {
    return (spotsRemaining / spotsAvailable) < 0.2;
  }
}

class ProgramRewards {
  final bool badge;
  final int points;
  final bool certificate;

  ProgramRewards({
    required this.badge,
    required this.points,
    required this.certificate,
  });

  factory ProgramRewards.fromJson(Map<String, dynamic> json) {
    return ProgramRewards(
      badge: json['badge'] as bool,
      points: json['points'] as int,
      certificate: json['certificate'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'badge': badge,
      'points': points,
      'certificate': certificate,
    };
  }
}