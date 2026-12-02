import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:growfolio/providers/growfolio_providers.dart';

import '../form/experience_form_screen.dart';
import '../home/home_screen.dart';
import '../journey/journey_screen.dart';
import '../portfolio/portfolio_screen.dart';
import '../profile/profile_screen.dart';
import 'widgets/add_chooser_sheet.dart';
import 'widgets/floating_bottom_dock.dart';

class MainShell extends ConsumerWidget {
  const MainShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentTab = ref.watch(
      growfolioProvider.select((s) => s.currentTabIndex),
    );

    const screens = [
      HomeScreen(),
      JourneyScreen(),
      PortfolioScreen(),
      ProfileScreen(),
    ];

    return Scaffold(
      body: IndexedStack(index: currentTab, children: screens),
      bottomNavigationBar: FloatingBottomDock(
        activeIndex: currentTab,
        onSelectTab: (idx) => ref.read(growfolioProvider.notifier).setTab(idx),
        onTapAdd: () {
          showModalBottomSheet(
            context: context,
            backgroundColor: Colors.transparent,
            builder: (_) => AddChooserSheet(
              onSelect: (category) {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ExperienceFormScreen(initialCategory: category),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
