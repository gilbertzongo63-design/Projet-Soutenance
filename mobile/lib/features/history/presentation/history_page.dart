import 'package:flutter/material.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/models/app_models.dart';
import '../../../shared/state/app_scope.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = AppScope.of(context).contentRepository;
    final summary = repository.historySummary();
    final sections = repository.historySections();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Mes Scans',
          style: TextStyle(
            color: AppColors.primaryDark,
            fontWeight: FontWeight.w800,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => _openSearch(context, repository.historySections()),
            icon: const Icon(Icons.search, color: AppColors.textSecondary),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          const Text(
            'Votre empreinte ecologique, documentee avec precision.',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 24),
          _ImpactSummaryCard(summary: summary),
          const SizedBox(height: 28),
          for (final group in sections) ...[
            _HistorySection(
              group: group,
              onEntryTap: (entry) => _openEntry(context, entry),
            ),
            const SizedBox(height: 24),
          ],
        ],
      ),
    );
  }

  void _openEntry(BuildContext context, ActivityEntry entry) {
    Navigator.of(context).pushNamed(
      AppRoutes.scanDetail,
      arguments: entry,
    );
  }

  void _openSearch(BuildContext context, List<HistorySectionData> sections) {
    final entries = sections.expand((group) => group.entries).toList();
    showSearch<void>(
      context: context,
      delegate: _HistorySearchDelegate(entries),
    );
  }
}

class _ImpactSummaryCard extends StatelessWidget {
  const _ImpactSummaryCard({required this.summary});

  final ImpactSummary summary;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primaryDark, AppColors.primary],
        ),
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(
            color: Color(0x331F5F2C),
            blurRadius: 24,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'IMPACT GLOBAL',
            style: TextStyle(
              color: Color(0xCCFFFFFF),
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Total : ${summary.totalSorted}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 20),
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
                    child: Container(color: const Color(0xFF1B6D24)),
                  ),
                  Expanded(
                    flex: summary.nonRecyclableRate,
                    child: Container(color: const Color(0xFFFFB2BD)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Wrap(
            spacing: 12,
            runSpacing: 10,
            children: [
              _LegendItem(label: 'Recyclable (65%)', color: AppColors.accent),
              _LegendItem(label: 'Reutilise (20%)', color: Color(0xFF1B6D24)),
              _LegendItem(label: 'Bac noir (15%)', color: Color(0xFFFFB2BD)),
            ],
          ),
        ],
      ),
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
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

class _HistorySection extends StatelessWidget {
  const _HistorySection({
    required this.group,
    required this.onEntryTap,
  });

  final HistorySectionData group;
  final ValueChanged<ActivityEntry> onEntryTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              group.title.toUpperCase(),
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(width: 14),
            const Expanded(
              child: Divider(
                color: AppColors.border,
                height: 1,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        for (int index = 0; index < group.entries.length; index++) ...[
          _HistoryCard(
            entry: group.entries[index],
            onTap: () => onEntryTap(group.entries[index]),
          ),
          if (index < group.entries.length - 1) const SizedBox(height: 14),
        ],
      ],
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({
    required this.entry,
    required this.onTap,
  });

  final ActivityEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final style = entry.historyStyle;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.surfaceMuted,
          borderRadius: BorderRadius.circular(24),
          border: style.leftBorder,
        ),
        child: Row(
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Icon(entry.icon, color: style.badgeColor),
            ),
            const SizedBox(width: 16),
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
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: style.badgeBackground,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          entry.subtitle,
                          style: TextStyle(
                            color: style.badgeColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.6,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '• ${entry.timeLabel}',
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              style.trailingIcon,
              color: style.badgeColor,
            ),
          ],
        ),
      ),
    );
  }
}

extension _ActivityEntryHistoryStyle on ActivityEntry {
  _HistoryVisualStyle get historyStyle {
    switch (kind) {
      case ActivityKind.recyclable:
        return const _HistoryVisualStyle(
          badgeBackground: Color(0x3300A63E),
          badgeColor: AppColors.primary,
          trailingIcon: Icons.check_circle,
        );
      case ActivityKind.nonRecyclable:
        return const _HistoryVisualStyle(
          badgeBackground: Color(0xFFFFDAD6),
          badgeColor: Color(0xFFBA1A1A),
          trailingIcon: Icons.cancel,
          leftBorder: Border(
            left: BorderSide(color: Color(0x335B222E), width: 4),
          ),
        );
      case ActivityKind.reused:
        return const _HistoryVisualStyle(
          badgeBackground: Color(0xFFB5F1BF),
          badgeColor: AppColors.primaryDark,
          trailingIcon: Icons.recycling,
        );
    }
  }
}

class _HistoryVisualStyle {
  const _HistoryVisualStyle({
    required this.badgeBackground,
    required this.badgeColor,
    required this.trailingIcon,
    this.leftBorder,
  });

  final Color badgeBackground;
  final Color badgeColor;
  final IconData trailingIcon;
  final BoxBorder? leftBorder;
}

class _HistorySearchDelegate extends SearchDelegate<void> {
  _HistorySearchDelegate(this.entries);

  final List<ActivityEntry> entries;

  @override
  String get searchFieldLabel => 'Rechercher un scan';

  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      if (query.isNotEmpty)
        IconButton(
          onPressed: () => query = '',
          icon: const Icon(Icons.clear),
        ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      onPressed: () => close(context, null),
      icon: const Icon(Icons.arrow_back),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    return _HistorySearchResults(
      entries: _filteredEntries,
      onTap: (entry) {
        close(context, null);
        Navigator.of(context).pushNamed(
          AppRoutes.scanDetail,
          arguments: entry,
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return _HistorySearchResults(
      entries: _filteredEntries,
      onTap: (entry) {
        close(context, null);
        Navigator.of(context).pushNamed(
          AppRoutes.scanDetail,
          arguments: entry,
        );
      },
    );
  }

  List<ActivityEntry> get _filteredEntries {
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) {
      return entries;
    }

    return entries.where((entry) {
      return entry.title.toLowerCase().contains(normalizedQuery) ||
          entry.subtitle.toLowerCase().contains(normalizedQuery) ||
          entry.timeLabel.toLowerCase().contains(normalizedQuery);
    }).toList();
  }
}

class _HistorySearchResults extends StatelessWidget {
  const _HistorySearchResults({
    required this.entries,
    required this.onTap,
  });

  final List<ActivityEntry> entries;
  final ValueChanged<ActivityEntry> onTap;

  @override
  Widget build(BuildContext context) {
    if (entries.isEmpty) {
      return const Center(
        child: Text(
          'Aucun scan ne correspond a votre recherche.',
          style: TextStyle(
            color: AppColors.textSecondary,
            fontSize: 16,
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(20),
      itemBuilder: (context, index) {
        final entry = entries[index];
        final style = entry.historyStyle;

        return ListTile(
          onTap: () => onTap(entry),
          tileColor: AppColors.surfaceMuted,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          leading: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(entry.icon, color: style.badgeColor),
          ),
          title: Text(
            entry.title,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Text(
            '${entry.subtitle} • ${entry.timeLabel}',
            style: const TextStyle(color: AppColors.textSecondary),
          ),
          trailing: Icon(style.trailingIcon, color: style.badgeColor),
        );
      },
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemCount: entries.length,
    );
  }
}
