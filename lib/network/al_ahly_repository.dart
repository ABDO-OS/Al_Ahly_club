import 'dart:convert';
import 'package:http/http.dart' as http;
import '../features/latest_results/models/match_model.dart';
import '../features/players_list/models/player_model.dart';
import '../features/achievements/models/achievement_model.dart';

class AlAhlyRepository {
  static const String _apiBaseUrl = 'https://board.alahlyegypt.com/api';
  static const String _achievementsUrl =
      'https://www.alahlyegypt.com/ar/football/achievements';

  // List of player slugs to fetch
  static const List<String> _playerSlugs = [
    'mhmd-alshnaoy',
    'mstf-shobyr',
    'yasr-abrahym',
    'mhmd-hany',
    'mroan-aaty',
    'alyo-dyang',
    'niits-gradyshar',
    'amam-aaashor',
    'mhmd-mgdy-afsh',
    'hsyn-alshhat',
    'ahmd-alsyd-zyzo',
    'ahmd-rmdan-bykham',
    'mhmd-aaly-bn-rmdan',
    'mhmd-shryf',
    'tahr-mhmd-tahr',
    'ahmd-nbyl-koka',
    'mhmod-hsn-tryzygyh',
    'ashrf-bn-shrky',
  ];

  /// Fetch latest match results
  Future<List<MatchModel>> getMatchResults() async {
    // Return sample matches for now
    return _getSampleMatches();
  }

  /// Fetch achievements/trophies
  Future<List<AchievementModel>> getAchievements() async {
    try {
      final response = await http.get(
        Uri.parse(_achievementsUrl),
        headers: {
          'User-Agent':
              'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
          'Accept':
              'text/html,application/xhtml+xml,application/xml;q=0.9,*/*;q=0.8',
          'Accept-Language': 'ar,en;q=0.9',
        },
      );

      if (response.statusCode == 200) {
        // For now return official Al Ahly achievements data
        return _getOfficialAchievements();
      }
    } catch (e) {
      print('Error fetching achievements: $e');
    }
    return _getOfficialAchievements();
  }

  /// Official Al Ahly achievements data
  List<AchievementModel> _getOfficialAchievements() {
    return [
      AchievementModel(
        title: 'دوري أبطال أفريقيا',
        count: 12,
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/en/1/1e/CAF_Champions_League_Trophy.png',
        trophyType: TrophyType.championsLeague,
        years: [
          '1982',
          '1987',
          '2001',
          '2005',
          '2006',
          '2008',
          '2012',
          '2013',
          '2020',
          '2021',
          '2023',
          '2024',
        ],
      ),
      AchievementModel(
        title: 'الدوري المصري الممتاز',
        count: 44,
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/ar/thumb/8/86/Egyptian_Premier_League_Trophy.png/200px-Egyptian_Premier_League_Trophy.png',
        trophyType: TrophyType.league,
        years: [
          '1948-49',
          '1949-50',
          '1950-51',
          '1952-53',
          '1953-54',
          '1955-56',
          '1956-57',
          '1957-58',
          '1958-59',
          '1960-61',
          '1961-62',
          '1974-75',
          '1975-76',
          '1976-77',
          '1978-79',
          '1979-80',
          '1980-81',
          '1981-82',
          '1984-85',
          '1985-86',
          '1986-87',
          '1988-89',
          '1993-94',
          '1994-95',
          '1995-96',
          '1996-97',
          '1997-98',
          '1998-99',
          '1999-00',
          '2004-05',
          '2005-06',
          '2006-07',
          '2007-08',
          '2008-09',
          '2009-10',
          '2010-11',
          '2013-14',
          '2015-16',
          '2016-17',
          '2017-18',
          '2018-19',
          '2019-20',
          '2020-21',
          '2022-23',
        ],
      ),
      AchievementModel(
        title: 'كأس مصر',
        count: 38,
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/ar/6/66/Egypt_Cup_Trophy.png',
        trophyType: TrophyType.cup,
        years: [
          '1924',
          '1925',
          '1927',
          '1928',
          '1930',
          '1931',
          '1937',
          '1940',
          '1942',
          '1943',
          '1945',
          '1946',
          '1947',
          '1949',
          '1950',
          '1951',
          '1953',
          '1956',
          '1958',
          '1961',
          '1966',
          '1978',
          '1981',
          '1983',
          '1984',
          '1985',
          '1989',
          '1991',
          '1992',
          '1993',
          '1996',
          '2001',
          '2003',
          '2006',
          '2007',
          '2017',
          '2020',
          '2022',
        ],
      ),
      AchievementModel(
        title: 'كأس السوبر المصري',
        count: 14,
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/ar/thumb/e/e8/Egyptian_Super_Cup_Trophy.png/200px-Egyptian_Super_Cup_Trophy.png',
        trophyType: TrophyType.superCup,
        years: [
          '2003',
          '2005',
          '2006',
          '2007',
          '2008',
          '2010',
          '2014',
          '2015',
          '2017',
          '2018',
          '2019',
          '2021',
          '2022',
          '2023',
        ],
      ),
      AchievementModel(
        title: 'كأس السوبر الأفريقي',
        count: 8,
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/en/thumb/5/5d/CAF_Super_Cup_Trophy.png/200px-CAF_Super_Cup_Trophy.png',
        trophyType: TrophyType.superCup,
        years: ['2002', '2006', '2007', '2009', '2013', '2014', '2021', '2022'],
      ),
      AchievementModel(
        title: 'كأس الكونفدرالية الأفريقية',
        count: 1,
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/en/thumb/4/4d/CAF_Confederation_Cup_Trophy.png/200px-CAF_Confederation_Cup_Trophy.png',
        trophyType: TrophyType.confederation,
        years: ['2014'],
      ),
      AchievementModel(
        title: 'كأس أفريقيا للأندية أبطال الكؤوس',
        count: 4,
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/en/thumb/9/9b/African_Cup_Winners%27_Cup.png/200px-African_Cup_Winners%27_Cup.png',
        trophyType: TrophyType.cup,
        years: ['1984', '1985', '1986', '1993'],
      ),
      AchievementModel(
        title: 'كأس الأفرو آسيوية',
        count: 1,
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/en/thumb/5/5c/Afro-Asian_Cup_of_Nations.png/200px-Afro-Asian_Cup_of_Nations.png',
        trophyType: TrophyType.generic,
        years: ['1988'],
      ),
      AchievementModel(
        title: 'كأس العرب للأندية الأبطال',
        count: 1,
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/en/thumb/c/c0/Arab_Club_Champions_Cup.png/200px-Arab_Club_Champions_Cup.png',
        trophyType: TrophyType.arab,
        years: ['1996'],
      ),
      AchievementModel(
        title: 'كأس السوبر العربي',
        count: 1,
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/en/thumb/1/1d/Arab_Super_Cup.png/200px-Arab_Super_Cup.png',
        trophyType: TrophyType.arab,
        years: ['1997'],
      ),
      AchievementModel(
        title: 'كأس العالم للأندية - المركز الثالث',
        count: 4,
        imageUrl:
            'https://upload.wikimedia.org/wikipedia/en/thumb/e/e9/FIFA_Club_World_Cup_Trophy.png/200px-FIFA_Club_World_Cup_Trophy.png',
        trophyType: TrophyType.clubWorldCup,
        years: ['2006', '2020', '2021', '2023'],
      ),
    ];
  }

