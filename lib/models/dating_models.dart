class DatingProfile {
  final String id;
  final String name;
  final int age;
  final String city;
  final String country;
  final String localTimeLabel; // e.g. "10:45 AM EAT" or "12:50 AM MST"
  final List<String> languages; // e.g. ["Amharic", "English"]
  final String intention; // e.g. "Serious relationship & family"
  final String lifestyle; // e.g. "Coffee ritual, family-oriented, active"
  final String promptQuestion;
  final String promptAnswer;
  final bool isDiaspora;

  const DatingProfile({
    required this.id,
    required this.name,
    required this.age,
    required this.city,
    required this.country,
    required this.localTimeLabel,
    required this.languages,
    required this.intention,
    required this.lifestyle,
    required this.promptQuestion,
    required this.promptAnswer,
    required this.isDiaspora,
  });
}
