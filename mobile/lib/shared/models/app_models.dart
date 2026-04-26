import 'package:flutter/material.dart';

enum ActivityKind { recyclable, nonRecyclable, reused }

class ImpactStat {
  const ImpactStat({
    required this.label,
    required this.value,
    required this.badge,
    required this.icon,
    this.highlight = false,
  });

  final String label;
  final String value;
  final String badge;
  final IconData icon;
  final bool highlight;
}

class QuickActionItem {
  const QuickActionItem({
    required this.label,
    required this.icon,
  });

  final String label;
  final IconData icon;
}

class ActivityEntry {
  const ActivityEntry({
    required this.title,
    required this.subtitle,
    required this.timeLabel,
    required this.pointsLabel,
    required this.icon,
    required this.kind,
  });

  final String title;
  final String subtitle;
  final String timeLabel;
  final String pointsLabel;
  final IconData icon;
  final ActivityKind kind;
}

class ImpactSummary {
  const ImpactSummary({
    required this.totalSorted,
    required this.recyclableRate,
    required this.reusedRate,
    required this.nonRecyclableRate,
  });

  final String totalSorted;
  final int recyclableRate;
  final int reusedRate;
  final int nonRecyclableRate;
}

class HistorySectionData {
  const HistorySectionData({
    required this.title,
    required this.entries,
  });

  final String title;
  final List<ActivityEntry> entries;
}

class ProfileMetric {
  const ProfileMetric({
    required this.title,
    required this.value,
    required this.icon,
    this.dark = false,
  });

  final String title;
  final String value;
  final IconData icon;
  final bool dark;
}

class BadgeItem {
  const BadgeItem({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    this.dimmed = false,
  });

  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final bool dimmed;
}

class SettingItem {
  const SettingItem({
    required this.label,
    required this.icon,
    this.danger = false,
  });

  final String label;
  final IconData icon;
  final bool danger;
}

class LeaderboardEntry {
  const LeaderboardEntry({
    required this.rank,
    required this.name,
    required this.points,
  });

  final String rank;
  final String name;
  final String points;
}

class ChallengeItem {
  const ChallengeItem({
    required this.level,
    required this.title,
    required this.description,
    required this.points,
  });

  final String level;
  final String title;
  final String description;
  final String points;
}

class FeedPost {
  const FeedPost({
    required this.author,
    required this.time,
    required this.content,
    required this.likes,
    required this.comments,
    this.withImage = false,
  });

  final String author;
  final String time;
  final String content;
  final String likes;
  final String comments;
  final bool withImage;
}
