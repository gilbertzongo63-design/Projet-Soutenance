import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../models/app_models.dart';

class MockData {
  static const String appName = 'EcoRecycle';
  static const String userName = 'Julian Thorne';
  static const String welcomeName = 'Julian';
  static const String userSubtitle = 'Eco-Guardian Since 2023';
  static const String welcomeMessage = "You're making a difference today.";
  static const String communitySummary =
      'Votre communaute a detourne 4.2 tonnes de plastique cette semaine.';

  static const List<ImpactStat> homeStats = [
    ImpactStat(
      label: 'CO2 SAVED',
      value: '14.2 kg',
      badge: '+12%',
      icon: Icons.co2,
      highlight: true,
    ),
    ImpactStat(
      label: 'RECYCLED',
      value: '52 units',
      badge: '+8%',
      icon: Icons.recycling,
    ),
  ];

  static const List<QuickActionItem> quickActions = [
    QuickActionItem(label: 'CENTERS', icon: Icons.map_outlined),
    QuickActionItem(label: 'GUIDES', icon: Icons.menu_book_outlined),
    QuickActionItem(label: 'REWARDS', icon: Icons.card_giftcard_outlined),
  ];

  static const List<ActivityEntry> recentActivities = [
    ActivityEntry(
      title: 'Plastic Bottles',
      subtitle: 'Central Drop-off Point',
      timeLabel: '2h ago',
      pointsLabel: '+15 pts',
      icon: Icons.wine_bar_outlined,
      kind: ActivityKind.recyclable,
    ),
    ActivityEntry(
      title: 'Newspapers & Cardboard',
      subtitle: 'Residential Collection',
      timeLabel: 'Yesterday',
      pointsLabel: '+8 pts',
      icon: Icons.newspaper_outlined,
      kind: ActivityKind.recyclable,
    ),
    ActivityEntry(
      title: 'Reusable Bag Usage',
      subtitle: 'Green Grocers Ltd',
      timeLabel: 'Dec 12',
      pointsLabel: '+5 pts',
      icon: Icons.shopping_bag_outlined,
      kind: ActivityKind.reused,
    ),
  ];

  static const ImpactSummary historySummary = ImpactSummary(
    totalSorted: '45 objets tries',
    recyclableRate: 65,
    reusedRate: 20,
    nonRecyclableRate: 15,
  );

  static const List<HistorySectionData> historySections = [
    HistorySectionData(
      title: "Aujourd'hui",
      entries: [
        ActivityEntry(
          title: 'Bouteille Plastique PET',
          subtitle: 'Bac Jaune',
          timeLabel: '14:20',
          pointsLabel: '+15 pts',
          icon: Icons.local_drink_outlined,
          kind: ActivityKind.recyclable,
        ),
        ActivityEntry(
          title: 'Boite Pizza',
          subtitle: 'Bac Noir',
          timeLabel: '12:05',
          pointsLabel: 'Tri refuse',
          icon: Icons.inventory_2_outlined,
          kind: ActivityKind.nonRecyclable,
        ),
      ],
    ),
    HistorySectionData(
      title: 'Hier',
      entries: [
        ActivityEntry(
          title: 'Bocal en Verre',
          subtitle: 'Reutilise',
          timeLabel: '18:30',
          pointsLabel: '+9 pts',
          icon: Icons.kitchen_outlined,
          kind: ActivityKind.reused,
        ),
        ActivityEntry(
          title: 'Canette Aluminium',
          subtitle: 'Bac Jaune',
          timeLabel: '15:45',
          pointsLabel: '+11 pts',
          icon: Icons.recycling_outlined,
          kind: ActivityKind.recyclable,
        ),
      ],
    ),
  ];

  static const List<ProfileMetric> profileMetrics = [
    ProfileMetric(
      title: 'Current Rank',
      value: 'Elite',
      icon: Icons.military_tech,
      dark: true,
    ),
    ProfileMetric(
      title: 'CO2 Saved',
      value: '42.8kg',
      icon: Icons.public,
    ),
  ];

  static const List<BadgeItem> badges = [
    BadgeItem(
      label: 'Zero Waste Hero',
      icon: Icons.recycling,
      backgroundColor: Color(0x3300A63E),
      iconColor: AppColors.primary,
    ),
    BadgeItem(
      label: 'Eco Guardian',
      icon: Icons.forest,
      backgroundColor: Color(0x335B222E),
      iconColor: Color(0xFFFAA5B2),
    ),
    BadgeItem(
      label: 'Water Saver',
      icon: Icons.water_drop_outlined,
      backgroundColor: Color(0xFFE2E8F0),
      iconColor: AppColors.textSecondary,
      dimmed: true,
    ),
  ];

  static const List<SettingItem> settings = [
    SettingItem(label: 'Informations personnelles', icon: Icons.person_outline),
    SettingItem(
      label: 'Preferences de notification',
      icon: Icons.notifications_active_outlined,
    ),
    SettingItem(
      label: 'Securite et confidentialite',
      icon: Icons.security_outlined,
    ),
    SettingItem(label: 'Se deconnecter', icon: Icons.logout, danger: true),
  ];

  static const List<LeaderboardEntry> leaderboard = [
    LeaderboardEntry(rank: '1st', name: 'Elena Russo', points: '12.4k Eco-Points'),
    LeaderboardEntry(rank: '2nd', name: 'Marcus Thorne', points: '9.8k Points'),
    LeaderboardEntry(rank: '3rd', name: 'Sarah Jenkins', points: '8.2k Points'),
  ];

  static const List<ChallengeItem> challenges = [
    ChallengeItem(
      level: 'Intermediaire',
      title: 'Bottle to Planter',
      description:
          'Transformez des bouteilles PET en jardins verticaux suspendus.',
      points: '+450 points',
    ),
    ChallengeItem(
      level: 'Debutant',
      title: 'Glass Jar lanterns',
      description:
          'Creez une lumiere d\'ambiance avec des bocaux en verre reutilises.',
      points: '+200 points',
    ),
  ];

  static const List<FeedPost> posts = [
    FeedPost(
      author: 'Claire Fontaine',
      time: '2h ago',
      content:
          "Just completed the 'Textile Totes' challenge! No more plastic bags at the market for me.",
      likes: '2.4k',
      comments: '84',
      withImage: true,
    ),
  ];
}
