import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const F1App());
}

const _drivers = <Driver>[
  Driver(
    name: 'Mika Häkkinen',
    country: 'Finland',
    team: 'McLaren',
    car: 'McLaren MP4/13',
    article: 'Mika Häkkinen',
    number: 8,
    points: 100,
    wins: 8,
    podiums: 11,
    poles: 9,
    color: Color(0xFF00A8E0),
    bio:
        'The Flying Finn delivered a remarkable season of speed and composure. '
        'Driving the McLaren MP4/13, Häkkinen won his first Drivers’ Championship '
        'at the final round in Japan.',
    moment: '1998 World Champion',
  ),
  Driver(
    name: 'Michael Schumacher',
    country: 'Germany',
    team: 'Ferrari',
    car: 'Ferrari F300',
    article: 'Michael Schumacher',
    number: 3,
    points: 86,
    wins: 6,
    podiums: 11,
    poles: 3,
    color: Color(0xFFE10600),
    bio:
        'Schumacher took the title fight to the final race with six victories '
        'for Ferrari. His season ended at Suzuka after a dramatic stall on the '
        'grid and a late-race tyre failure.',
    moment: 'Six wins for Ferrari',
  ),
  Driver(
    name: 'David Coulthard',
    country: 'United Kingdom',
    team: 'McLaren',
    car: 'McLaren MP4/13',
    article: 'David Coulthard',
    number: 7,
    points: 56,
    wins: 1,
    podiums: 9,
    poles: 0,
    color: Color(0xFF00A8E0),
    bio:
        'Coulthard helped McLaren secure the Constructors’ Championship. He '
        'won at Imola and was a regular presence on the podium in the team’s '
        'fast, Adrian Newey-designed MP4/13.',
    moment: 'Imola Grand Prix winner',
  ),
  Driver(
    name: 'Eddie Irvine',
    country: 'United Kingdom',
    team: 'Ferrari',
    car: 'Ferrari F300',
    article: 'Eddie Irvine (racing driver)',
    number: 4,
    points: 47,
    wins: 0,
    podiums: 4,
    poles: 0,
    color: Color(0xFFE10600),
    bio:
        'Irvine played a key supporting role in Ferrari’s title campaign. He '
        'scored four podiums and finished fourth in the Drivers’ standings, '
        'his strongest season to that point.',
    moment: 'Fourth in the championship',
  ),
  Driver(
    name: 'Jacques Villeneuve',
    country: 'Canada',
    team: 'Williams',
    car: 'Williams FW20',
    article: 'Jacques Villeneuve',
    number: 1,
    points: 21,
    wins: 0,
    podiums: 2,
    poles: 0,
    color: Color(0xFF005AFF),
    bio:
        'The reigning champion returned to defend his crown with Williams. '
        'Villeneuve scored two podiums during a difficult year for the FW20 '
        'and ended the season fifth overall.',
    moment: 'Reigning world champion',
  ),
  Driver(
    name: 'Damon Hill',
    country: 'United Kingdom',
    team: 'Jordan',
    car: 'Jordan 198',
    article: 'Damon Hill',
    number: 9,
    points: 20,
    wins: 1,
    podiums: 1,
    poles: 0,
    color: Color(0xFFFFD000),
    bio:
        'Hill gave Jordan its first Formula One victory at the rain-soaked '
        'Belgian Grand Prix. It was a landmark result for the team and his '
        'first win since leaving Williams.',
    moment: 'Jordan’s first F1 victory',
  ),
  Driver(
    name: 'Heinz-Harald Frentzen',
    country: 'Germany',
    team: 'Williams',
    car: 'Williams FW20',
    article: 'Heinz-Harald Frentzen',
    number: 2,
    points: 17,
    wins: 0,
    podiums: 3,
    poles: 1,
    color: Color(0xFF005AFF),
    bio:
        'In his first season with Williams, Frentzen took pole position for '
        'the French Grand Prix and scored three podiums. He finished the year '
        'tied on points with Alexander Wurz.',
    moment: 'French Grand Prix pole sitter',
  ),
  Driver(
    name: 'Alexander Wurz',
    country: 'Austria',
    team: 'Benetton',
    car: 'Benetton B198',
    article: 'Alexander Wurz',
    number: 6,
    points: 17,
    wins: 0,
    podiums: 3,
    poles: 0,
    color: Color(0xFF00A65A),
    bio:
        'Wurz made an immediate impression as a full-time Benetton driver. '
        'Three podium finishes in his rookie season put him among the leading '
        'young talents on the grid.',
    moment: 'Three rookie-season podiums',
  ),
  Driver(
    name: 'Giancarlo Fisichella',
    country: 'Italy',
    team: 'Benetton',
    car: 'Benetton B198',
    article: 'Giancarlo Fisichella',
    number: 5,
    points: 16,
    wins: 0,
    podiums: 2,
    poles: 0,
    color: Color(0xFF00A65A),
    bio:
        'Fisichella produced a string of strong drives for Benetton, including '
        'a podium at the Austrian Grand Prix. He ended the season eighth in '
        'the championship.',
    moment: 'Austrian Grand Prix podium',
  ),
  Driver(
    name: 'Ralf Schumacher',
    country: 'Germany',
    team: 'Jordan',
    car: 'Jordan 198',
    article: 'Ralf Schumacher',
    number: 10,
    points: 14,
    wins: 0,
    podiums: 2,
    poles: 0,
    color: Color(0xFFFFD000),
    bio:
        'Ralf Schumacher scored two podiums in his second Formula One season '
        'with Jordan. His consistency helped the team finish a best-ever '
        'fourth in the Constructors’ Championship.',
    moment: 'Two podium finishes',
  ),
  Driver(
    name: 'Jean Alesi',
    country: 'France',
    team: 'Sauber',
    car: 'Sauber C17',
    article: 'Jean Alesi',
    number: 14,
    points: 9,
    wins: 0,
    podiums: 0,
    poles: 0,
    color: Color(0xFF008C95),
    bio:
        'Alesi joined Sauber for 1998 and brought experience and speed to the '
        'team. He scored points on several occasions and finished the season '
        'in the top ten.',
    moment: 'Sauber’s leading scorer',
  ),
  Driver(
    name: 'Rubens Barrichello',
    country: 'Brazil',
    team: 'Stewart',
    car: 'Stewart SF02',
    article: 'Rubens Barrichello',
    number: 18,
    points: 4,
    wins: 0,
    podiums: 1,
    poles: 0,
    color: Color(0xFF1F5E3B),
    bio:
        'Barrichello secured a superb second place at Monaco for the young '
        'Stewart team. It was the outfit’s first podium and one of the season’s '
        'standout drives.',
    moment: 'Stewart’s first podium',
  ),
  Driver(
    name: 'Mika Salo',
    country: 'Finland',
    team: 'Arrows',
    car: 'Arrows A19',
    article: 'Mika Salo',
    number: 15,
    points: 3,
    wins: 0,
    podiums: 0,
    poles: 0,
    color: Color(0xFF202C72),
    bio:
        'Salo joined Arrows for the 1998 campaign and scored points in three '
        'races. His steady performances helped the team through a challenging '
        'season.',
    moment: 'Three points finishes',
  ),
  Driver(
    name: 'Pedro Diniz',
    country: 'Brazil',
    team: 'Arrows',
    car: 'Arrows A19',
    article: 'Pedro Diniz',
    number: 16,
    points: 3,
    wins: 0,
    podiums: 0,
    poles: 0,
    color: Color(0xFF202C72),
    bio:
        'Diniz completed his third Formula One season with Arrows. He scored '
        'points at the Luxembourg and Japanese Grands Prix, helping the team '
        'finish seventh in the standings.',
    moment: 'Points at two Grands Prix',
  ),
  Driver(
    name: 'Johnny Herbert',
    country: 'United Kingdom',
    team: 'Sauber',
    car: 'Sauber C17',
    article: 'Johnny Herbert',
    number: 17,
    points: 1,
    wins: 0,
    podiums: 0,
    poles: 0,
    color: Color(0xFF008C95),
    bio:
        'Herbert brought Grand Prix-winning experience to Sauber. A sixth '
        'place at the Hungarian Grand Prix gave him a point in the 1998 '
        'Drivers’ Championship.',
    moment: 'Hungarian Grand Prix points',
  ),
  Driver(
    name: 'Jarno Trulli',
    country: 'Italy',
    team: 'Prost',
    car: 'Prost AP01',
    article: 'Jarno Trulli',
    number: 15,
    points: 1,
    wins: 0,
    podiums: 0,
    poles: 0,
    color: Color(0xFF2046A8),
    bio:
        'Trulli stepped up to a full-time seat with Prost in 1998. He scored '
        'his first championship point at the Belgian Grand Prix and showed '
        'impressive qualifying pace.',
    moment: 'First full Formula One season',
  ),
  Driver(
    name: 'Olivier Panis',
    country: 'France',
    team: 'Prost',
    car: 'Prost AP01',
    article: 'Olivier Panis',
    number: 14,
    points: 0,
    wins: 0,
    podiums: 0,
    poles: 0,
    color: Color(0xFF2046A8),
    bio:
        'Panis returned to racing after the injuries he suffered in 1997. '
        'The Frenchman steadily rebuilt his form with Prost over the course '
        'of the season.',
    moment: 'Return from injury',
  ),
  Driver(
    name: 'Jos Verstappen',
    country: 'Netherlands',
    team: 'Stewart',
    car: 'Stewart SF02',
    article: 'Jos Verstappen',
    number: 20,
    points: 0,
    wins: 0,
    podiums: 0,
    poles: 0,
    color: Color(0xFF1F5E3B),
    bio:
        'Verstappen joined Stewart partway through the season, taking over '
        'the second car from the Austrian Grand Prix onward. He contested '
        'the final seven rounds of the championship.',
    moment: 'Joined Stewart mid-season',
  ),
  Driver(
    name: 'Jan Magnussen',
    country: 'Denmark',
    team: 'Stewart',
    car: 'Stewart SF02',
    article: 'Jan Magnussen',
    number: 21,
    points: 0,
    wins: 0,
    podiums: 0,
    poles: 0,
    color: Color(0xFF1F5E3B),
    bio:
        'Magnussen began the year as Barrichello’s teammate at Stewart. He '
        'contested the first seven rounds of the season before the team made '
        'a driver change.',
    moment: 'Stewart’s inaugural season',
  ),
  Driver(
    name: 'Toranosuke Takagi',
    country: 'Japan',
    team: 'Tyrrell',
    car: 'Tyrrell 026',
    article: 'Toranosuke Takagi',
    number: 22,
    points: 1,
    wins: 0,
    podiums: 0,
    poles: 0,
    color: Color(0xFF00A0A8),
    bio:
        'Takagi made his Formula One debut with Tyrrell in 1998. A strong '
        'drive at the British Grand Prix earned him his first and only point '
        'of the season.',
    moment: 'British Grand Prix points',
  ),
  Driver(
    name: 'Ricardo Rosset',
    country: 'Brazil',
    team: 'Tyrrell',
    car: 'Tyrrell 026',
    article: 'Ricardo Rosset',
    number: 23,
    points: 0,
    wins: 0,
    podiums: 0,
    poles: 0,
    color: Color(0xFF00A0A8),
    bio:
        'Rosset drove for Tyrrell in 1998, his second season in Formula One. '
        'He competed in the opening rounds before the team changed its '
        'driver line-up.',
    moment: 'Tyrrell’s early-season driver',
  ),
  Driver(
    name: 'Shinji Nakano',
    country: 'Japan',
    team: 'Minardi',
    car: 'Minardi M198',
    article: 'Shinji Nakano',
    number: 24,
    points: 0,
    wins: 0,
    podiums: 0,
    poles: 0,
    color: Color(0xFF292929),
    bio:
        'Nakano joined Minardi for the 1998 season after making his debut the '
        'previous year. He completed the campaign with the Italian team.',
    moment: 'Minardi regular',
  ),
  Driver(
    name: 'Esteban Tuero',
    country: 'Argentina',
    team: 'Minardi',
    car: 'Minardi M198',
    article: 'Esteban Tuero',
    number: 25,
    points: 0,
    wins: 0,
    podiums: 0,
    poles: 0,
    color: Color(0xFF292929),
    bio:
        'Tuero made his Formula One debut with Minardi at just 19 years old. '
        'He became one of the youngest drivers to start a Grand Prix at the '
        'time.',
    moment: 'Youngest driver on the grid',
  ),
];

