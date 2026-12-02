import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:growfolio/providers/growfolio_providers.dart';

import '../../core/models/growfolio_models.dart';
import 'widgets/journey_category_card.dart';
import 'widgets/journey_entry_card.dart';
import 'widgets/journey_header.dart';

class JourneyScreen extends ConsumerStatefulWidget {
  const JourneyScreen({super.key});

  @override
  ConsumerState<JourneyScreen> createState() => _JourneyScreenState();
}

class _JourneyScreenState extends ConsumerState<JourneyScreen> {
  bool _searchOpen = false;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(growfolioProvider);
    final notifier = ref.read(growfolioProvider.notifier);
    final selectedCategory = state.selectedJourneyCategory;

    final filtered = state.experiences.where((e) {
      if (selectedCategory != null && e.category != selectedCategory)
        return false;
      if (_query.trim().isEmpty) return true;
      final q = _query.toLowerCase();
      return e.title.toLowerCase().contains(q) ||
          e.role.toLowerCase().contains(q);
    }).toList();

    final showOverview = selectedCategory == null && _query.trim().isEmpty;

    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          JourneyHeader(
            title: selectedCategory?.label ?? 'My Journey',
            showBack: selectedCategory != null,
            themeMode: state.themeMode,
            searchOpen: _searchOpen,
            onBack: () {
              notifier.selectJourneyCategory(null);
              setState(() {
                _searchOpen = false;
                _query = '';
              });
            },
            onToggleTheme: notifier.toggleTheme,
            onToggleSearch: () => setState(() => _searchOpen = !_searchOpen),
            onQueryChanged: (v) => setState(() => _query = v),
          ),
          Expanded(
            child: showOverview
                ? ListView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    children: ExperienceCategory.values.map((cat) {
                      final count = state.experiences
                          .where((e) => e.category == cat)
                          .length;
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: JourneyCategoryCard(
                          category: cat,
                          entryCount: count,
                          imageUrl: notifier.categoryCoverImage(cat),
                          onTap: () => notifier.selectJourneyCategory(cat),
                        ),
                      );
                    }).toList(),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (_, idx) =>
                        JourneyEntryCard(item: filtered[idx]),
                  ),
          ),
        ],
      ),
    );
  }
}
