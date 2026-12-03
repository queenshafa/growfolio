import 'package:flutter/material.dart';

enum ExperienceCategory { experience, project }

extension ExperienceCategoryX on ExperienceCategory {
  String get label =>
      this == ExperienceCategory.experience ? 'Experience' : 'Project';
}

class ExperienceItem {
  final String id;
  final String title;
  final ExperienceCategory category;
  final String subType;
  final String organization;
  final String role;
  final String startDate;
  final String endDate;
  final String description;
  final String contribution;
  final String results;
  final List<String> skills;
  final List<String> techStack;
  final String lessonsLearned;
  final String? coverImageUrl;
  final int attachmentCount;

  const ExperienceItem({
    required this.id,
    required this.title,
    required this.category,
    required this.subType,
    required this.organization,
    required this.role,
    required this.startDate,
    required this.endDate,
    required this.description,
    this.contribution = '',
    this.results = '',
    this.skills = const [],
    this.techStack = const [],
    this.lessonsLearned = '',
    this.coverImageUrl,
    this.attachmentCount = 0,
  });

  Map<String, Object?> toJson() => {
    'id': id,
    'title': title,
    'category': category.name,
    'subType': subType,
    'organization': organization,
    'role': role,
    'startDate': startDate,
    'endDate': endDate,
    'description': description,
    'contribution': contribution,
    'results': results,
    'skills': skills,
    'techStack': techStack,
    'lessonsLearned': lessonsLearned,
    'coverImageUrl': coverImageUrl,
    'attachmentCount': attachmentCount,
  };

  factory ExperienceItem.fromJson(Map<String, dynamic> json) {
    return ExperienceItem(
      id: _readString(json, 'id'),
      title: _readString(json, 'title'),
      category: ExperienceCategory.values.byName(_readString(json, 'category')),
      subType: _readString(json, 'subType'),
      organization: _readString(json, 'organization'),
      role: _readString(json, 'role'),
      startDate: _readString(json, 'startDate'),
      endDate: _readString(json, 'endDate'),
      description: _readString(json, 'description'),
      contribution: _readString(json, 'contribution'),
      results: _readString(json, 'results'),
      skills: _readStringList(json, 'skills'),
      techStack: _readStringList(json, 'techStack'),
      lessonsLearned: _readString(json, 'lessonsLearned'),
      coverImageUrl: _readNullableString(json, 'coverImageUrl'),
      attachmentCount: _readInt(json, 'attachmentCount'),
    );
  }
}

String _readString(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is String) return value;
  throw FormatException('Expected "$key" to be a string.');
}

String? _readNullableString(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value == null) return null;
  if (value is String) return value;
  throw FormatException('Expected "$key" to be a string or null.');
}

List<String> _readStringList(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is List && value.every((item) => item is String)) {
    return value.cast<String>();
  }
  throw FormatException('Expected "$key" to be a list of strings.');
}

int _readInt(Map<String, dynamic> json, String key) {
  final value = json[key];
  if (value is int) return value;
  throw FormatException('Expected "$key" to be an integer.');
}

class FavoritePhoto {
  final String id;
  final String title;
  final ExperienceCategory category;
  final String imageUrl;
  final String? linkedExperienceId;

  const FavoritePhoto({
    required this.id,
    required this.title,
    required this.category,
    required this.imageUrl,
    this.linkedExperienceId,
  });
}

class StudentProfile {
  final String fullName;
  final String email;
  final String avatarUrl;
  final String schoolName;
  final String grade;
  final String educationLevel;
  final String bio;
  final List<String> interests;
  final List<String> skills;

  const StudentProfile({
    required this.fullName,
    required this.email,
    required this.avatarUrl,
    required this.schoolName,
    required this.grade,
    required this.educationLevel,
    required this.bio,
    required this.interests,
    required this.skills,
  });
}

class PortfolioConfig {
  final String headline;
  final List<String> selectedIds;
  final String lastUpdated;

  const PortfolioConfig({
    required this.headline,
    required this.selectedIds,
    required this.lastUpdated,
  });
}

class GrowfolioState {
  final ThemeMode themeMode;
  final int currentTabIndex;
  final ExperienceCategory? selectedJourneyCategory;
  final StudentProfile profile;
  final List<ExperienceItem> experiences;
  final List<FavoritePhoto> favoritePhotos;
  final PortfolioConfig portfolio;

  const GrowfolioState({
    required this.themeMode,
    required this.currentTabIndex,
    required this.selectedJourneyCategory,
    required this.profile,
    required this.experiences,
    required this.favoritePhotos,
    required this.portfolio,
  });

  GrowfolioState copyWith({
    ThemeMode? themeMode,
    int? currentTabIndex,
    ExperienceCategory? Function()? selectedJourneyCategory,
    StudentProfile? profile,
    List<ExperienceItem>? experiences,
    List<FavoritePhoto>? favoritePhotos,
    PortfolioConfig? portfolio,
  }) {
    return GrowfolioState(
      themeMode: themeMode ?? this.themeMode,
      currentTabIndex: currentTabIndex ?? this.currentTabIndex,
      selectedJourneyCategory: selectedJourneyCategory != null
          ? selectedJourneyCategory()
          : this.selectedJourneyCategory,
      profile: profile ?? this.profile,
      experiences: experiences ?? this.experiences,
      favoritePhotos: favoritePhotos ?? this.favoritePhotos,
      portfolio: portfolio ?? this.portfolio,
    );
  }
}