class Driver {
  const Driver({
    required this.name,
    required this.country,
    required this.team,
    required this.car,
    required this.article,
    required this.number,
    required this.points,
    required this.wins,
    required this.podiums,
    required this.poles,
    required this.color,
    required this.bio,
    required this.moment,
  });

  final String name;
  final String country;
  final String team;
  final String car;
  final String article;
  final int number;
  final int points;
  final int wins;
  final int podiums;
  final int poles;
  final Color color;
  final String bio;
  final String moment;
}

abstract interface class PhotoCatalog {
  Future<Uri?> portraitFor(String title);
  Future<List<RacingPhoto>> photosFor(String title);
}

class RacingPhoto {
  const RacingPhoto({
    required this.image,
    required this.source,
    required this.credit,
    required this.license,
  });

  final Uri image;
  final Uri source;
  final String credit;
  final String license;
}

class WikimediaRacingPhotoCatalog implements PhotoCatalog {
  final Map<String, Future<Uri?>> _portraits = {};
  final Map<String, Future<List<RacingPhoto>>> _requests = {};
  final List<Completer<void>> _waitingRequests = [];
  int _activeRequests = 0;

  @override
  Future<Uri?> portraitFor(String title) =>
      _portraits.putIfAbsent(_imageKey(title), () => _loadPortrait(title));

