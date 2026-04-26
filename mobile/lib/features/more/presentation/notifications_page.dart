import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FF),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: AppColors.primaryDark,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'EcoRecycle',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Notifications',
            style: TextStyle(
              color: Color(0xFF111827),
              fontSize: 34,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Restez informe de votre impact ecologique et de vos actions de tri.',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 17,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 36),
          const _NotificationSectionHeader(
            title: 'AUJOURD\'HUI',
            showStatusDot: true,
          ),
          const SizedBox(height: 18),
          const _NotificationLightCard(
            icon: Icons.delete_outline_rounded,
            title: 'Rappel de tri',
            timeLabel: 'Il y a 1h',
            message:
                'Collecte du Bac Jaune prevue ce soir a 19h00. N\'oubliez pas de le sortir !',
          ),
          const SizedBox(height: 18),
          const _NotificationDarkCard(),
          const SizedBox(height: 34),
          const _NotificationSectionHeader(title: 'CETTE SEMAINE'),
          const SizedBox(height: 18),
          const _NotificationWeeklySummaryCard(),
          const SizedBox(height: 18),
          const _NotificationMapCard(),
        ],
      ),
    );
  }
}

class _NotificationSectionHeader extends StatelessWidget {
  const _NotificationSectionHeader({
    required this.title,
    this.showStatusDot = false,
  });

  final String title;
  final bool showStatusDot;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppColors.primaryDark,
            fontSize: 14,
            fontWeight: FontWeight.w800,
            letterSpacing: 2.6,
          ),
        ),
        if (showStatusDot) ...[
          const Spacer(),
          Container(
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              color: Color(0xFF467F67),
              shape: BoxShape.circle,
            ),
          ),
        ],
      ],
    );
  }
}

class _NotificationLightCard extends StatelessWidget {
  const _NotificationLightCard({
    required this.icon,
    required this.title,
    required this.timeLabel,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String timeLabel;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFFE6E9F2)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFFD7F5E3),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, color: AppColors.primaryDark),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          color: Color(0xFF111827),
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      timeLabel,
                      style: const TextStyle(
                        color: Color(0xFF8C95A5),
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  message,
                  style: const TextStyle(
                    color: Color(0xFF202938),
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationDarkCard extends StatelessWidget {
  const _NotificationDarkCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
      decoration: BoxDecoration(
        color: const Color(0xFF337A57),
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(
            color: Color(0x18000000),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.workspace_premium_outlined,
                  color: Color(0xFFD6F3E4),
                ),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Nouveau badge proche',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        height: 1.25,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Plus que 3 scans pour debloquer le badge Expert Tri. Continuez vos efforts !',
                      style: TextStyle(
                        color: Color(0xD9FFFFFF),
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Il y a\n4h',
                textAlign: TextAlign.right,
                style: TextStyle(
                  color: Color(0xCCFFFFFF),
                  fontSize: 14,
                  height: 1.35,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: const LinearProgressIndicator(
              value: 0.78,
              minHeight: 10,
              backgroundColor: Color(0x55FFFFFF),
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationWeeklySummaryCard extends StatelessWidget {
  const _NotificationWeeklySummaryCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F4FF),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFFDCE4FA)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: const Color(0xFFD7F5E3),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.bar_chart_rounded, color: AppColors.primaryDark),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Bilan hebdomadaire',
                      style: TextStyle(
                        color: Color(0xFF111827),
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Felicitations ! Vous avez economise l\'equivalent de 14.2kg de CO2 cette semaine.',
                      style: TextStyle(
                        color: Color(0xFF202938),
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Hier',
                style: TextStyle(
                  color: Color(0xFF8C95A5),
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _NotificationBadgePill(label: '🏆 Record battu'),
              _NotificationBadgePill(label: '🌿 Eco-Héros'),
            ],
          ),
        ],
      ),
    );
  }
}

class _NotificationBadgePill extends StatelessWidget {
  const _NotificationBadgePill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFE0E5F2)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.primaryDark,
          fontSize: 14,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _NotificationMapCard extends StatelessWidget {
  const _NotificationMapCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFFE6E9F2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: const Color(0xFFD7F5E3),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(Icons.recycling_rounded, color: AppColors.primaryDark),
              ),
              const SizedBox(width: 16),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Centre recommande',
                      style: TextStyle(
                        color: Color(0xFF111827),
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Le centre "Eco-Relais" à 500m accepte désormais les emballages plastiques et cartons.',
                      style: TextStyle(
                        color: Color(0xFF202938),
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'Mar.14',
                style: TextStyle(
                  color: Color(0xFF8C95A5),
                  fontSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            height: 145,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF2A9D8F),
                  Color(0xFF72B27E),
                ],
              ),
            ),
            child: CustomPaint(
              painter: _MiniMapPainter(),
              child: const SizedBox.expand(),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.18)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.24)
      ..style = PaintingStyle.fill;

    for (double x = 16; x < size.width; x += 38) {
      canvas.drawLine(Offset(x, 0), Offset(x - 18, size.height), linePaint);
    }

    for (double y = 18; y < size.height; y += 28) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y + 10), linePaint);
    }

    final dots = [
      const Offset(42, 34),
      Offset(size.width * 0.42, size.height * 0.32),
      Offset(size.width * 0.68, size.height * 0.46),
      Offset(size.width * 0.78, size.height * 0.72),
      Offset(size.width * 0.26, size.height * 0.74),
    ];

    for (final dot in dots) {
      canvas.drawCircle(dot, 4, dotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
