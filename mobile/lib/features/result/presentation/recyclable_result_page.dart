import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/models/prediction_result.dart';

class RecyclableResultPage extends StatelessWidget {
  const RecyclableResultPage({
    super.key,
    this.prediction,
  });

  final PredictionResult? prediction;

  @override
  Widget build(BuildContext context) {
    final result =
        prediction ??
        const PredictionResult(
          itemName: 'Bouteille plastique PET',
          category: 'recyclable',
          confidence: 0.98,
          disposalBin: 'bac jaune',
          recommendation: 'Rincer legerement puis deposer dans le bac jaune.',
          source: 'mock',
          ocrText: 'PET 01',
        );

    final materialCode = (result.ocrText == null || result.ocrText!.trim().isEmpty)
        ? 'PET 01'
        : result.ocrText!.trim().toUpperCase();
    final binLabel = result.disposalBin.toUpperCase();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        titleSpacing: 16,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back, color: AppColors.primaryDark),
        ),
        title: const Row(
          children: [
            Icon(Icons.forest, color: AppColors.primary),
            SizedBox(width: 10),
            Text(
              'EcoRecycle',
              style: TextStyle(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.share_outlined, color: AppColors.primary),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: const Color(0xFFC8F0DC)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(18, 18, 18, 22),
                    child: Stack(
                      children: [
                        const Positioned(
                          right: 0,
                          top: 4,
                          child: Icon(
                            Icons.recycling_rounded,
                            size: 110,
                            color: AppColors.primarySoft,
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primarySoft,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: const Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.check_circle,
                                    size: 16,
                                    color: AppColors.primaryDark,
                                  ),
                                  SizedBox(width: 8),
                                  Text(
                                    'ANALYSE TERMINEE',
                                    style: TextStyle(
                                      color: AppColors.primaryDark,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 1.8,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'RECYCLABLE',
                              style: TextStyle(
                                color: AppColors.primaryDark,
                                fontSize: 50,
                                fontWeight: FontWeight.w900,
                                height: 0.95,
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Cet emballage peut etre valorise.',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 18,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              result.itemName,
                              style: const TextStyle(
                                color: AppColors.textSecondary,
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: const BoxDecoration(
                      color: Color(0xFF0FA06D),
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(28),
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 70,
                          height: 70,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFCC21),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.delete_outline,
                            color: AppColors.primaryDark,
                            size: 34,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Consigne de tri',
                                style: TextStyle(
                                  color: Color(0xD9FFFFFF),
                                  fontSize: 16,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                binLabel,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_rounded,
                          color: Color(0x80FFFFFF),
                          size: 34,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: _ResultMetricCard(
                    backgroundColor: Colors.white,
                    icon: Icons.co2_outlined,
                    iconBackground: AppColors.primarySoft,
                    title: 'CO2',
                    value: _co2Equivalent(result.confidence),
                    subtitle: 'CO2 economise\npar ce geste',
                    valueColor: AppColors.primaryDark,
                    subtitleColor: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _ResultMetricCard(
                    backgroundColor: AppColors.primaryDark,
                    icon: Icons.inventory_2_outlined,
                    iconBackground: Colors.white.withValues(alpha: 0.08),
                    title: 'COMPOSANT',
                    value: materialCode,
                    subtitle: 'Plastique haute\ndensite recyclable\na 100%',
                    valueColor: Colors.white,
                    subtitleColor: const Color(0xB7FFFFFF),
                    titleColor: const Color(0xFF8CE99A),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: const Color(0xFFC8F0DC)),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.fromLTRB(18, 18, 18, 14),
                    child: Row(
                      children: [
                        Icon(Icons.auto_awesome, color: AppColors.primary),
                        SizedBox(width: 10),
                        Text(
                          'Sa seconde vie',
                          style: TextStyle(
                            color: AppColors.primaryDark,
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 250,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF0E1A21), Color(0xFF2E7B72)],
                      ),
                    ),
                    child: CustomPaint(
                      painter: _FiberPainter(),
                      child: const SizedBox.expand(),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: const TextSpan(
                            style: TextStyle(
                              color: AppColors.textPrimary,
                              fontSize: 16,
                              height: 1.65,
                            ),
                            children: <TextSpan>[
                              TextSpan(
                                text:
                                    'Une fois trie, cet emballage est broye en paillettes, puis transforme en ',
                              ),
                              TextSpan(
                                text: 'nouvelles fibres textiles',
                                style: TextStyle(
                                  color: AppColors.primaryDark,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              TextSpan(
                                text: ' ou en mobilier urbain.',
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        const Row(
                          children: [
                            Icon(Icons.eco, color: AppColors.primary),
                            SizedBox(width: 10),
                            Text(
                              'Economie Circulaire engagee',
                              style: TextStyle(
                                color: AppColors.primary,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF111B33),
                borderRadius: BorderRadius.circular(26),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Le saviez-vous ?',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Pas besoin de laver votre emballage, il suffit de bien le vider pour qu il soit recycle.',
                          style: TextStyle(
                            color: Color(0xD9FFFFFF),
                            fontSize: 15,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.lightbulb,
                      color: Color(0xFF3EE4A7),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static String _co2Equivalent(double confidence) {
    final value = (0.3 + (confidence * 0.2));
    return '${value.toStringAsFixed(1)}kg';
  }
}

class _ResultMetricCard extends StatelessWidget {
  const _ResultMetricCard({
    required this.backgroundColor,
    required this.icon,
    required this.iconBackground,
    required this.title,
    required this.value,
    required this.subtitle,
    required this.valueColor,
    required this.subtitleColor,
    this.titleColor = AppColors.textSecondary,
  });

  final Color backgroundColor;
  final IconData icon;
  final Color iconBackground;
  final String title;
  final String value;
  final String subtitle;
  final Color valueColor;
  final Color subtitleColor;
  final Color titleColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(24),
        border: backgroundColor == Colors.white
            ? Border.all(color: const Color(0xFFC8F0DC))
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: iconBackground,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, color: valueColor == Colors.white ? Colors.white : AppColors.primary),
          ),
          const SizedBox(height: 20),
          Text(
            title,
            style: TextStyle(
              color: titleColor,
              fontSize: 12,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.6,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: 26,
              fontWeight: FontWeight.w900,
              height: 1.0,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: TextStyle(
              color: subtitleColor,
              fontSize: 14,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _FiberPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final basePaint = Paint()
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    for (int index = 0; index < 18; index++) {
      final y = size.height * 0.58 + (index * 8);
      basePaint.color = Color.lerp(
            const Color(0xFF9BE3D3),
            const Color(0xFF2E7B72),
            index / 18,
          ) ??
          const Color(0xFF2E7B72);
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y - 18),
        basePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