  Future<Uri?> _loadPortrait(String title) async {
    final uri = Uri.https('en.wikipedia.org', '/w/api.php', {
      'action': 'query',
      'format': 'json',
      'formatversion': '2',
      'prop': 'pageimages',
      'piprop': 'thumbnail',
      'pithumbsize': '1200',
      'redirects': '1',
      'origin': '*',
      'titles': title,
    });
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw StateError(
        'Wikipedia portrait lookup failed with HTTP ${response.statusCode}.',
      );
    }

    final payload = jsonDecode(response.body) as Map<String, dynamic>;
    final apiError = payload['error'] as Map<String, dynamic>?;
    if (apiError != null) {
      throw StateError(
        'Wikipedia portrait lookup failed: ${apiError['info']}.',
      );
    }
    final pages =
        (payload['query'] as Map<String, dynamic>?)?['pages'] as List? ??
        const [];
    for (final page in pages.cast<Map<String, dynamic>>()) {
      final thumbnail = page['thumbnail'] as Map<String, dynamic>?;
      final source = thumbnail?['source'] as String?;
      if (source != null) return Uri.parse(source);
    }
    return null;
  }

  @override
  Future<List<RacingPhoto>> photosFor(String title) =>
      _requests.putIfAbsent(_imageKey(title), () => _load(title));

  Future<List<RacingPhoto>> _load(String title) async {
    if (_activeRequests >= 4) {
      final turn = Completer<void>();
      _waitingRequests.add(turn);
      await turn.future;
    }
    _activeRequests++;
    try {
      return await _search(title);
    } finally {
      _activeRequests--;
      if (_waitingRequests.isNotEmpty) {
        _waitingRequests.removeAt(0).complete();
      }
    }
  }

  Future<List<RacingPhoto>> _search(String title) async {
    final driver = _driverForPhoto(title);
    final searchTerm = driver != null
        ? '"${driver.name}" 1998 filetype:bitmap'
        : '"$title" 1998 filetype:bitmap';
    final uri = Uri.https('commons.wikimedia.org', '/w/api.php', {
      'action': 'query',
      'format': 'json',
      'formatversion': '2',
      'generator': 'search',
      'gsrsearch': searchTerm,
      'gsrnamespace': '6',
      'gsrlimit': '12',
      'prop': 'imageinfo',
      'iiprop': 'url|extmetadata',
      'iiurlwidth': '1200',
      'origin': '*',
    });
    final response = await http.get(uri);
    if (response.statusCode != 200) {
      throw StateError(
        'Wikimedia Commons photo lookup failed with HTTP '
        '${response.statusCode}.',
      );
    }

    final payload = jsonDecode(response.body) as Map<String, dynamic>;
    final apiError = payload['error'] as Map<String, dynamic>?;
    if (apiError != null) {
      throw StateError(
        'Wikimedia Commons photo search failed: ${apiError['info']}.',
      );
    }
    final query = payload['query'] as Map<String, dynamic>?;
    final pages = query?['pages'] as List? ?? const [];
    final photos = <RacingPhoto>[];
    for (final page in pages.cast<Map<String, dynamic>>()) {
      final imageInfos = page['imageinfo'] as List?;
      if (imageInfos == null || imageInfos.isEmpty) continue;
      final imageInfo = imageInfos.first;
      if (imageInfo is! Map<String, dynamic>) continue;

      final metadata = imageInfo['extmetadata'] as Map<String, dynamic>? ?? {};
      final original = imageInfo['url'] as String?;
      final thumbnail = imageInfo['thumburl'] as String?;
      final source = imageInfo['descriptionurl'] as String?;
      final details = <String>[
        page['title'] as String? ?? '',
        for (final key in ['ObjectName', 'ImageDescription', 'Categories'])
          (metadata[key] as Map<String, dynamic>?)?['value'] as String? ?? '',
      ].join(' ');
      if (!_isRelevantArchivePhoto(details, title, driver)) continue;
      if (thumbnail == null && original == null || source == null) continue;

      final artist = _plainText(
        (metadata['Artist'] as Map<String, dynamic>?)?['value'] as String? ??
            '',
      );
      final license = _plainText(
        (metadata['LicenseShortName'] as Map<String, dynamic>?)?['value']
                as String? ??
            'Wikimedia Commons',
      );
      photos.add(
        RacingPhoto(
          image: Uri.parse(thumbnail ?? original!),
          source: Uri.parse(source),
          credit: artist.isEmpty ? 'Wikimedia Commons' : artist,
          license: license,
        ),
      );
      if (photos.length == 3) break;
    }
    return photos;
  }

  bool _isRelevantArchivePhoto(String details, String title, Driver? driver) {
    final content = _plainText(details).toLowerCase();
    if (!content.contains('1998')) return false;
    if (driver != null) {
      return content.contains(driver.name.toLowerCase());
    }
    final driverCar = _driverForCar(title);
    if (driverCar != null) {
      return content.contains(title.toLowerCase());
    }
    return content.contains('formula one') ||
        content.contains('formula 1') ||
        content.contains('grand prix') ||
        content.contains('f1');
  }

  String _plainText(String value) =>
      value.replaceAll(RegExp('<[^>]*>'), ' ').replaceAll('&amp;', '&').trim();

  Driver? _driverForPhoto(String title) {
    for (final driver in _drivers) {
      if (_imageKey(driver.article) == _imageKey(title) ||
          _imageKey(driver.name) == _imageKey(title)) {
        return driver;
      }
    }
    return null;
  }
}

String _imageKey(String title) =>
    title.toLowerCase().replaceAll('_', ' ').trim();

Driver? _driverForCar(String title) {
  for (final driver in _drivers) {
    if (_imageKey(driver.car) == _imageKey(title)) return driver;
  }
  return null;
}

class F1App extends StatefulWidget {
  const F1App({super.key, this.photoCatalog});

  final PhotoCatalog? photoCatalog;

  @override
  State<F1App> createState() => _F1AppState();
}

class _F1AppState extends State<F1App> {
  late final PhotoCatalog _photoCatalog =
      widget.photoCatalog ?? WikimediaRacingPhotoCatalog();
  final ValueNotifier<Set<String>> _favorites = ValueNotifier({});
  final ValueNotifier<bool?> _darkMode = ValueNotifier(null);

