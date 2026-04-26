import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/models/prediction_result.dart';

class NonRecyclableResultPage extends StatelessWidget {
  const NonRecyclableResultPage({
    super.key,
    this.prediction,
  });

  final PredictionResult? prediction;

  @override
  Widget build(BuildContext context) {
    final result =
        prediction ??
        const PredictionResult(
          itemName: 'Boite pizza souillee',
          category: 'non_recyclable',
          confidence: 0.91,
          disposalBin: 'bac noir',
          recommendation: 'Deposez dans les dechets menagers.',
          source: 'mock',
          ocrText: null,
        );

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
            icon: const Icon(Icons.search, color: AppColors.primary),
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
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0F000000),
                    blurRadius: 16,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 190,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Color(0xFF9E6C3B), Color(0xFFF6DDBB)],
                      ),
                    ),
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(painter: _PizzaBoxPainter()),
                        ),
                        Positioned(
                          left: 24,
                          bottom: 18,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF436A),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: const Text(
                              'NON-RECYCLABLE',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.3,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'NON-\nRECYCLABLE',
                          style: TextStyle(
                            color: Color(0xFF111B33),
                            fontSize: 46,
                            fontWeight: FontWeight.w900,
                            height: 0.96,
                          ),
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Cet objet ne peut pas etre traite par la filiere classique de recyclage.',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 18,
                            height: 1.45,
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
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'OU LE JETER ?',
                          style: TextStyle(
                            color: Color(0xFF97A3C2),
                            fontSize: 12,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.4,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _binLabel(result.disposalBin),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            height: 1.25,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 18),
                  Container(
                    width: 72,
                    height: 72,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      Icons.delete_outline,
                      color: Color(0xFF35E0AA),
                      size: 34,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            _ContentCard(
              icon: Icons.question_mark_rounded,
              iconBackground: const Color(0xFFFFF3D8),
              iconColor: const Color(0xFFD97706),
              title: 'Pourquoi ?',
              child: RichText(
                text: const TextSpan(
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    height: 1.7,
                  ),
                  children: [
                    TextSpan(
                      text:
                          'Les residus de nourriture et les ',
                    ),
                    TextSpan(
                      text: 'taches de graisse',
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                    TextSpan(
                      text:
                          ' impregnent les fibres du carton. Cette contamination rend la separation des fibres impossible lors du recyclage industriel.',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            const _ContentCard(
              icon: Icons.eco,
              iconBackground: Color(0xFFCFF6E6),
              iconColor: AppColors.primary,
              title: 'Alternative',
              backgroundColor: Color(0xFFE8FAF1),
              borderColor: Color(0xFFC8F0DC),
              child: Text(
                'Si le carton est brut et non pellicule, vous pouvez le decouper en petits morceaux pour le compostage. La graisse ne gene pas le processus naturel de decomposition organique.',
                style: TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 16,
                  height: 1.7,
                ),
              ),
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Le saviez-vous ?',
                    style: TextStyle(
                      color: Color(0xFF111B33),
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _didYouKnowText(result.confidence),
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      height: 1.7,
                    ),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFF1F5F9),
                        foregroundColor: const Color(0xFF111B33),
                      ),
                      child: const Text('Voir les consignes locales'),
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

  static String _binLabel(String disposalBin) {
    final normalized = disposalBin.toLowerCase();
    if (normalized.contains('noir')) {
      return 'DECHETS MENAGERS\n(BAC NOIR)';
    }
    return disposalBin.toUpperCase();
  }

  static String _didYouKnowText(double confidence) {
    if (confidence >= 0.9) {
      return 'Un seul emballage souille peut contaminer tout un bac de recyclage propre. En cas de doute, privilegiez le bac noir pour eviter de gacher le tri des autres.';
    }

    return 'En cas d objet souille ou composite, il vaut mieux verifier la consigne locale avant de le deposer dans une filiere recyclable.';
  }
}

class _ContentCard extends StatelessWidget {
  const _ContentCard({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    required this.child,
    this.backgroundColor = Colors.white,
    this.borderColor,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final Widget child;
  final Color backgroundColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: borderColor ?? AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: iconBackground,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, color: iconColor),
              ),
              const SizedBox(width: 14),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF111B33),
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}

class _PizzaBoxPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final boxPaint = Paint()..color = const Color(0xFFE5C089);
    final greasePaint = Paint()..color = const Color(0x66A35A18);
    final crustPaint = Paint()..color = const Color(0xFFD49149);
    final cheesePaint = Paint()..color = const Color(0xFFF9C74F);
    final saucePaint = Paint()..color = const Color(0xFFD94B30);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(18, 16, size.width - 36, size.height - 34),
        const Radius.circular(22),
      ),
      boxPaint,
    );

    canvas.drawOval(
      Rect.fromLTWH(size.width * 0.14, size.height * 0.54, 62, 22),
      greasePaint,
    );
    canvas.drawOval(
      Rect.fromLTWH(size.width * 0.54, size.height * 0.62, 74, 26),
      greasePaint,
    );

    final pizzaPath = Path()
      ..moveTo(size.width * 0.45, 34)
      ..lineTo(size.width * 0.74, 44)
      ..lineTo(size.width * 0.6, size.height * 0.56)
      ..close();
    canvas.drawPath(pizzaPath, cheesePaint);

    final crustPath = Path()
      ..moveTo(size.width * 0.45, 34)
      ..quadraticBezierTo(
        size.width * 0.6,
        18,
        size.width * 0.74,
        44,
      );
    canvas.drawPath(
      crustPath,
      crustPaint
        ..style = PaintingStyle.stroke
        ..strokeWidth = 15
        ..strokeCap = StrokeCap.round,
    );

    canvas.drawCircle(Offset(size.width * 0.6, size.height * 0.28), 11, saucePaint);
    canvas.drawCircle(Offset(size.width * 0.67, size.height * 0.4), 10, saucePaint);
    canvas.drawCircle(Offset(size.width * 0.55, size.height * 0.44), 8, saucePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
