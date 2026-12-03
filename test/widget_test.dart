import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:growfolio/core/models/growfolio_models.dart';
import 'package:growfolio/features/form/experience_form_screen.dart';
import 'package:growfolio/features/journey/widgets/journey_entry_card.dart';
import 'package:growfolio/providers/growfolio_providers.dart';

void main() {
  test('experiences and projects restore from local storage', () async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    final overrides = [
      sharedPreferencesProvider.overrideWithValue(preferences),
    ];
    final firstRun = ProviderContainer(overrides: overrides);

    await firstRun
        .read(growfolioProvider.notifier)
        .addExperience(
          const ExperienceItem(
            id: 'saved-experience',
            title: 'Saved Experience',
            category: ExperienceCategory.experience,
            subType: 'Competition',
            organization: 'School',
            role: 'Participant',
            startDate: '2026-10',
            endDate: '2026-11',
            description: 'A saved experience.',
            skills: ['Teamwork'],
          ),
        );
    await firstRun
        .read(growfolioProvider.notifier)
        .addExperience(
          const ExperienceItem(
            id: 'saved-project',
            title: 'Saved Project',
            category: ExperienceCategory.project,
            subType: 'Mobile Application',
            organization: 'Personal Project',
            role: 'Developer',
            startDate: '2026-10',
            endDate: 'Present',
            description: 'A saved project.',
            techStack: ['Flutter'],
          ),
        );
    firstRun.dispose();

    final reopenedApp = ProviderContainer(overrides: overrides);
    final restored = reopenedApp.read(growfolioProvider);
    expect(
      restored.experiences.map((item) => item.title),
      containsAll(['Saved Experience', 'Saved Project']),
    );
    expect(
      restored.experiences
          .singleWhere((item) => item.id == 'saved-project')
          .techStack,
      ['Flutter'],
    );
    expect(
      restored.portfolio.selectedIds,
      containsAll(['saved-experience', 'saved-project']),
    );
    reopenedApp.dispose();
  });

  testWidgets('Journey entry displays a picked cover as a local image', (
    tester,
  ) async {
    final item = ExperienceItem(
      id: 'local-cover',
      title: 'Local Cover',
      category: ExperienceCategory.experience,
      subType: 'Competition',
      organization: 'School',
      role: 'Participant',
      startDate: '2026-10',
      endDate: '2026-11',
      description: '',
      coverImageUrl: r'C:\covers\experience.jpg',
    );

    await tester.pumpWidget(MaterialApp(home: JourneyEntryCard(item: item)));

    final cover = tester.widget<Image>(find.byType(Image).first);
    expect(cover.image, isA<ResizeImage>());
    expect((cover.image as ResizeImage).imageProvider, isA<FileImage>());
  });

  testWidgets('Save Experience adds the entry before closing the form', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    final preferences = await SharedPreferences.getInstance();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [sharedPreferencesProvider.overrideWithValue(preferences)],
        child: MaterialApp(
          home: Consumer(
            builder: (context, ref, _) => Scaffold(
              body: Column(
                children: [
                  Text(
                    'Experiences: '
                    '${ref.watch(growfolioProvider).experiences.length}',
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const ExperienceFormScreen(
                            initialCategory: ExperienceCategory.experience,
                          ),
                        ),
                      );
                    },
                    child: const Text('Add Experience'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Add Experience'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byWidgetPredicate(
        (widget) =>
            widget is TextField &&
            widget.decoration?.hintText == 'e.g., Website Design Competition',
      ),
      'Design Competition',
    );
    await tester.tap(find.text('Next: Role & Impact'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next: Cover & Growth'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save Experience'));
    await tester.pumpAndSettle();

    expect(find.text('Experiences: 3'), findsOneWidget);
    expect(find.text('Add Experience'), findsOneWidget);
  });
}