  @override
  void dispose() {
    _favorites.dispose();
    _darkMode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool?>(
    valueListenable: _darkMode,
    builder: (context, darkMode, _) => MaterialApp(
      title: 'Gridline 98 — Formula One',
      debugShowCheckedModeBanner: false,
      theme: _themeFor(false),
      darkTheme: _themeFor(true),
      themeMode: darkMode == true ? ThemeMode.dark : ThemeMode.light,
      home: DriversHomePage(
        photoCatalog: _photoCatalog,
        favorites: _favorites,
        darkMode: _darkMode,
      ),
    ),
  );
}

ThemeData _themeFor(bool isDark) => ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFFE10600),
    brightness: isDark ? Brightness.dark : Brightness.light,
  ),
  fontFamily: 'Arial',
);

class DriversHomePage extends StatefulWidget {
  const DriversHomePage({
    required this.photoCatalog,
    required this.favorites,
    required this.darkMode,
    super.key,
  });

  final PhotoCatalog photoCatalog;
  final ValueNotifier<Set<String>> favorites;
  final ValueNotifier<bool?> darkMode;

  @override
  State<DriversHomePage> createState() => _DriversHomePageState();
}

class _DriversHomePageState extends State<DriversHomePage> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedTeam = 'All teams';
  bool _favoritesOnly = false;

  static final _teams = [
    'All teams',
    ...{for (final driver in _drivers) driver.team},
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Driver> _filteredDrivers() {
    final query = _searchController.text.trim().toLowerCase();
    return _drivers.where((driver) {
      final matchesTeam =
          _selectedTeam == 'All teams' || driver.team == _selectedTeam;
      final matchesSearch =
          query.isEmpty ||
          '${driver.name} ${driver.team} ${driver.country} ${driver.car}'
              .toLowerCase()
              .contains(query);
      final matchesFavorite =
          !_favoritesOnly || widget.favorites.value.contains(driver.name);
      return matchesTeam && matchesSearch && matchesFavorite;
    }).toList();
  }

  void _toggleFavorite(Driver driver) {
    final updated = {...widget.favorites.value};
    if (!updated.add(driver.name)) updated.remove(driver.name);
    widget.favorites.value = updated;
  }

  void _openDriver(Driver driver) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DriverDetailsPage(
          driver: driver,
          photoCatalog: widget.photoCatalog,
          favorites: widget.favorites,
          darkMode: widget.darkMode,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool?>(
    valueListenable: widget.darkMode,
    builder: (context, themeMode, _) => LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 1100;
        final isDark = themeMode ?? !isDesktop;
        final background = isDark
            ? const Color(0xFF080B10)
            : const Color(0xFFF5F4F6);
        final foreground = isDark ? Colors.white : const Color(0xFF191923);
        final muted = isDark
            ? const Color(0xFF9BA7B8)
            : const Color(0xFF777481);
        final visibleDrivers = _filteredDrivers();

        return Theme(
          data: _themeFor(isDark),
          child: Scaffold(
            backgroundColor: background,
            body: SafeArea(
              child: Column(
                children: [
                  _TopBar(
                    isDesktop: isDesktop,
                    isDark: isDark,
                    foreground: foreground,
                    favoritesOnly: _favoritesOnly,
                    onFavoritesTap: () =>
                        setState(() => _favoritesOnly = !_favoritesOnly),
                    onThemeToggle: () => widget.darkMode.value = !isDark,
                  ),
                  Expanded(
                    child: Align(
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1320),
                        child: CustomScrollView(
                          slivers: [
                            SliverPadding(
                              padding: EdgeInsets.fromLTRB(
                                isDesktop ? 32 : 16,
                                isDesktop ? 30 : 18,
                                isDesktop ? 32 : 16,
                                12,
                              ),
                              sliver: SliverList(
                                delegate: SliverChildListDelegate([
                                  _PageIntro(
                                    isDesktop: isDesktop,
                                    isDark: isDark,
                                    foreground: foreground,
                                    muted: muted,
                                  ),
                                  const SizedBox(height: 22),
                                  _SearchField(
                                    isDark: isDark,
                                    controller: _searchController,
                                    onChanged: (_) => setState(() {}),
                                  ),
                                  const SizedBox(height: 14),
                                  _TeamFilters(
                                    teams: _teams,
                                    selectedTeam: _selectedTeam,
                                    isDark: isDark,
                                    onSelected: (team) =>
                                        setState(() => _selectedTeam = team),
                                  ),
                                  const SizedBox(height: 20),
                                  _ResultsHeader(
                                    count: visibleDrivers.length,
                                    isDesktop: isDesktop,
                                    muted: muted,
                                  ),
                                  const SizedBox(height: 12),
                                ]),
                              ),
                            ),
                            if (visibleDrivers.isEmpty)
                              SliverFillRemaining(
                                hasScrollBody: false,
                                child: Center(
                                  child: Text(
                                    _favoritesOnly
                                        ? 'No saved drivers yet'
                                        : 'No drivers match your search',
                                    style: TextStyle(
                                      color: muted,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              )
                            else if (isDesktop)
                              SliverPadding(
                                padding: const EdgeInsets.fromLTRB(
                                  32,
                                  0,
                                  32,
                                  36,
                                ),
                                sliver: SliverLayoutBuilder(
                                  builder: (context, geometry) {
                                    final columns =
                                        (geometry.crossAxisExtent / 300)
                                            .floor()
                                            .clamp(3, 4);
                                    return SliverGrid(
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount: columns,
                                            crossAxisSpacing: 16,
                                            mainAxisSpacing: 16,
                                            childAspectRatio: 0.79,
                                          ),
                                      delegate: SliverChildBuilderDelegate(
                                        (context, index) => _DriverGridCard(
                                          driver: visibleDrivers[index],
                                          photoCatalog: widget.photoCatalog,
                                          favorites: widget.favorites,
                                          isDark: isDark,
                                          onTap: () => _openDriver(
                                            visibleDrivers[index],
                                          ),
                                          onFavorite: () => _toggleFavorite(
                                            visibleDrivers[index],
                                          ),
                                        ),
                                        childCount: visibleDrivers.length,
                                      ),
                                    );
                                  },
                                ),
                              )
                            else
                              SliverPadding(
                                padding: const EdgeInsets.fromLTRB(
                                  14,
                                  0,
                                  14,
                                  24,
                                ),
                                sliver: SliverList.separated(
                                  itemCount: visibleDrivers.length,
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(height: 10),
                                  itemBuilder: (context, index) =>
                                      _DriverListTile(
                                        driver: visibleDrivers[index],
                                        photoCatalog: widget.photoCatalog,
                                        favorites: widget.favorites,
                                        isDark: isDark,
                                        onTap: () =>
                                            _openDriver(visibleDrivers[index]),
                                        onFavorite: () => _toggleFavorite(
                                          visibleDrivers[index],
                                        ),
                                      ),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.isDesktop,
    required this.isDark,
    required this.foreground,
    required this.favoritesOnly,
    required this.onFavoritesTap,
    required this.onThemeToggle,
  });

  final bool isDesktop;
  final bool isDark;
  final Color foreground;
  final bool favoritesOnly;
  final VoidCallback onFavoritesTap;
  final VoidCallback onThemeToggle;

  @override
  Widget build(BuildContext context) => Container(
    height: 62,
    padding: EdgeInsets.symmetric(horizontal: isDesktop ? 28 : 18),
    decoration: BoxDecoration(
      color: isDark ? const Color(0xFF11161E) : Colors.white,
      border: Border(
        bottom: BorderSide(
          color: isDark ? const Color(0xFF29313D) : const Color(0xFFE9E6EC),
        ),
      ),
    ),
    child: Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: const Color(0xFFE10600),
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: const Text(
            'F1',
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w900,
              fontStyle: FontStyle.italic,
            ),
          ),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Text(
            'GRIDLINE 98',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: foreground,
              fontSize: 15,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.1,
            ),
          ),
        ),
        if (isDesktop)
          Text(
            'THE 1998 SEASON',
            style: TextStyle(
              color: isDark ? const Color(0xFF9BA7B8) : const Color(0xFF898591),
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
            ),
          ),
        if (isDesktop) const SizedBox(width: 12),
        IconButton(
          tooltip: favoritesOnly ? 'Show all drivers' : 'Show saved drivers',
          onPressed: onFavoritesTap,
          icon: Icon(
            favoritesOnly ? Icons.favorite : Icons.favorite_border,
            color: favoritesOnly ? const Color(0xFFE10600) : foreground,
            size: 21,
          ),
        ),
        IconButton(
          tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
          onPressed: onThemeToggle,
          icon: Icon(
            isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            color: foreground,
            size: 20,
          ),
        ),
      ],
    ),
  );
}

class _PageIntro extends StatelessWidget {
  const _PageIntro({
    required this.isDesktop,
    required this.isDark,
    required this.foreground,
    required this.muted,
  });

  final bool isDesktop;
  final bool isDark;
  final Color foreground;
  final Color muted;

  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'THE GRID · 1998',
              style: TextStyle(
                color: const Color(0xFFE10600),
                fontSize: 10,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.6,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              isDesktop ? 'Meet the drivers' : 'The drivers',
              style: TextStyle(
                color: foreground,
                fontSize: isDesktop ? 31 : 27,
                height: 1.05,
                fontWeight: FontWeight.w900,
                letterSpacing: -0.8,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              '23 drivers. 11 teams. One unforgettable season.',
              style: TextStyle(color: muted, fontSize: 13),
            ),
          ],
        ),
      ),
      if (isDesktop)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF141A23) : Colors.white,
            border: Border.all(
              color: isDark ? const Color(0xFF29313D) : const Color(0xFFE7E4EA),
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            '23 DRIVERS',
            style: TextStyle(
              color: isDark ? const Color(0xFF9BA7B8) : const Color(0xFF777481),
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.6,
            ),
          ),
        ),
    ],
  );
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.isDark,
    required this.controller,
    required this.onChanged,
  });

  final bool isDark;
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    onChanged: onChanged,
    style: TextStyle(
      color: isDark ? Colors.white : const Color(0xFF26232D),
      fontSize: 14,
    ),
    decoration: InputDecoration(
      hintText: 'Search drivers, teams, or countries',
      hintStyle: TextStyle(
        color: isDark ? const Color(0xFF8793A3) : const Color(0xFF96919D),
        fontSize: 13,
      ),
      prefixIcon: const Icon(
        Icons.search_rounded,
        color: Color(0xFFE10600),
        size: 21,
      ),
      filled: true,
      fillColor: isDark ? const Color(0xFF141A23) : Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: BorderSide(
          color: isDark ? const Color(0xFF29313D) : const Color(0xFFE5E1E9),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(13),
        borderSide: const BorderSide(color: Color(0xFFE10600), width: 1.3),
      ),
    ),
  );
}

