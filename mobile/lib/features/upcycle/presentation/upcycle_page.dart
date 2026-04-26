import 'package:flutter/material.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/app_models.dart';
import '../../../shared/state/app_scope.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/soft_card.dart';

class UpcyclePage extends StatelessWidget {
  const UpcyclePage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = AppScope.of(context).contentRepository;
    final challenge = repository.challenges().first;
    final feedPost = repository.posts().first;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Upcycle',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.helpAbout),
            icon: const Icon(Icons.info_outline, color: AppColors.primary),
            tooltip: 'A propos du projet',
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        children: [
          _UpcycleHeroCard(challenge: challenge),
          const SizedBox(height: 22),
          const _ImpactBenefitCard(),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Materiaux necessaires'),
          const SizedBox(height: 14),
          const _MaterialsCard(),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Etapes de creation'),
          const SizedBox(height: 14),
          const _StepsCard(),
          const SizedBox(height: 22),
          const SectionHeader(title: 'Inspiration communaute'),
          const SizedBox(height: 14),
          _CommunityInspirationCard(post: feedPost),
          const SizedBox(height: 22),
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Projet valide. +150 points simules.'),
                ),
              );
            },
            icon: const Icon(Icons.check_circle_outline),
            label: const Text('J ai termine ce projet'),
          ),
        ],
      ),
    );
  }
}

class _UpcycleHeroCard extends StatelessWidget {
  const _UpcycleHeroCard({required this.challenge});

  final ChallengeItem challenge;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      padding: EdgeInsets.zero,
      border: const Border.fromBorderSide(BorderSide.none),
      child: Container(
        height: 236,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A1A1A), Color(0xFF3A2B1F)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  challenge.level.toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                challenge.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                challenge.description,
                style: const TextStyle(
                  color: Color(0xD9FFFFFF),
                  fontSize: 15,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ImpactBenefitCard extends StatelessWidget {
  const _ImpactBenefitCard();

  @override
  Widget build(BuildContext context) {
    return const SoftCard(
      backgroundColor: Color(0xFF119C6B),
      border: Border.fromBorderSide(BorderSide.none),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.eco_outlined, color: Colors.white, size: 28),
          SizedBox(height: 22),
          Text(
            'Impact Ecologique',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w900,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Economie de CO2 estimee pour ce projet d upcycling.',
            style: TextStyle(
              color: Color(0xD9FFFFFF),
              fontSize: 15,
              height: 1.4,
            ),
          ),
          SizedBox(height: 20),
          Text(
            '2.4 kg CO2',
            style: TextStyle(
              color: Colors.white,
              fontSize: 38,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _MaterialsCard extends StatelessWidget {
  const _MaterialsCard();

  @override
  Widget build(BuildContext context) {
    return const SoftCard(
      backgroundColor: AppColors.surface,
      child: Column(
        children: [
          _MaterialTile(icon: Icons.wine_bar_outlined, label: 'Bocal'),
          SizedBox(height: 12),
          _MaterialTile(icon: Icons.lightbulb_outline, label: 'Douille'),
          SizedBox(height: 12),
          _MaterialTile(icon: Icons.cable_outlined, label: 'Cable'),
        ],
      ),
    );
  }
}

class _MaterialTile extends StatelessWidget {
  const _MaterialTile({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: AppColors.primary),
          ),
          const SizedBox(width: 14),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.primaryDark,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _StepsCard extends StatelessWidget {
  const _StepsCard();

  @override
  Widget build(BuildContext context) {
    return const SoftCard(
      backgroundColor: AppColors.surface,
      child: Column(
        children: [
          _StepTile(
            stepNumber: '1',
            title: 'Nettoyer',
            description:
                'Retirez les etiquettes et la colle du bocal. Lavez-le soigneusement et sechez-le pour une transparence parfaite.',
          ),
          SizedBox(height: 18),
          _StepTile(
            stepNumber: '2',
            title: 'Percer',
            description:
                'Percez delicatement le couvercle metallique au centre. Le trou doit correspondre au diametre de votre douille.',
          ),
          SizedBox(height: 18),
          _StepTile(
            stepNumber: '3',
            title: 'Assembler',
            description:
                'Inserez la douille, connectez le cable et vissez l ampoule. Refermez le bocal et admirez votre nouvelle lampe.',
          ),
        ],
      ),
    );
  }
}

class _StepTile extends StatelessWidget {
  const _StepTile({
    required this.stepNumber,
    required this.title,
    required this.description,
  });

  final String stepNumber;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.primarySoft,
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: Text(
            stepNumber,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.primaryDark,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                description,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 15,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CommunityInspirationCard extends StatelessWidget {
  const _CommunityInspirationCard({required this.post});

  final FeedPost post;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      backgroundColor: AppColors.surfaceMuted,
      border: const Border.fromBorderSide(BorderSide.none),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            post.author,
            style: const TextStyle(
              color: AppColors.primaryDark,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            post.content,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 15,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.favorite_border, color: AppColors.textSecondary),
              const SizedBox(width: 6),
              Text(
                post.likes,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 18),
              const Icon(Icons.mode_comment_outlined,
                  color: AppColors.textSecondary),
              const SizedBox(width: 6),
              Text(
                post.comments,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
