import 'package:flutter/material.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/app_models.dart';
import '../../../shared/state/app_scope.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/soft_card.dart';

class ImpactPage extends StatelessWidget {
  const ImpactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = AppScope.of(context).contentRepository;
    final summary = repository.historySummary();
    final badges = repository.badges();
    final entries = repository.historySections().expand((group) => group.entries).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Impact',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.notifications),
            icon: const Icon(Icons.notifications_none, color: AppColors.primary),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.profile),
            icon: const Icon(Icons.person_outline, color: AppColors.primary),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          _ImpactHero(summary: summary),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: _ImpactMiniCard(
                  title: 'Historique',
                  value: summary.totalSorted,
                  icon: Icons.history_rounded,
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.history),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: _ImpactMiniCard(
                  title: 'Recompenses',
                  value: '${badges.where((badge) => !badge.dimmed).length} badges',
                  icon: Icons.workspace_premium_outlined,
                  onTap: () => Navigator.of(context).pushNamed(AppRoutes.rewards),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Derniers scans',
            actionLabel: 'Voir tout',
            onActionTap: () => Navigator.of(context).pushNamed(AppRoutes.history),
          ),
          const SizedBox(height: 14),
          for (final entry in entries.take(4)) ...[
            _ImpactEntryTile(
              entry: entry,
              onTap: () => Navigator.of(context).pushNamed(
                AppRoutes.scanDetail,
                arguments: entry,
              ),
            ),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 24),
          const SectionHeader(title: 'Badges recents'),
          const SizedBox(height: 14),
          SizedBox(
            height: 148,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: badges.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) => _BadgePreviewCard(badge: badges[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImpactHero extends StatelessWidget {
  const _ImpactHero({required this.summary});

  final ImpactSummary summary;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      backgroundColor: AppColors.primaryDark,
      border: const Border.fromBorderSide(BorderSide.none),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'IMPACT GLOBAL',
            style: TextStyle(
              color: Color(0xCCFFFFFF),
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            summary.totalSorted,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Suivi de vos scans, de vos points et de vos bonnes pratiques de tri.',
            style: TextStyle(
              color: Color(0xD9FFFFFF),
              fontSize: 15,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: SizedBox(
              height: 12,
              child: Row(
                children: [
                  Expanded(
                    flex: summary.recyclableRate,
                    child: Container(color: AppColors.accent),
                  ),
                  Expanded(
                    flex: summary.reusedRate,
                    child: Container(color: const Color(0xFF8CE3A6)),
                  ),
                  Expanded(
                    flex: summary.nonRecyclableRate,
                    child: Container(color: const Color(0xFFFFB2BD)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              _ImpactLegendItem(
                label: 'Recyclable',
                color: AppColors.accent,
              ),
              _ImpactLegendItem(
                label: 'Reutilise',
                color: Color(0xFF8CE3A6),
              ),
              _ImpactLegendItem(
                label: 'Bac noir',
                color: Color(0xFFFFB2BD),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ImpactLegendItem extends StatelessWidget {
  const _ImpactLegendItem({
    required this.label,
    required this.color,
  });

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 11,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class _ImpactMiniCard extends StatelessWidget {
  const _ImpactMiniCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: SoftCard(
        backgroundColor: AppColors.surfaceMuted,
        border: const Border.fromBorderSide(BorderSide.none),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.primary, size: 28),
            const SizedBox(height: 18),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                color: AppColors.primaryDark,
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImpactEntryTile extends StatelessWidget {
  const _ImpactEntryTile({
    required this.entry,
    required this.onTap,
  });

  final ActivityEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: SoftCard(
        backgroundColor: AppColors.surface,
        child: Row(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: AppColors.surfaceMuted,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(entry.icon, color: AppColors.primary),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.title,
                    style: const TextStyle(
                      color: AppColors.primaryDark,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${entry.subtitle}  •  ${entry.timeLabel}',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Text(
              entry.pointsLabel,
              style: const TextStyle(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BadgePreviewCard extends StatelessWidget {
  const _BadgePreviewCard({required this.badge});

  final BadgeItem badge;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 118,
      child: SoftCard(
        backgroundColor: badge.dimmed ? AppColors.surfaceMuted : AppColors.surface,
        border: const Border.fromBorderSide(BorderSide.none),
        padding: const EdgeInsets.fromLTRB(14, 18, 14, 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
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
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.primaryDark,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                height: 1.25,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