class _TeamFilters extends StatelessWidget {
  const _TeamFilters({
    required this.teams,
    required this.selectedTeam,
    required this.isDark,
    required this.onSelected,
  });

  final List<String> teams;
  final String selectedTeam;
  final bool isDark;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 38,
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: teams.length,
      separatorBuilder: (_, _) => const SizedBox(width: 8),
      itemBuilder: (context, index) {
        final team = teams[index];
        final selected = team == selectedTeam;
        return ChoiceChip(
          label: Text(team),
          selected: selected,
          showCheckmark: false,
          onSelected: (_) => onSelected(team),
          labelStyle: TextStyle(
            color: selected
                ? Colors.white
                : isDark
                ? const Color(0xFFBCC5D2)
                : const Color(0xFF625E69),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
          backgroundColor: isDark ? const Color(0xFF141A23) : Colors.white,
          selectedColor: const Color(0xFFE10600),
          side: BorderSide(
            color: selected
                ? const Color(0xFFE10600)
                : isDark
                ? const Color(0xFF293341)
                : const Color(0xFFE6E2E9),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 7),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        );
      },
    ),
  );
}

class _ResultsHeader extends StatelessWidget {
  const _ResultsHeader({
    required this.count,
    required this.isDesktop,
    required this.muted,
  });

  final int count;
  final bool isDesktop;
  final Color muted;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Text(
        isDesktop ? 'DRIVER DATABASE' : '1998 DRIVER LINE-UP',
        style: TextStyle(
          color: muted,
          fontSize: 10,
          fontWeight: FontWeight.w800,
          letterSpacing: 1.2,
        ),
      ),
      const Spacer(),
      Text(
        '$count ${count == 1 ? 'DRIVER' : 'DRIVERS'}',
        style: TextStyle(
          color: muted,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.7,
        ),
      ),
    ],
  );
}

class _DriverListTile extends StatelessWidget {
  const _DriverListTile({
    required this.driver,
    required this.photoCatalog,
    required this.favorites,
    required this.isDark,
    required this.onTap,
    required this.onFavorite,
  });