  /// Fetch players from individual API endpoints
  Future<List<PlayerModel>> getPlayers() async {
    final List<PlayerModel> players = [];

    for (final slug in _playerSlugs) {
      try {
        final player = await _fetchPlayerBySlug(slug);
        if (player != null) {
          players.add(player);
        }
      } catch (e) {
        print('Error fetching player $slug: $e');
      }
    }

    // If no players fetched, return fallback data
    if (players.isEmpty) {
      return _getFallbackPlayers();
    }

    return players;
  }

  /// Fetch a single player by slug
  Future<PlayerModel?> _fetchPlayerBySlug(String slug) async {
    try {
      final response = await http.get(
        Uri.parse('$_apiBaseUrl/sports/players/$slug'),
        headers: {
          'User-Agent':
              'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
          'Accept': 'application/json',
          'Accept-Language': 'ar,en;q=0.9',
        },
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return _parsePlayerFromApi(data);
      }
    } catch (e) {
      print('Error fetching player $slug: $e');
    }
    return null;
  }

  /// Parse player data from API response
  PlayerModel _parsePlayerFromApi(Map<String, dynamic> data) {
    // Handle nested data structure
    final playerData = data['data'] ?? data;

    // Extract image URL - try different possible field names
    String? imageUrl;
    if (playerData['image'] != null) {
      imageUrl = playerData['image'];
    } else if (playerData['photo'] != null) {
      imageUrl = playerData['photo'];
    } else if (playerData['avatar'] != null) {
      imageUrl = playerData['avatar'];
    } else if (playerData['picture'] != null) {
      imageUrl = playerData['picture'];
    } else if (playerData['player_image'] != null) {
      imageUrl = playerData['player_image'];
    }

    // Extract position
    String position = '';
    if (playerData['position'] != null) {
      position = playerData['position'];
    } else if (playerData['role'] != null) {
      position = playerData['role'];
    } else if (playerData['player_position'] != null) {
      position = playerData['player_position'];
    }

    // Extract number
    String? number;
    if (playerData['number'] != null) {
      number = playerData['number'].toString();
    } else if (playerData['shirt_number'] != null) {
      number = playerData['shirt_number'].toString();
    } else if (playerData['jersey_number'] != null) {
      number = playerData['jersey_number'].toString();
    }

    return PlayerModel(
      name:
          playerData['name'] ??
          playerData['title'] ??
          playerData['player_name'] ??
          '',
      position: position,
      number: number,
      imageUrl: imageUrl,
      nationality:
          playerData['nationality'] ??
          playerData['country'] ??
          playerData['nation'],
    );
  }

