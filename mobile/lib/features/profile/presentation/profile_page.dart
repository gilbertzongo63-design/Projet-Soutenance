import 'package:flutter/material.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/app_models.dart';
import '../../../shared/state/app_scope.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/soft_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final scope = AppScope.of(context);
    final repository = scope.contentRepository;
    final currentUser = scope.authController.currentUser;
    final metrics = repository.profileMetrics();
    final badges = repository.badges();
    final settings = repository.settings();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Profil',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.helpAbout),
            icon: const Icon(Icons.menu_open, color: AppColors.primary),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          _ProfileHeader(
            userName: currentUser?.fullName ?? repository.userName,
            userSubtitle: currentUser?.email ?? repository.userSubtitle,
          ),
          const SizedBox(height: 28),
          _ImpactGrid(metrics: metrics),
          const SizedBox(height: 28),
          SectionHeader(
            title: 'Eco-Badges',
            actionLabel: 'Voir tout',
            onActionTap: () =>
                Navigator.of(context).pushNamed(AppRoutes.rewards),
          ),
          const SizedBox(height: 16),
          _BadgesRow(items: badges),
          const SizedBox(height: 28),
          const SectionHeader(title: 'Parametres du compte'),
          const SizedBox(height: 16),
          for (int index = 0; index < settings.length; index++) ...[
            _SettingTile(
              item: settings[index],
              onTap: () => _openSetting(context, settings[index]),
            ),
            if (index < settings.length - 1) const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }

  Future<void> _openSetting(BuildContext context, SettingItem item) async {
    if (item.danger) {
      final navigator = Navigator.of(context);
      await AppScope.of(context).authController.signOut();
      navigator.pushNamedAndRemoveUntil(
        AppRoutes.auth,
        (route) => false,
      );
      return;
    }

    if (item.label.contains('notification')) {
      Navigator.of(context).pushNamed(AppRoutes.notifications);
      return;
    }

    Navigator.of(context).pushNamed(AppRoutes.settings);
  }
}

class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({
    required this.userName,
    required this.userSubtitle,
  });

  final String userName;
  final String userSubtitle;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Stack(
            children: [
              Container(
                width: 104,
                height: 104,
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.primary, AppColors.primaryDark],
                  ),
                ),
                child: Container(
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 52,
                    color: AppColors.primary,
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.surface, width: 3),
                  ),
                  child: const Icon(Icons.verified, color: Colors.white, size: 18),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            userName,
            style: const TextStyle(
              color: AppColors.primaryDark,
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            userSubtitle,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _ImpactGrid extends StatelessWidget {
  const _ImpactGrid({required this.metrics});

  final List<ProfileMetric> metrics;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SoftCard(
          backgroundColor: AppColors.surfaceMuted,
          border: Border.fromBorderSide(BorderSide.none),
          child: SizedBox(
            height: 170,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'TOTAL IMPACT',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                      ),
                    ),
                    Icon(Icons.eco, color: AppColors.primary),
                  ],
                ),
                Spacer(),
                Text(
                  '12,450',
                  style: TextStyle(
                    color: AppColors.primaryDark,
                    fontSize: 48,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'XP points gagnes',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Expanded(child: _ImpactMiniCard(metric: metrics[0])),
            const SizedBox(width: 14),
            Expanded(child: _ImpactMiniCard(metric: metrics[1])),
          ],
        ),
      ],
    );
  }
}

class _ImpactMiniCard extends StatelessWidget {
  const _ImpactMiniCard({required this.metric});

  final ProfileMetric metric;

  @override
  Widget build(BuildContext context) {
    final bg = metric.dark ? AppColors.primaryDark : AppColors.surfaceMuted;
    final fg = metric.dark ? Colors.white : AppColors.primaryDark;
    final sub = metric.dark ? Colors.white70 : AppColors.textSecondary;

    return SoftCard(
      backgroundColor: bg,
      border: const Border.fromBorderSide(BorderSide.none),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            metric.icon,
            color: metric.dark ? AppColors.accent : AppColors.primary,
            size: 30,
          ),
          const SizedBox(height: 18),
          Text(
            metric.title,
            style: TextStyle(
              color: sub,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            metric.value,
            style: TextStyle(
              color: fg,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _BadgesRow extends StatelessWidget {
  const _BadgesRow({required this.items});

  final List<BadgeItem> items;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 142,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (int index = 0; index < items.length; index++) ...[
              _BadgeCard(item: items[index]),
              if (index < items.length - 1) const SizedBox(width: 14),
            ],
          ],
        ),
      ),
    );
  }
}

class _BadgeCard extends StatelessWidget {
  const _BadgeCard({required this.item});

  final BadgeItem item;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: item.dimmed ? 0.55 : 1,
      child: SoftCard(
        backgroundColor: AppColors.surfaceMuted,
        border: const Border.fromBorderSide(BorderSide.none),
        child: SizedBox(
          width: 120,
          child: Column(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: item.backgroundColor,
                  shape: BoxShape.circle,
                ),
                child: Icon(item.icon, color: item.iconColor),
              ),
              const SizedBox(height: 14),
              Text(
                item.label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  const _SettingTile({
    required this.item,
    required this.onTap,
  });

  final SettingItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconColor = item.danger ? const Color(0xFFBA1A1A) : AppColors.primary;
    final textColor = item.danger ? const Color(0xFFBA1A1A) : AppColors.textPrimary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: SoftCard(
        backgroundColor: AppColors.surfaceMuted,
        border: const Border.fromBorderSide(BorderSide.none),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(item.icon, color: iconColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                item.label,
                style: TextStyle(
                  color: textColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (!item.danger)
              const Icon(Icons.chevron_right, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }
}
