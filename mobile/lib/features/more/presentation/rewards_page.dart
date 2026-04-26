import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/models/app_models.dart';
import '../../../shared/state/app_scope.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/soft_card.dart';

class RewardsPage extends StatelessWidget {
  const RewardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = AppScope.of(context).contentRepository;
    final badges = repository.badges();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Recompenses',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          SoftCard(
            backgroundColor: AppColors.primaryDark,
            border: const Border.fromBorderSide(BorderSide.none),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'NIVEAU ACTUEL',
                  style: TextStyle(
                    color: Color(0xCCFFFFFF),
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  repository.profileMetrics().first.value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Continuez vos scans et vos gestes eco-responsables pour debloquer de nouveaux badges.',
                  style: TextStyle(
                    color: Color(0xD9FFFFFF),
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Badges obtenus'),
          const SizedBox(height: 16),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              for (final badge in badges) _RewardBadgeCard(badge: badge),
            ],
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Prochaines recompenses'),
          const SizedBox(height: 16),
          for (final reward in _rewardMilestones) ...[
            _RewardMilestoneTile(milestone: reward),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _RewardBadgeCard extends StatelessWidget {
  const _RewardBadgeCard({required this.badge});

  final BadgeItem badge;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: SoftCard(
        backgroundColor: badge.dimmed ? AppColors.surfaceMuted : AppColors.surface,
        child: Column(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: badge.backgroundColor,
                shape: BoxShape.circle,
              ),
              child: Icon(badge.icon, color: badge.iconColor),
            ),
            const SizedBox(height: 12),
            Text(
              badge.label,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RewardMilestoneTile extends StatelessWidget {
  const _RewardMilestoneTile({required this.milestone});

  final _MilestoneData milestone;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      backgroundColor: AppColors.surfaceMuted,
      border: const Border.fromBorderSide(BorderSide.none),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(milestone.icon, color: AppColors.primary),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  milestone.title,
                  style: const TextStyle(
                    color: AppColors.primaryDark,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  milestone.subtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          Text(
            milestone.progress,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _MilestoneData {
  const _MilestoneData({
    required this.title,
    required this.subtitle,
    required this.progress,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final String progress;
  final IconData icon;
}

const List<_MilestoneData> _rewardMilestones = [
  _MilestoneData(
    title: 'Badge Tri Expert',
    subtitle: 'Atteignez 75 scans recyclables valides.',
    progress: '52/75',
    icon: Icons.workspace_premium_outlined,
  ),
  _MilestoneData(
    title: 'Collecte locale',
    subtitle: 'Visitez 3 centres de recyclage recommandes.',
    progress: '1/3',
    icon: Icons.map_outlined,
  ),
  _MilestoneData(
    title: 'Serie hebdomadaire',
    subtitle: 'Scanner un objet chaque jour pendant 7 jours.',
    progress: '4/7',
    icon: Icons.local_fire_department_outlined,
  ),
];
