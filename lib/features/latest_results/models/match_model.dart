class MatchModel {
  final String homeTeam;
  final String awayTeam;
  final String homeScore;
  final String awayScore;
  final String date;
  final String competition;
  final String? homeTeamLogo;
  final String? awayTeamLogo;

  MatchModel({
    required this.homeTeam,
    required this.awayTeam,
    required this.homeScore,
    required this.awayScore,
    required this.date,
    required this.competition,
    this.homeTeamLogo,
    this.awayTeamLogo,
  });

  factory MatchModel.fromMap(Map<String, dynamic> map) {
    return MatchModel(
      homeTeam: map['homeTeam'] ?? '',
      awayTeam: map['awayTeam'] ?? '',
      homeScore: map['homeScore'] ?? '0',
      awayScore: map['awayScore'] ?? '0',
      date: map['date'] ?? '',
      competition: map['competition'] ?? '',
      homeTeamLogo: map['homeTeamLogo'],
      awayTeamLogo: map['awayTeamLogo'],
    );
  }

  bool get isWin {
    final home = int.tryParse(homeScore) ?? 0;
    final away = int.tryParse(awayScore) ?? 0;
    return home > away;
  }

  bool get isLoss {
    final home = int.tryParse(homeScore) ?? 0;
    final away = int.tryParse(awayScore) ?? 0;
    return home < away;
  }

  bool get isDraw {
    final home = int.tryParse(homeScore) ?? 0;
    final away = int.tryParse(awayScore) ?? 0;
    return home == away;
  }
}

