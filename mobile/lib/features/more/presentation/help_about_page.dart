import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/state/app_scope.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/soft_card.dart';

class HelpAboutPage extends StatelessWidget {
  const HelpAboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = AppScope.of(context).contentRepository;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Aide et a propos',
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
                Text(
                  repository.appName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Application d assistance au tri intelligent utilisant la vision par ordinateur, l OCR et un backend FastAPI.',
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
          const SectionHeader(title: 'Comment ca fonctionne'),
          const SizedBox(height: 16),
          for (final step in _aboutSteps) ...[
            _InstructionTile(step: step),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 24),
          const SectionHeader(title: 'Support'),
          const SizedBox(height: 16),
          const _HelpTile(
            icon: Icons.quiz_outlined,
            title: 'FAQ',
            subtitle: 'Reponses rapides sur le tri, les scans et l utilisation.',
          ),
          const SizedBox(height: 12),
          const _HelpTile(
            icon: Icons.mail_outline,
            title: 'Contact',
            subtitle: 'support@ecorecycle.local',
          ),
          const SizedBox(height: 12),
          const _HelpTile(
            icon: Icons.info_outline,
            title: 'Version',
            subtitle: 'Prototype soutenance v1.0',
          ),
        ],
      ),
    );
  }
}

class _InstructionTile extends StatelessWidget {
  const _InstructionTile({required this.step});

  final String step;

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      backgroundColor: AppColors.surfaceMuted,
      border: const Border.fromBorderSide(BorderSide.none),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.check, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              step,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 15,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HelpTile extends StatelessWidget {
  const _HelpTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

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
            child: Icon(icon, color: AppColors.primary),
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
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13,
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

const List<String> _aboutSteps = [
  'L utilisateur capture une image depuis la galerie ou la camera.',
  'L image est envoyee au backend FastAPI pour analyse.',
  'Le modele de vision par ordinateur propose une categorie de dechet.',
  'L application affiche ensuite la recommandation de tri adaptee.',
];