  final Driver driver;
  final PhotoCatalog photoCatalog;
  final ValueNotifier<Set<String>> favorites;
  final bool isDark;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Set<String>>(
    valueListenable: favorites,
    builder: (context, saved, _) {
      final isSaved = saved.contains(driver.name);
      return Material(
        color: isDark ? const Color(0xFF141A23) : Colors.white,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 112),
            padding: const EdgeInsets.fromLTRB(13, 12, 9, 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: driver.color.withValues(alpha: 0.48)),
            ),
            child: Row(
              children: [
                Container(
                  width: 68,
                  height: 68,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: driver.color.withValues(alpha: 0.9),
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: driver.color.withValues(alpha: 0.17),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: _DriverPortrait(
                      title: driver.article,
                      photoCatalog: photoCatalog,
                      fallbackColor: driver.color,
                      fallbackIconSize: 26,
                    ),
                  ),
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          _NumberTag(
                            number: driver.number,
                            color: driver.color,
                          ),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              driver.moment,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: isDark
                                    ? const Color(0xFF95A2B3)
                                    : const Color(0xFF777481),
                                fontSize: 10,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        driver.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF191923),
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${driver.team}  ·  ${driver.country}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: isDark
                              ? const Color(0xFF9BA7B8)
                              : const Color(0xFF777481),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: driver.points > 0
                            ? const Color(0xFFFFB000)
                            : const Color(0xFF27303B),
                        borderRadius: BorderRadius.circular(9),
                      ),
                      child: Column(
                        children: [
                          Text(
                            '${driver.points}',
                            style: TextStyle(
                              color: driver.points > 0
                                  ? const Color(0xFF17120A)
                                  : Colors.white,
                              height: 1,
                              fontSize: 16,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'PTS',
                            style: TextStyle(
                              color: driver.points > 0
                                  ? const Color(0xFF4F3A00)
                                  : const Color(0xFFAAB4C2),
                              height: 1,
                              fontSize: 8,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: isSaved ? 'Remove saved driver' : 'Save driver',
                      visualDensity: VisualDensity.compact,
                      onPressed: onFavorite,
                      icon: Icon(
                        isSaved ? Icons.favorite : Icons.favorite_border,
                        color: isSaved
                            ? const Color(0xFFE10600)
                            : const Color(0xFF8592A4),
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

class _NumberTag extends StatelessWidget {
  const _NumberTag({required this.number, required this.color});

  final int number;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
    decoration: BoxDecoration(
      color: color.withValues(alpha: 0.16),
      borderRadius: BorderRadius.circular(5),
    ),
    child: Text(
      '#$number',
      style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.w800),
    ),
  );
}

class _DriverGridCard extends StatelessWidget {
  const _DriverGridCard({
    required this.driver,
    required this.photoCatalog,
    required this.favorites,
    required this.isDark,
    required this.onTap,
    required this.onFavorite,
  });

  final Driver driver;
  final PhotoCatalog photoCatalog;
  final ValueNotifier<Set<String>> favorites;
  final bool isDark;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<Set<String>>(
    valueListenable: favorites,
    builder: (context, saved, _) {
      final isSaved = saved.contains(driver.name);
      return Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        color: isDark ? const Color(0xFF141A23) : Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: isDark ? const Color(0xFF29313D) : const Color(0xFFE8E5EC),
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _DriverPortrait(
                      title: driver.article,
                      photoCatalog: photoCatalog,
                      fallbackColor: driver.color,
                    ),
                    Positioned(
                      left: 12,
                      top: 12,
                      child: _NumberTag(
                        number: driver.number,
                        color: driver.color,
                      ),
                    ),
                    Positioned(
                      right: 12,
                      top: 12,
                      child: Material(
                        color: (isDark ? const Color(0xFF11161E) : Colors.white)
                            .withValues(alpha: 0.94),
                        shape: const CircleBorder(),
                        child: IconButton(
                          tooltip: isSaved
                              ? 'Remove saved driver'
                              : 'Save driver',
                          visualDensity: VisualDensity.compact,
                          onPressed: onFavorite,
                          icon: Icon(
                            isSaved ? Icons.favorite : Icons.favorite_border,
                            color: isSaved
                                ? const Color(0xFFE10600)
                                : isDark
                                ? const Color(0xFFB7C0CD)
                                : const Color(0xFF797583),
                            size: 20,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 12,
                      bottom: 12,
                      child: _TeamPill(team: driver.team, color: driver.color),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 13, 14, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      driver.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: isDark ? Colors.white : const Color(0xFF201E27),
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            driver.moment,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: isDark
                                  ? const Color(0xFF9BA7B8)
                                  : const Color(0xFF777481),
                              fontSize: 11,
                            ),
                          ),
                        ),
                        Icon(
                          Icons.emoji_events_rounded,
                          color: isDark
                              ? const Color(0xFFFFB000)
                              : const Color(0xFFE69A2D),
                          size: 15,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${driver.points} pts',
                          style: TextStyle(
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF3A3641),
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _TeamPill extends StatelessWidget {
  const _TeamPill({required this.team, required this.color});

  final String team;
  final Color color;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: Colors.white.withValues(alpha: 0.94),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color.withValues(alpha: 0.3)),
    ),
    child: Text(
      team.toUpperCase(),
      style: TextStyle(
        color: color,
        fontSize: 9,
        fontWeight: FontWeight.w900,
        letterSpacing: 0.6,
      ),
    ),
  );
}

class _PhotoImage extends StatelessWidget {
  const _PhotoImage({
    required this.title,
    required this.photoCatalog,
    required this.fallbackColor,
    this.index = 0,
    this.showArchiveLabel = false,
    this.fallbackIconSize = 48,
  });

  final String title;
  final PhotoCatalog photoCatalog;
  final Color fallbackColor;
  final int index;
  final bool showArchiveLabel;
  final double fallbackIconSize;

  @override
  Widget build(BuildContext context) => FutureBuilder<List<RacingPhoto>>(
    future: photoCatalog.photosFor(title),
    builder: (context, snapshot) {
      final photos = snapshot.data;
      if (photos != null && index < photos.length) {
        final photo = photos[index];
        return Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              photo.image.toString(),
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => _PhotoFallback(
                color: fallbackColor,
                iconSize: fallbackIconSize,
                message: 'Photo unavailable',
              ),
            ),
            if (showArchiveLabel)
              Positioned(
                left: 12,
                bottom: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE10600),
                    borderRadius: BorderRadius.circular(5),
                  ),
                  child: const Text(
                    '1998 RACE ARCHIVE',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.8,
                    ),
                  ),
                ),
              ),
          ],
        );
      }
      if (snapshot.hasError) {
        return _PhotoFallback(
          color: fallbackColor,
          iconSize: fallbackIconSize,
          message: 'Archive unavailable',
        );
      }
      final isLoading = snapshot.connectionState != ConnectionState.done;
      return _PhotoFallback(
        color: fallbackColor,
        iconSize: fallbackIconSize,
        loading: isLoading,
        message: isLoading ? 'Searching 1998 archive' : 'No 1998 photo found',
      );
    },
  );
}

class _DriverPortrait extends StatelessWidget {
  const _DriverPortrait({
    required this.title,
    required this.photoCatalog,
    required this.fallbackColor,
    this.showLabel = false,
    this.fallbackIconSize = 48,
  });

