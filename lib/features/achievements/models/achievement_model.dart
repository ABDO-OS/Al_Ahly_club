class AchievementModel {
  final String title;
  final int count;
  final String? imageUrl;
  final String? description;
  final List<String>? years;
  final TrophyType trophyType;

  AchievementModel({
    required this.title,
    required this.count,
    this.imageUrl,
    this.description,
    this.years,
    this.trophyType = TrophyType.generic,
  });

  factory AchievementModel.fromMap(Map<String, dynamic> map) {
    return AchievementModel(
      title: map['title'] ?? map['name'] ?? '',
      count: map['count'] ?? map['total'] ?? 0,
      imageUrl: map['image'] ?? map['icon'],
      description: map['description'],
      years: map['years'] != null ? List<String>.from(map['years']) : null,
    );
  }
}

enum TrophyType {
  championsLeague,
  league,
  cup,
  superCup,
  confederation,
  clubWorldCup,
  arab,
  generic,
}