  /// Sample match data
  List<MatchModel> _getSampleMatches() {
    return [
      MatchModel(
        homeTeam: 'الأهلي',
        awayTeam: 'الزمالك',
        homeScore: '3',
        awayScore: '0',
        date: '2024-12-10',
        competition: 'الدوري المصري',
      ),
      MatchModel(
        homeTeam: 'الأهلي',
        awayTeam: 'بيراميدز',
        homeScore: '2',
        awayScore: '1',
        date: '2024-12-05',
        competition: 'الدوري المصري',
      ),
      MatchModel(
        homeTeam: 'الترجي',
        awayTeam: 'الأهلي',
        homeScore: '0',
        awayScore: '1',
        date: '2024-11-30',
        competition: 'دوري أبطال أفريقيا',
      ),
      MatchModel(
        homeTeam: 'الأهلي',
        awayTeam: 'المصري',
        homeScore: '4',
        awayScore: '0',
        date: '2024-11-25',
        competition: 'الدوري المصري',
      ),
      MatchModel(
        homeTeam: 'سموحة',
        awayTeam: 'الأهلي',
        homeScore: '1',
        awayScore: '2',
        date: '2024-11-20',
        competition: 'الدوري المصري',
      ),
      MatchModel(
        homeTeam: 'الأهلي',
        awayTeam: 'إنبي',
        homeScore: '3',
        awayScore: '1',
        date: '2024-11-15',
        competition: 'كأس مصر',
      ),
    ];
  }

  /// Fallback player data if API fails
  List<PlayerModel> _getFallbackPlayers() {
    return [
      // Goalkeepers
      PlayerModel(
        name: 'محمد الشناوي',
        position: 'حارس مرمى',
        number: '1',
        nationality: 'مصر',
      ),
      PlayerModel(
        name: 'مصطفى شوبير',
        position: 'حارس مرمى',
        number: '88',
        nationality: 'مصر',
      ),
      // Defenders
      PlayerModel(
        name: 'ياسر إبراهيم',
        position: 'مدافع',
        number: '6',
        nationality: 'مصر',
      ),
      PlayerModel(
        name: 'محمد هاني',
        position: 'مدافع',
        number: '2',
        nationality: 'مصر',
      ),
      PlayerModel(
        name: 'مروان عطية',
        position: 'مدافع',
        number: '26',
        nationality: 'مصر',
      ),
      PlayerModel(
        name: 'أليو ديانج',
        position: 'مدافع',
        number: '4',
        nationality: 'مالي',
      ),
      PlayerModel(
        name: 'نيتس جراديشار',
        position: 'مدافع',
        number: '3',
        nationality: 'سلوفينيا',
      ),
      // Midfielders
      PlayerModel(
        name: 'إمام عاشور',
        position: 'وسط',
        number: '14',
        nationality: 'مصر',
      ),
      PlayerModel(
        name: 'محمد مجدي أفشة',
        position: 'وسط',
        number: '7',
        nationality: 'مصر',
      ),
      PlayerModel(
        name: 'حسين الشحات',
        position: 'وسط',
        number: '10',
        nationality: 'مصر',
      ),
      PlayerModel(
        name: 'أحمد السيد زيزو',
        position: 'وسط',
        number: '21',
        nationality: 'مصر',
      ),
      PlayerModel(
        name: 'أحمد رمضان بيكهام',
        position: 'وسط',
        number: '8',
        nationality: 'مصر',
      ),
      PlayerModel(
        name: 'محمد علي بن رمضان',
        position: 'وسط',
        number: '30',
        nationality: 'مصر',
      ),
      // Forwards
      PlayerModel(
        name: 'محمد شريف',
        position: 'مهاجم',
        number: '9',
        nationality: 'مصر',
      ),
      PlayerModel(
        name: 'طاهر محمد طاهر',
        position: 'مهاجم',
        number: '18',
        nationality: 'مصر',
      ),
      PlayerModel(
        name: 'أحمد نبيل كوكا',
        position: 'مهاجم',
        number: '11',
        nationality: 'مصر',
      ),
      PlayerModel(
        name: 'محمود حسن تريزيجيه',
        position: 'مهاجم',
        number: '17',
        nationality: 'مصر',
      ),
      PlayerModel(
        name: 'أشرف بن شرقي',
        position: 'مهاجم',
        number: '20',
        nationality: 'المغرب',
      ),
    ];
  }
}