  final String title;
  final PhotoCatalog photoCatalog;
  final Color fallbackColor;
  final bool showLabel;
  final double fallbackIconSize;

  @override
  Widget build(BuildContext context) => FutureBuilder<Uri?>(
    future: photoCatalog.portraitFor(title),
    builder: (context, snapshot) {
      final portrait = snapshot.data;
      if (portrait == null) {
        return _PhotoFallback(
          color: fallbackColor,
          iconSize: fallbackIconSize,
          loading: snapshot.connectionState != ConnectionState.done,
          message: snapshot.hasError
              ? 'Portrait unavailable'
              : snapshot.connectionState == ConnectionState.done
              ? 'Portrait unavailable'
              : 'Loading portrait',
        );
      }

      return Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            portrait.toString(),
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _PhotoFallback(
              color: fallbackColor,
              iconSize: fallbackIconSize,
              message: 'Portrait unavailable',
            ),
          ),
          if (showLabel)
            Positioned(
              left: 12,
              bottom: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE10600),
                  borderRadius: BorderRadius.circular(5),
                ),
                child: const Text(
                  'LATEST AVAILABLE PORTRAIT',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
            ),
        ],
      );
    },
  );
}

class _PhotoFallback extends StatelessWidget {
  const _PhotoFallback({
    required this.color,
    required this.iconSize,
    required this.message,
    this.loading = false,
  });

  final Color color;
  final double iconSize;
  final String message;
  final bool loading;

  @override
  Widget build(BuildContext context) => Container(
    color: color.withValues(alpha: 0.12),
    alignment: Alignment.center,
    child: LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxHeight < 80;
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              loading ? Icons.hourglass_top_rounded : Icons.photo_outlined,
              color: color.withValues(alpha: 0.9),
              size: compact ? 24 : iconSize,
            ),
            if (!compact) ...[
              const SizedBox(height: 5),
              Text(
                message,
                style: TextStyle(
                  color: color,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        );
      },
    ),
  );
}

class DriverDetailsPage extends StatefulWidget {
  const DriverDetailsPage({
    required this.driver,
    required this.photoCatalog,
    required this.favorites,
    required this.darkMode,
    super.key,
  });

  final Driver driver;
  final PhotoCatalog photoCatalog;
  final ValueNotifier<Set<String>> favorites;
  final ValueNotifier<bool?> darkMode;

  @override
  State<DriverDetailsPage> createState() => _DriverDetailsPageState();
}

class _DriverDetailsPageState extends State<DriverDetailsPage> {
  void _toggleFavorite() {
    final updated = {...widget.favorites.value};
    if (!updated.add(widget.driver.name)) updated.remove(widget.driver.name);
    widget.favorites.value = updated;
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool?>(
    valueListenable: widget.darkMode,
    builder: (context, themeMode, _) => LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 1100;
        final isDark = themeMode ?? !isDesktop;
        final background = isDark
            ? const Color(0xFF080B10)
            : const Color(0xFFF5F4F6);
        final foreground = isDark ? Colors.white : const Color(0xFF191923);
        final muted = isDark
            ? const Color(0xFF9BA7B8)
            : const Color(0xFF777481);

        return Theme(
          data: _themeFor(isDark),
          child: Scaffold(
            backgroundColor: background,
            body: SafeArea(
              child: Column(
                children: [
                  _DetailTopBar(
                    isDesktop: isDesktop,
                    isDark: isDark,
                    foreground: foreground,
                    driverName: widget.driver.name,
                    favorites: widget.favorites,
                    onFavorite: _toggleFavorite,
                    onThemeToggle: () => widget.darkMode.value = !isDark,
                  ),
                  Expanded(
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1380),
                        child: SingleChildScrollView(
                          padding: EdgeInsets.all(isDesktop ? 32 : 16),
                          child: isDesktop
                              ? _DesktopDetails(
                                  driver: widget.driver,
                                  photoCatalog: widget.photoCatalog,
                                  foreground: foreground,
                                  muted: muted,
                                )
                              : _MobileDetails(
                                  driver: widget.driver,
                                  photoCatalog: widget.photoCatalog,
                                  foreground: foreground,
                                  muted: muted,
                                ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ),
  );
}

class _DetailTopBar extends StatelessWidget {
  const _DetailTopBar({
    required this.isDesktop,
    required this.isDark,
    required this.foreground,
    required this.driverName,
    required this.favorites,
    required this.onFavorite,
    required this.onThemeToggle,
  });

  final bool isDesktop;
  final bool isDark;
  final Color foreground;
  final String driverName;
  final ValueNotifier<Set<String>> favorites;
  final VoidCallback onFavorite;
  final VoidCallback onThemeToggle;

  @override
  Widget build(BuildContext context) => Container(
    height: 62,
    padding: EdgeInsets.symmetric(horizontal: isDesktop ? 28 : 14),
    decoration: BoxDecoration(
      color: isDark ? const Color(0xFF11161E) : Colors.white,
      border: Border(
        bottom: BorderSide(
          color: isDark ? const Color(0xFF29313D) : const Color(0xFFE9E6EC),
        ),
      ),
    ),
    child: Row(
      children: [
        IconButton(
          tooltip: 'Back to drivers',
          onPressed: () => Navigator.of(context).maybePop(),
          icon: Icon(Icons.arrow_back_rounded, color: foreground, size: 21),
        ),
        const SizedBox(width: 4),
        Text(
          'DRIVER PROFILE',
          style: TextStyle(
            color: foreground,
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
          ),
        ),
        const Spacer(),
        ValueListenableBuilder<Set<String>>(
          valueListenable: favorites,
          builder: (context, saved, _) {
            final isSaved = saved.contains(driverName);
            return IconButton(
              tooltip: isSaved ? 'Remove saved driver' : 'Save driver',
              onPressed: onFavorite,
              icon: Icon(
                isSaved ? Icons.favorite : Icons.favorite_border,
                color: const Color(0xFFE10600),
              ),
            );
          },
        ),
        IconButton(
          tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
          onPressed: onThemeToggle,
          icon: Icon(
            isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            color: foreground,
          ),
        ),
      ],
    ),
  );
}

class _DesktopDetails extends StatelessWidget {
  const _DesktopDetails({
    required this.driver,
    required this.photoCatalog,
    required this.foreground,
    required this.muted,
  });

  final Driver driver;
  final PhotoCatalog photoCatalog;
  final Color foreground;
  final Color muted;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 5,
            child: AspectRatio(
              aspectRatio: 0.94,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: _DriverPortrait(
                  title: driver.article,
                  photoCatalog: photoCatalog,
                  fallbackColor: driver.color,
                  showLabel: true,
                  fallbackIconSize: 88,
                ),
              ),
            ),
          ),
          const SizedBox(width: 30),
          Expanded(
            flex: 6,
            child: _DriverInformation(
              driver: driver,
              foreground: foreground,
              muted: muted,
            ),
          ),
        ],
      ),
      const SizedBox(height: 28),
      _Gallery(
        driver: driver,
        photoCatalog: photoCatalog,
        foreground: foreground,
        muted: muted,
      ),
    ],
  );
}

class _MobileDetails extends StatelessWidget {
  const _MobileDetails({
    required this.driver,
    required this.photoCatalog,
    required this.foreground,
    required this.muted,
  });

