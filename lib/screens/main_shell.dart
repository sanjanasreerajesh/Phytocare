import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../utils/app_router.dart';
import 'home_screen.dart';
import 'plants_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';

/// Root scaffold that owns the bottom navigation bar.
/// The Scan tab (index 1) is handled by pushing ScanScreen as a full route,
/// so it is never part of the IndexedStack.
class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const List<Widget> _tabs = [
    HomeScreen(),
    _ScanPlaceholder(), // never shown; scan is a pushed route
    PlantsScreen(),
    HistoryScreen(),
    ProfileScreen(),
  ];

  void _onTap(int i) {
    if (i == 1) {
      Navigator.pushNamed(context, AppRoutes.scan);
      return;
    }
    if (i == _index) return;
    setState(() => _index = i);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _tabs),
      bottomNavigationBar: _BottomBar(selectedIndex: _index, onTap: _onTap),
    );
  }
}

class _ScanPlaceholder extends StatelessWidget {
  const _ScanPlaceholder();
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

// ── Bottom navigation bar ─────────────────────────────────────────────────────

class _BottomBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;
  const _BottomBar({required this.selectedIndex, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, -2)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: [
              _NavItem(index: 0, selectedIndex: selectedIndex,
                  icon: Icons.home_outlined,
                  selectedIcon: Icons.home_rounded,
                  label: 'Home', onTap: onTap),
              _NavItem(index: 2, selectedIndex: selectedIndex,
                  icon: Icons.yard_outlined,
                  selectedIcon: Icons.yard_rounded,
                  label: 'Plants', onTap: onTap),

              // ── Centre Scan FAB ────────────────────────────────────
              Expanded(
                child: GestureDetector(
                  onTap: () => onTap(1),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 52, height: 52,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.primary,
                          boxShadow: [
                            BoxShadow(
                                color: AppColors.primary.withValues(alpha: 0.40),
                                blurRadius: 12,
                                offset: const Offset(0, 4)),
                          ],
                        ),
                        child: const Icon(Icons.qr_code_scanner_rounded,
                            color: Colors.white, size: 26),
                      ),
                      const SizedBox(height: 3),
                      const Text('Scan',
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary)),
                    ],
                  ),
                ),
              ),

              _NavItem(index: 3, selectedIndex: selectedIndex,
                  icon: Icons.history_outlined,
                  selectedIcon: Icons.history_rounded,
                  label: 'History', onTap: onTap),
              _NavItem(index: 4, selectedIndex: selectedIndex,
                  icon: Icons.person_outline_rounded,
                  selectedIcon: Icons.person_rounded,
                  label: 'Profile', onTap: onTap),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final int index, selectedIndex;
  final IconData icon, selectedIcon;
  final String label;
  final ValueChanged<int> onTap;

  const _NavItem({
    required this.index,
    required this.selectedIndex,
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSel = index == selectedIndex;
    return Expanded(
      child: GestureDetector(
        onTap: () => onTap(index),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 42, height: 28,
              decoration: BoxDecoration(
                color: isSel
                    ? AppColors.primary.withValues(alpha: 0.12)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(
                isSel ? selectedIcon : icon,
                color: isSel ? AppColors.primary : Colors.grey[500],
                size: 22,
              ),
            ),
            const SizedBox(height: 3),
            Text(label,
                style: TextStyle(
                    fontSize: 10,
                    fontWeight:
                        isSel ? FontWeight.w700 : FontWeight.w500,
                    color: isSel ? AppColors.primary : Colors.grey[500])),
          ],
        ),
      ),
    );
  }
}
