import 'package:flutter/material.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/app_models.dart';
import '../../../shared/state/app_scope.dart';
import '../../../shared/state/app_strings.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.onOpenScanner,
  });

  final VoidCallback onOpenScanner;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scope = AppScope.of(context);
    final repository = scope.contentRepository;
    final currentUser = scope.authController.currentUser;
    final displayName = currentUser?.fullName.trim().isNotEmpty == true
        ? currentUser!.fullName.trim().split(RegExp(r'\s+')).first
        : repository.welcomeName;
    final strings = AppStrings.of(context);
    final stats = repository.homeStats();
    final quickActions = repository.quickActions();
    final recentActivities = repository.recentActivities();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          repository.appName,
          style: const TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.w800,
          ),
        ),
        leading: const Padding(
          padding: EdgeInsets.all(10),
          child: CircleAvatar(
            backgroundColor: Color(0xFFE9A46B),
            child: Icon(Icons.person, color: Colors.white),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () =>
                Navigator.of(context).pushNamed(AppRoutes.notifications),
            icon: const Badge(
              smallSize: 10,
              child: Icon(Icons.notifications_none),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          children: [
            Text(
              '${strings.homeGreeting}, $displayName!',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              repository.welcomeMessage,
              style: theme.textTheme.titleMedium?.copyWith(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                for (int index = 0; index < stats.length; index++) ...[
                  Expanded(child: _StatCard(stat: stats[index])),
                  if (index < stats.length - 1) const SizedBox(width: 16),
                ],
              ],
            ),
            const SizedBox(height: 24),
            InkWell(
              onTap: onOpenScanner,
              borderRadius: BorderRadius.circular(28),
              child: Ink(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(28),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x331F5F2C),
                      blurRadius: 24,
                      offset: Offset(0, 12),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: const Icon(
                        Icons.center_focus_strong,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            strings.scanRecyclable,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            strings.scanSubtitle,
                            style: const TextStyle(
                              color: Color(0xD9FFFFFF),
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: Colors.white, size: 34),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                for (int index = 0; index < quickActions.length; index++) ...[
                  Expanded(
                    child: _QuickActionCard(
                      item: quickActions[index],
                      onTap: () => _openQuickAction(context, quickActions[index]),
                    ),
                  ),
                  if (index < quickActions.length - 1) const SizedBox(width: 16),
                ],
              ],
            ),
            const SizedBox(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(strings.recentActivity, style: theme.textTheme.titleLarge),
                TextButton(
                  onPressed: () =>
                      Navigator.of(context).pushNamed(AppRoutes.history),
                  child: Text(
                    strings.viewAll,
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (int index = 0; index < recentActivities.length; index++) ...[
              _ActivityTile(
                entry: recentActivities[index],
                onTap: () => Navigator.of(context).pushNamed(
                  AppRoutes.scanDetail,
                  arguments: recentActivities[index],
                ),
              ),
              if (index < recentActivities.length - 1)
                const SizedBox(height: 14),
            ],
          ],
        ),
      ),
    );
  }

  void _openQuickAction(BuildContext context, QuickActionItem item) {
    final route = switch (item.label) {
      'CENTERS' => AppRoutes.points,
      'GUIDES' => AppRoutes.sortingGuides,
      'REWARDS' => AppRoutes.rewards,
      _ => AppRoutes.home,
    };

    Navigator.of(context).pushNamed(route);
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.stat});

  final ImpactStat stat;

  @override
  Widget build(BuildContext context) {
    final background = stat.highlight ? AppColors.primary : AppColors.surface;
    final foreground = stat.highlight ? Colors.white : AppColors.textPrimary;
    final subtitle = stat.highlight ? Colors.white70 : AppColors.textSecondary;

    return Container(
      height: 180,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(24),
        border: stat.highlight ? null : Border.all(color: AppColors.border),
        boxShadow: stat.highlight
            ? const [
                BoxShadow(
                  color: Color(0x331F5F2C),
                  blurRadius: 24,
                  offset: Offset(0, 10),
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(
                stat.icon,
                color: stat.highlight ? AppColors.accent : AppColors.primary,
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: stat.highlight
                      ? Colors.white.withValues(alpha: 0.18)
                      : AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  stat.badge,
                  style: TextStyle(
                    color: stat.highlight ? Colors.white : AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const Spacer(),
          Text(
            stat.label,
            style: TextStyle(
              color: subtitle,
              fontWeight: FontWeight.w600,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            stat.value,
            style: TextStyle(
              color: foreground,
              fontSize: 26,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.item,
    required this.onTap,
  });

  final QuickActionItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item.icon, size: 40, color: AppColors.primary),
            const SizedBox(height: 18),
            Text(
              item.label,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActivityTile extends StatelessWidget {
  const _ActivityTile({
    required this.entry,
    required this.onTap,
  });

  final ActivityEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(entry.icon, color: AppColors.primary, size: 30),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    entry.subtitle,
                    style: const TextStyle(
                      fontSize: 16,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  entry.pointsLabel,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  entry.timeLabel,
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
