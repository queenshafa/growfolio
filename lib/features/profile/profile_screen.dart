import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:growfolio/providers/growfolio_providers.dart';

import '../../core/models/growfolio_models.dart';
import 'widgets/animated_profile_header.dart';
import 'widgets/profile_info_card.dart';
import 'widgets/profile_settings_card.dart';
import 'widgets/profile_stats_row.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final _scrollController = ScrollController();
  bool _isCompact = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    final offset = _scrollController.offset;
    if (offset > 24 && !_isCompact) {
      setState(() => _isCompact = true);
    } else if (offset <= 18 && _isCompact) {
      setState(() => _isCompact = false);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(growfolioProvider);
    final notifier = ref.read(growfolioProvider.notifier);

    final expCount = state.experiences
        .where((e) => e.category == ExperienceCategory.experience)
        .length;
    final projCount = state.experiences
        .where((e) => e.category == ExperienceCategory.project)
        .length;

    return Stack(
      children: [
        ListView(
          controller: _scrollController,
          padding: const EdgeInsets.fromLTRB(20, 224, 20, 28),
          children: [
            ProfileStatsRow(
              experiences: expCount,
              projects: projCount,
              skills: state.profile.skills.length,
            ),
            const SizedBox(height: 16),
            ProfileInfoCard(profile: state.profile),
            const SizedBox(height: 16),
            ProfileSettingsCard(
              themeMode: state.themeMode,
              onToggleTheme: notifier.toggleTheme,
              onEditProfile: () {},
              onOpenSettings: () {},
              onLogout: () {},
            ),
          ],
        ),
        AnimatedProfileHeader(
          profile: state.profile,
          isCompact: _isCompact,
          themeMode: state.themeMode,
          onToggleTheme: notifier.toggleTheme,
          onOpenSettings: () {},
        ),
      ],
    );
  }
}
