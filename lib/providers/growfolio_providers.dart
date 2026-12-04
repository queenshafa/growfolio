import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/models/growfolio_models.dart';
import '../core/storage/experience_storage.dart';

class GrowfolioNotifier extends Notifier<GrowfolioState> {
  @override
  GrowfolioState build() {
    const initialState = GrowfolioState(
      themeMode: ThemeMode.light,
      currentTabIndex: 0,
      selectedJourneyCategory: null,
      profile: StudentProfile(
        fullName: 'Alex Morgan',
        email: 'alex.morgan@student.edu',
        avatarUrl: 'https://i.pravatar.cc/300?img=12',
        schoolName: 'SMA Harapan Bangsa',
        grade: 'Grade 11',
        educationLevel: 'Senior High School',
        bio: 'Student developer & UI designer documenting competitions, school leadership, and web/mobile builds.',
        interests: ['UI/UX Design', 'Mobile Apps', 'Public Speaking'],
        skills: ['Flutter', 'React', 'Figma', 'Leadership', 'Problem Solving'],
      ),
      experiences: [
        ExperienceItem(
          id: 'exp-1',
          title: 'National UI/UX Design Olympiad',
          category: ExperienceCategory.experience,
          subType: 'Competition & Achievement',
          organization: 'Kemendikbud Tech Fest',
          role: 'Team Lead & Designer',
          startDate: '2026-09',
          endDate: '2026-10',
          description:
              'Designed a student peer-mentoring mobile app prototype.',
          results: '2nd Place National Finalist',
          skills: ['UI/UX', 'Public Speaking'],
          attachmentCount: 2,
          coverImageUrl: 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=800',
        ),
        ExperienceItem(
          id: 'proj-1',
          title: 'Campus Study Planner',
          category: ExperienceCategory.project,
          subType: 'Mobile App',
          organization: 'Personal Project',
          role: 'Flutter Developer',
          startDate: '2026-10',
          endDate: 'Present',
          description: 'A clean mobile schedule & homework tracker for high school students.',
          techStack: ['Flutter', 'Riverpod', 'Firebase'],
          skills: ['Mobile Dev', 'State Management'],
          attachmentCount: 3,
          coverImageUrl:
              'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=800',
        ),
      ],
      favoritePhotos: [
        FavoritePhoto(
          id: 'fav-1',
          title: 'Campus Study Planner',
          category: ExperienceCategory.project,
          imageUrl:
              'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=800',
          linkedExperienceId: 'proj-1',
        ),
      ],
      portfolio: PortfolioConfig(
        headline: 'Aspiring Product Designer & Mobile Developer',
        selectedIds: ['exp-1', 'proj-1'],
        lastUpdated: 'Nov 30, 2026',
      ),
    );

    final savedExperiences = ref
        .read(experienceStorageProvider)
        .loadExperiences();
    if (savedExperiences == null) return initialState;

    return initialState.copyWith(
      experiences: savedExperiences,
      portfolio: PortfolioConfig(
        headline: initialState.portfolio.headline,
        selectedIds: savedExperiences.map((item) => item.id).toList(),
        lastUpdated: initialState.portfolio.lastUpdated,
      ),
    );
  }

  void toggleTheme() {
    state = state.copyWith(
      themeMode: state.themeMode == ThemeMode.dark
          ? ThemeMode.light
          : ThemeMode.dark,
    );
  }

  void setTab(int index) {
    if (index == 1 && state.currentTabIndex == 1) {
      state = state.copyWith(selectedJourneyCategory: () => null);
      return;
    }
    state = state.copyWith(currentTabIndex: index);
  }

  void selectJourneyCategory(ExperienceCategory? category) {
    state = state.copyWith(selectedJourneyCategory: () => category);
  }

  Future<void> addExperience(ExperienceItem item) async {
    final experiences = [item, ...state.experiences];
    await ref.read(experienceStorageProvider).saveExperiences(experiences);
    state = state.copyWith(
      experiences: experiences,
      // selectedJourneyCategory: () => item.category,
      // currentTabIndex: 1,
      portfolio: PortfolioConfig(
        headline: state.portfolio.headline,
        selectedIds: [item.id, ...state.portfolio.selectedIds],
        lastUpdated: 'Just now',
      ),
    );
  }

  void addFavoritePhoto(FavoritePhoto photo) {
    state = state.copyWith(favoritePhotos: [...state.favoritePhotos, photo]);
  }

  String categoryCoverImage(ExperienceCategory cat) {
    final match = state.experiences.where(
      (e) => e.category == cat && e.coverImageUrl != null,
    );
    if (match.isNotEmpty) return match.first.coverImageUrl!;
    return cat == ExperienceCategory.project
        ? 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=800'
        : 'https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=800';
  }

  void updatePortfolio({String? headline, List<String>? selectedIds}) {
    state = state.copyWith(
      portfolio: PortfolioConfig(
        headline: headline ?? state.portfolio.headline,
        selectedIds: selectedIds ?? state.portfolio.selectedIds,
        lastUpdated: 'Just now',
      ),
    );
  }

  void togglePortfolioEntry(String entryId) {
    final current = List<String>.from(state.portfolio.selectedIds);
    if (current.contains(entryId)) {
      current.remove(entryId);
    } else {
      current.add(entryId);
    }
    updatePortfolio(selectedIds: current);
  }

  void updateExperience(ExperienceItem updated) {
    final updatedList = state.experiences
        .map((e) => e.id == updated.id ? updated : e)
        .toList();
    state = state.copyWith(experiences: updatedList);
  }
}

final growfolioProvider = NotifierProvider<GrowfolioNotifier, GrowfolioState>(
  GrowfolioNotifier.new,
);

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw StateError('SharedPreferences must be initialized before app launch.');
});

final experienceStorageProvider = Provider<ExperienceStorage>((ref) {
  return ExperienceStorage(ref.watch(sharedPreferencesProvider));
});
