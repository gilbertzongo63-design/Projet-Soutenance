import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../shared/models/app_models.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/soft_card.dart';

class ScanDetailPage extends StatelessWidget {
  const ScanDetailPage({
    super.key,
    required this.entry,
  });

  final ActivityEntry? entry;

  @override
  Widget build(BuildContext context) {
    final item = entry ?? _fallbackEntry;
    final style = _detailStyleFor(item.kind);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detail du scan',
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
            backgroundColor: style.cardColor,
            border: Border.all(color: style.borderColor),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Icon(item.icon, color: style.iconColor, size: 28),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title,
                            style: const TextStyle(
                              color: AppColors.primaryDark,
                              fontSize: 24,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.subtitle,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    _ChipStat(label: 'Horaire', value: item.timeLabel),
                    _ChipStat(label: 'Points', value: item.pointsLabel),
                    _ChipStat(label: 'Decision', value: style.statusLabel),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  style.summary,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Consignes recommandees'),
          const SizedBox(height: 16),
          for (final step in style.steps) ...[
            _InstructionTile(step: step),
            const SizedBox(height: 12),
          ],
          const SizedBox(height: 24),
          const SectionHeader(title: 'Resume technique'),
          const SizedBox(height: 16),
          SoftCard(
            backgroundColor: AppColors.surfaceMuted,
            border: const Border.fromBorderSide(BorderSide.none),
            child: Column(
              children: [
                _MetaRow(label: 'Type detecte', value: item.title),
                const SizedBox(height: 12),
                _MetaRow(label: 'Categorie', value: style.statusLabel),
                const SizedBox(height: 12),
                _MetaRow(label: 'Orientation', value: item.subtitle),
                const SizedBox(height: 12),
                _MetaRow(label: 'Confiance', value: style.confidenceLabel),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChipStat extends StatelessWidget {
  const _ChipStat({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w800,
            ),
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

class _MetaRow extends StatelessWidget {
  const _MetaRow({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

const ActivityEntry _fallbackEntry = ActivityEntry(
  title: 'Objet scanne',
  subtitle: 'Analyse non disponible',
  timeLabel: 'Maintenant',
  pointsLabel: '+0 pt',
  icon: Icons.inventory_2_outlined,
  kind: ActivityKind.recyclable,
);

_DetailStyle _detailStyleFor(ActivityKind kind) {
  switch (kind) {
    case ActivityKind.recyclable:
      return const _DetailStyle(
        cardColor: Color(0xFFEAF7EC),
        borderColor: Color(0xFFCCE3D0),
        iconColor: AppColors.primary,
        statusLabel: 'Recyclable',
        confidenceLabel: '91%',
        summary:
            'Le scan indique un objet recyclable pouvant etre redirige vers une filiere de tri classique.',
        steps: [
          'Vider le contenu restant avant de deposer l objet.',
          'Verifier que le contenant est sec et non souille.',
          'Placer l objet dans le bac de tri recommande.',
        ],
      );
    case ActivityKind.nonRecyclable:
      return const _DetailStyle(
        cardColor: Color(0xFFFFF0F0),
        borderColor: Color(0xFFF3C8C8),
        iconColor: Color(0xFFBA1A1A),
        statusLabel: 'Non recyclable',
        confidenceLabel: '83%',
        summary:
            'Le systeme a reconnu un dechet qui ne doit pas rejoindre la filiere de recyclage standard.',
        steps: [
          'Ne pas deposer cet objet dans le bac jaune.',
          'Jeter l element dans la filiere residuelle adaptee.',
          'Si possible, separer les parties encore reutilisables.',
        ],
      );
    case ActivityKind.reused:
      return const _DetailStyle(
        cardColor: Color(0xFFE9F6F0),
        borderColor: Color(0xFFCDE4D8),
        iconColor: AppColors.primaryDark,
        statusLabel: 'Reutilisable',
        confidenceLabel: '88%',
        summary:
            'L objet peut prolonger son cycle de vie sans passer immediatement par le recyclage.',
        steps: [
          'Nettoyer l objet avant reemploi.',
          'Rechercher un nouvel usage domestique ou communautaire.',
          'Recycler uniquement s il ne peut plus etre reutilise.',
        ],
      );
  }
}

class _DetailStyle {
  const _DetailStyle({
    required this.cardColor,
    required this.borderColor,
    required this.iconColor,
    required this.statusLabel,
    required this.confidenceLabel,
    required this.summary,
    required this.steps,
  });

  final Color cardColor;
  final Color borderColor;
  final Color iconColor;
  final String statusLabel;
  final String confidenceLabel;
  final String summary;
  final List<String> steps;
}