  final Driver driver;
  final PhotoCatalog photoCatalog;
  final Color foreground;
  final Color muted;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: AspectRatio(
          aspectRatio: 0.92,
          child: _DriverPortrait(
            title: driver.article,
            photoCatalog: photoCatalog,
            fallbackColor: driver.color,
            showLabel: true,
            fallbackIconSize: 68,
          ),
        ),
      ),
      const SizedBox(height: 22),
      _DriverInformation(driver: driver, foreground: foreground, muted: muted),
      const SizedBox(height: 26),
      _Gallery(
        driver: driver,
        photoCatalog: photoCatalog,
        foreground: foreground,
        muted: muted,
      ),
    ],
  );
}

class _DriverInformation extends StatelessWidget {
  const _DriverInformation({
    required this.driver,
    required this.foreground,
    required this.muted,
  });

  final Driver driver;
  final Color foreground;
  final Color muted;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          _TeamPill(team: driver.team, color: driver.color),
          const SizedBox(width: 9),
          Text(
            'CAR #${driver.number}',
            style: TextStyle(
              color: muted,
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),
      Text(
        driver.name,
        style: TextStyle(
          color: foreground,
          fontSize: 32,
          height: 1.08,
          fontWeight: FontWeight.w900,
          letterSpacing: -0.7,
        ),
      ),
      const SizedBox(height: 8),
      Text(
        '${driver.country}  ·  ${driver.car}',
        style: TextStyle(color: muted, fontSize: 13),
      ),
      const SizedBox(height: 20),
      Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
        decoration: BoxDecoration(
          color: driver.color.withValues(alpha: 0.1),
          border: Border.all(color: driver.color.withValues(alpha: 0.35)),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Text(
          driver.moment,
          style: TextStyle(
            color: driver.color,
            fontWeight: FontWeight.w800,
            fontSize: 14,
          ),
        ),
      ),
      const SizedBox(height: 22),
      Text(
        'ABOUT',
        style: TextStyle(
          color: muted,
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.4,
        ),
      ),
      const SizedBox(height: 9),
      Text(
        driver.bio,
        style: TextStyle(color: foreground, fontSize: 14, height: 1.65),
      ),
      const SizedBox(height: 23),
      Text(
        '1998 SEASON',
        style: TextStyle(
          color: muted,
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.4,
        ),
      ),
      const SizedBox(height: 11),
      Row(
        children: [
          _StatTile(label: 'POINTS', value: '${driver.points}', muted: muted),
          const SizedBox(width: 9),
          _StatTile(label: 'WINS', value: '${driver.wins}', muted: muted),
          const SizedBox(width: 9),
          _StatTile(label: 'PODIUMS', value: '${driver.podiums}', muted: muted),
          const SizedBox(width: 9),
          _StatTile(label: 'POLES', value: '${driver.poles}', muted: muted),
        ],
      ),
    ],
  );
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.label,
    required this.value,
    required this.muted,
  });

  final String label;
  final String value;
  final Color muted;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 13),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.light
            ? Colors.white
            : const Color(0xFF151B26),
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.light
              ? const Color(0xFFE8E5EC)
              : const Color(0xFF293341),
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFFE10600),
              fontSize: 21,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: muted,
              fontSize: 8,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.7,
            ),
          ),
        ],
      ),
    ),
  );
}

class _Gallery extends StatelessWidget {
  const _Gallery({
    required this.driver,
    required this.photoCatalog,
    required this.foreground,
    required this.muted,
  });

  final Driver driver;
  final PhotoCatalog photoCatalog;
  final Color foreground;
  final Color muted;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Text(
            'IN THE 1998 PADDOCK',
            style: TextStyle(
              color: foreground,
              fontSize: 12,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
            ),
          ),
          const Spacer(),
          Text(
            'PHOTOS',
            style: TextStyle(
              color: muted,
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          Expanded(
            child: _GalleryPhoto(
              title: driver.article,
              photoCatalog: photoCatalog,
              color: driver.color,
              caption: 'RACE WEEKEND · ${driver.name.toUpperCase()}',
              index: 1,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _GalleryPhoto(
              title: driver.car,
              photoCatalog: photoCatalog,
              color: driver.color,
              caption: '${driver.car.toUpperCase()} · 1998',
            ),
          ),
        ],
      ),
    ],
  );
}

class _GalleryPhoto extends StatelessWidget {
  const _GalleryPhoto({
    required this.title,
    required this.photoCatalog,
    required this.color,
    required this.caption,
    this.index = 0,
  });

  final String title;
  final PhotoCatalog photoCatalog;
  final Color color;
  final String caption;
  final int index;

  @override
  Widget build(BuildContext context) => FutureBuilder<List<RacingPhoto>>(
    future: photoCatalog.photosFor(title),
    builder: (context, snapshot) {
      final photos = snapshot.data;
      final photo = photos != null && index < photos.length
          ? photos[index]
          : null;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(13),
            child: AspectRatio(
              aspectRatio: 1.65,
              child: _PhotoImage(
                title: title,
                photoCatalog: photoCatalog,
                fallbackColor: color,
                index: index,
                showArchiveLabel: true,
                fallbackIconSize: 32,
              ),
            ),
          ),
          const SizedBox(height: 7),
          Text(
            caption,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Theme.of(context).brightness == Brightness.light
                  ? const Color(0xFF777481)
                  : const Color(0xFF9BA7B8),
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
            ),
          ),
          if (photo != null)
            Tooltip(
              message: 'Source: ${photo.source}\nLicense: ${photo.license}',
              child: Text(
                '${photo.credit} · ${photo.license}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: Theme.of(context).brightness == Brightness.light
                      ? const Color(0xFF96919D)
                      : const Color(0xFF788596),
                  fontSize: 8,
                ),
              ),
            ),
        ],
      );
    },
  );
}

class EmptyPhotoCatalog implements PhotoCatalog {
  const EmptyPhotoCatalog();

  @override
  Future<Uri?> portraitFor(String title) async => null;

  @override
  Future<List<RacingPhoto>> photosFor(String title) async => [];
}
