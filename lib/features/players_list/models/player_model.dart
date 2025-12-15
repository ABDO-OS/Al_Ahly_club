class PlayerModel {
  final String name;
  final String position;
  final String? number;
  final String? imageUrl;
  final String? nationality;

  PlayerModel({
    required this.name,
    required this.position,
    this.number,
    this.imageUrl,
    this.nationality,
  });

  factory PlayerModel.fromMap(Map<String, dynamic> map) {
    return PlayerModel(
      name: map['name'] ?? '',
      position: map['position'] ?? '',
      number: map['number'],
      imageUrl: map['imageUrl'],
      nationality: map['nationality'],
    );
  }

  String get positionArabic {
    switch (position.toLowerCase()) {
      case 'goalkeeper':
      case 'حارس مرمى':
        return 'حارس مرمى';
      case 'defender':
      case 'مدافع':
        return 'مدافع';
      case 'midfielder':
      case 'وسط':
        return 'وسط';
      case 'forward':
      case 'attacker':
      case 'مهاجم':
        return 'مهاجم';
      default:
        return position;
    }
  }
}
