import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';

class FloatingBottomDock extends StatelessWidget {
  final int activeIndex;
  final ValueChanged<int> onSelectTab;
  final VoidCallback onTapAdd;

  const FloatingBottomDock({
    super.key,
    required this.activeIndex,
    required this.onSelectTab,
    required this.onTapAdd,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dockBg = isDark ? AppColors.darkCard : AppColors.lightBg;
    final scaffoldBg = isDark ? AppColors.darkBg : AppColors.lightBg;

    return SafeArea(
      top: false,
      child: Container(
        color: scaffoldBg,
        padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.center,
          children: [
            Container(
              height: 62,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: dockBg,
                borderRadius: BorderRadius.circular(26),
                boxShadow: [
                  BoxShadow(
                    color: isDark
                        ? Colors.black.withValues(alpha: 0.45)
                        : AppColors.primaryText.withValues(alpha: 0.08),
                    blurRadius: 22,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                children: [
                  _DockItem(
                    icon: Icons.home_rounded,
                    label: 'Home',
                    active: activeIndex == 0,
                    onTap: () => onSelectTab(0),
                  ),
                  _DockItem(
                    icon: Icons.work_outline_rounded,
                    label: 'Journey',
                    active: activeIndex == 1,
                    onTap: () => onSelectTab(1),
                  ),
                  const Spacer(),
                  _DockItem(
                    icon: Icons.folder_copy_outlined,
                    label: 'Portfolio',
                    active: activeIndex == 2,
                    onTap: () => onSelectTab(2),
                  ),
                  _DockItem(
                    icon: Icons.person_outline_rounded,
                    label: 'Profile',
                    active: activeIndex == 3,
                    onTap: () => onSelectTab(3),
                  ),
                ],
              ),
            ),
            Positioned(
              top: -18,
              child: GestureDetector(
                onTap: onTapAdd,
                child: Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                    border: Border.all(color: scaffoldBg, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withValues(alpha: 0.45),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.add_rounded,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DockItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _DockItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeColor = isDark ? AppColors.primary : AppColors.primaryDark;
    final inactiveColor = isDark ? Colors.white54 : const Color(0xFF8A97AA);
    final color = active ? activeColor : inactiveColor;

    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 21, color: color),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
