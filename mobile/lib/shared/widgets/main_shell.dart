import 'package:flutter/material.dart';

import '../../core/routing/app_routes.dart';
import '../../core/theme/app_colors.dart';
import '../../features/home/presentation/home_page.dart';
import '../../features/impact/presentation/impact_page.dart';
import '../../features/more/presentation/recycling_centers_page.dart';
import '../../features/scanner/presentation/scanner_page.dart';
import '../../features/upcycle/presentation/upcycle_page.dart';
import '../state/app_strings.dart';

class MainShell extends StatefulWidget {
  const MainShell({
    super.key,
    required this.initialIndex,
  });

  final int initialIndex;

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _currentIndex;

  static const List<String> _tabRoutes = [
    AppRoutes.home,
    AppRoutes.scanner,
    AppRoutes.upcycle,
    AppRoutes.points,
    AppRoutes.impact,
  ];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  @override
  void didUpdateWidget(covariant MainShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialIndex != widget.initialIndex) {
      _currentIndex = widget.initialIndex;
    }
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final pages = [
      HomePage(onOpenScanner: () => _selectTab(1)),
      const ScannerPage(),
      const UpcyclePage(),
      const RecyclingCentersPage(),
      const ImpactPage(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Container(
          height: 102,
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(
              top: BorderSide(color: AppColors.border),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: _NavItem(
                  label: strings.dashboard,
                  icon: Icons.grid_view_rounded,
                  selected: _currentIndex == 0,
                  onTap: () => _selectTab(0),
                ),
              ),
              Expanded(
                child: _NavItem(
                  label: strings.upcycle,
                  icon: Icons.recycling_rounded,
                  selected: _currentIndex == 2,
                  onTap: () => _selectTab(2),
                ),
              ),
              Expanded(
                child: Center(
                  child: GestureDetector(
                    onTap: () => _selectTab(1),
                    child: Container(
                      width: 72,
                      height: 72,
                      margin: const EdgeInsets.only(bottom: 24),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary,
                        border: Border.all(color: Colors.white, width: 5),
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0x331F5F2C),
                            blurRadius: 22,
                            offset: Offset(0, 10),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.qr_code_scanner_rounded,
                        color: Colors.white,
                        size: 34,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: _NavItem(
                  label: strings.points,
                  icon: Icons.place_rounded,
                  selected: _currentIndex == 3,
                  onTap: () => _selectTab(3),
                ),
              ),
              Expanded(
                child: _NavItem(
                  label: strings.impact,
                  icon: Icons.bar_chart_rounded,
                  selected: _currentIndex == 4,
                  onTap: () => _selectTab(4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _selectTab(int index) {
    if (_currentIndex == index) {
      return;
    }

    Navigator.of(context).pushReplacementNamed(_tabRoutes[index]);
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.textSecondary;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 12, bottom: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
