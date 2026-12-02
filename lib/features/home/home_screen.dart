import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:growfolio/providers/growfolio_providers.dart';

import '../../core/models/growfolio_models.dart';
import 'widgets/favorites_banner_carousel.dart';
import 'widgets/featured_portfolio_card.dart';
import 'widgets/home_stat_grid.dart';
import 'widgets/home_top_bar.dart';
import 'widgets/journey_preview_list.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  ExperienceCategory? _selectedFilter;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(growfolioProvider);
    final notifier = ref.read(growfolioProvider.notifier);

    final filteredItems = _selectedFilter == null
        ? state.experiences
        : state.experiences
              .where((e) => e.category == _selectedFilter)
              .toList();

    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
        children: [
          HomeTopBar(
            profile: state.profile,
            themeMode: state.themeMode,
            onTapProfile: () => notifier.setTab(3),
            onToggleTheme: notifier.toggleTheme,
          ),
          const SizedBox(height: 14),
          FavoritesBannerCarousel(favorites: state.favoritePhotos),
          const SizedBox(height: 16),
          FeaturedPortfolioCard(
            selectedCount: state.portfolio.selectedIds.length,
            lastUpdated: state.portfolio.lastUpdated,
            onTapPortfolio: () => notifier.setTab(2),
          ),
          const SizedBox(height: 16),
          HomeStatGrid(
            experiencesCount: state.experiences
                .where((e) => e.category == ExperienceCategory.experience)
                .length,
            projectsCount: state.experiences
                .where((e) => e.category == ExperienceCategory.project)
                .length,
            certsCount: state.experiences.fold(
              0,
              (s, e) => s + e.attachmentCount,
            ),
            onFilter: (cat) => setState(() => _selectedFilter = cat),
          ),
          const SizedBox(height: 20),
          JourneyPreviewList(
            items: filteredItems,
            selectedFilter: _selectedFilter,
            onSelectFilter: (cat) => setState(() => _selectedFilter = cat),
          ),
        ],
      ),
    );
  }
}
