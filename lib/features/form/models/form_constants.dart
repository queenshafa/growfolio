class PickedAttachment {
  final String path;
  final String name;
  final bool isImage;
  final int extraCount;

  const PickedAttachment({
    required this.path,
    required this.name,
    this.isImage = false,
    this.extraCount = 0,
  });
}

class FormConstants {
  static const List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];

  static const List<String> projectTypes = [
    'Web Application',
    'Mobile Application',
    'UI/UX Design',
    'Desktop Software',
    'AI / Machine Learning',
    'Other',
  ];

  static const List<String> activityFocusOptions = [
    'Competition & Achievement',
    'Organization & Leadership',
    'Volunteering & Community',
    'Internship & Work',
    'Workshop & Bootcamp',
    'Other',
  ];

  static const List<String> techSuggestions = [
    'HTML & CSS',
    'JavaScript',
    'TypeScript',
    'React',
    'Figma',
    'Tailwind CSS',
  ];

  static const List<String> experienceSkillSuggestions = [
    'Public Speaking',
    'Leadership',
    'Teamwork',
    'Mentoring',
    'Event Planning',
  ];

  static String formatDisplayDate(DateTime date) =>
      '${months[date.month - 1]} ${date.year}';

  static String formatStorageDate(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}';
}
