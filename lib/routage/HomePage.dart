import 'package:flutter/material.dart';
import '../models/movies.dart';
import '../models/user.dart';
import 'login.dart';
import 'movieDetailPage.dart';
import 'profilePage.dart';
import 'todoPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isAuthenticated = false;
  User? _currentUser;
  String _searchQuery = '';

  // Disney Movies Catalogue with Posters
  final List<Movie> _movies = [
    Movie(
      id: '1',
      title: 'Le Roi Lion',
      year: 1994,
      imageUrl: 'https://image.tmdb.org/t/p/w500/sKCr78MXSLixwmZ8DyJLrpMsdY5.jpg',
      description: 'Le jeune lion Simba doit surmonter la tragédie pour revendiquer sa place légitime de roi de la savane.',
      category: 'Classique',
    ),
    Movie(
      id: '2',
      title: 'La Reine des Neiges',
      year: 2013,
      imageUrl: 'https://image.tmdb.org/t/p/w500/kgwjIb2wWv7KyPh35gHJ6v1hN2z.jpg',
      description: 'Anna se lance dans un voyage épique pour retrouver sa sœur Elsa dont les pouvoirs ont plongé le royaume dans un hiver éternel.',
      category: 'Animation',
    ),
    Movie(
      id: '3',
      title: 'Encanto',
      year: 2021,
      imageUrl: 'https://image.tmdb.org/t/p/w500/4j0PFiWKLVisual1.jpg',
      description: 'Une jeune Colombienne doit faire face au fait d\'être la seule membre de sa famille sans pouvoirs magiques.',
      category: 'Animation',
    ),
    Movie(
      id: '4',
      title: 'Vaiana',
      year: 2016,
      imageUrl: 'https://image.tmdb.org/t/p/w500/v9Q6S3B1a65xL8F83wZz8E1e.jpg',
      description: 'Une jeune fille téméraire s\'embarque dans une mission audacieuse pour sauver son peuple avec l\'aide du demi-dieu Maui.',
      category: 'Aventure',
    ),
    Movie(
      id: '5',
      title: 'Aladdin',
      year: 1992,
      imageUrl: 'https://image.tmdb.org/t/p/w500/eHoY98b1c1e13.jpg',
      description: 'Un gamin des rues trouve une lampe magique contenant un Génie qui peut exaucer trois vœux.',
      category: 'Classique',
    ),
    Movie(
      id: '6',
      title: 'Zootopie',
      year: 2016,
      imageUrl: 'https://image.tmdb.org/t/p/w500/s2bT29wK9.jpg',
      description: 'Dans une ville peuplée d\'animaux, un lapin policier et un renard escroc doivent résoudre une conspiration.',
      category: 'Animation',
    ),
    Movie(
      id: '7',
      title: 'Coco',
      year: 2017,
      imageUrl: 'https://image.tmdb.org/t/p/w500/gGEsB9gK3.jpg',
      description: 'Le jeune Miguel entre dans le Pays des Morts pour découvrir l\'histoire secrète de sa famille.',
      category: 'Pixar',
    ),
    Movie(
      id: '8',
      title: 'Raiponce',
      year: 2010,
      imageUrl: 'https://image.tmdb.org/t/p/w500/m2202.jpg',
      description: 'La princesse Raiponce aux cheveux magiques s\'échappe de sa tour avec un bandit recherché.',
      category: 'Animation',
    ),
  ];

  Future<void> _goToLogin() async {
    final result = await Navigator.push<User>(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );

    if (result != null) {
      setState(() {
        _currentUser = result;
        _isAuthenticated = true;
      });
    }
  }

  void _logout() {
    setState(() {
      _currentUser = null;
      _isAuthenticated = false;
    });
  }

  void _openMovieDetail(Movie movie) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => MovieDetailPage(movie: movie)),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Movie> filtered = _movies.where((m) {
      return m.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          m.description.toLowerCase().contains(_searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF0063E5),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'TMDB',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
              ),
            ),
            const SizedBox(width: 8),
            const Text('Disney Movies', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          ],
        ),
        backgroundColor: const Color(0xFF040714),
        foregroundColor: Colors.white,
        actions: [
          if (!_isAuthenticated)
            IconButton(
              icon: const Icon(Icons.login, color: Color(0xFF0063E5)),
              onPressed: _goToLogin,
              tooltip: 'Se connecter',
            )
          else
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ProfilePage(user: _currentUser!)),
                );
              },
              child: Padding(
                padding: const EdgeInsets.only(right: 16.0),
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: const Color(0xFF0063E5),
                  child: Text(
                    _currentUser!.getInitials(),
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
            ),
        ],
      ),
      backgroundColor: const Color(0xFF141923),
      drawer: Drawer(
        backgroundColor: const Color(0xFF141923),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            if (!_isAuthenticated) ...[
              const DrawerHeader(
                decoration: BoxDecoration(color: Color(0xFF040714)),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.movie_filter, size: 50, color: Color(0xFF0063E5)),
                    SizedBox(height: 8),
                    Text(
                      'TMDB Disney App',
                      style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              ListTile(
                leading: const Icon(Icons.movie, color: Color(0xFF0063E5)),
                title: const Text('Catalogue Films', style: TextStyle(color: Colors.white)),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.check_circle_outline, color: Colors.amber),
                title: const Text('To-Do List (Tâches)', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TodoPage()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.login, color: Color(0xFF0063E5)),
                title: const Text('Se connecter', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _goToLogin();
                },
              ),
            ] else ...[
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(color: Color(0xFF040714)),
                accountName: Text(
                  _currentUser!.fullName,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                accountEmail: Text(_currentUser!.email),
                currentAccountPicture: CircleAvatar(
                  backgroundColor: const Color(0xFF0063E5),
                  child: Text(
                    _currentUser!.getInitials(),
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.movie, color: Color(0xFF0063E5)),
                title: const Text('Catalogue Films', style: TextStyle(color: Colors.white)),
                onTap: () => Navigator.pop(context),
              ),
              ListTile(
                leading: const Icon(Icons.check_circle_outline, color: Colors.amber),
                title: const Text('To-Do List (Tâches)', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const TodoPage()),
                  );
                },
              ),
              ListTile(
                leading: const Icon(Icons.person, color: Colors.amber),
                title: const Text('Mon Profil', style: TextStyle(color: Colors.white)),
                subtitle: Text('Inscrit le ${_currentUser!.formattedCreatedAt}', style: const TextStyle(color: Colors.grey, fontSize: 11)),
                onTap: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ProfilePage(user: _currentUser!)),
                  );
                },
              ),
              const Divider(color: Colors.white12),
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.redAccent),
                title: const Text('Déconnexion', style: TextStyle(color: Colors.redAccent)),
                onTap: () {
                  Navigator.pop(context);
                  _logout();
                },
              ),
            ],
          ],
        ),
      ),
      body: CustomScrollView(
        slivers: [
          // 1. Search Bar Header
          SliverToBoxAdapter(
            child: Container(
              color: const Color(0xFF040714),
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                onChanged: (val) {
                  setState(() {
                    _searchQuery = val;
                  });
                },
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Rechercher un film Disney...',
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Color(0xFF0063E5)),
                  filled: true,
                  fillColor: const Color(0xFF1E2638),
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
          ),
          // 2. Featured Movie Poster Banner (Clickable)
          if (_movies.isNotEmpty && _searchQuery.isEmpty)
            SliverToBoxAdapter(
              child: GestureDetector(
                onTap: () => _openMovieDetail(_movies[0]),
                child: Container(
                  margin: const EdgeInsets.all(16),
                  height: 190,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: const DecorationImage(
                      image: NetworkImage('https://image.tmdb.org/t/p/w500/sKCr78MXSLixwmZ8DyJLrpMsdY5.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.9),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.amber,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                '⭐ 8.5 TMDB',
                                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'À L\'AFFICHE - CLIQUER POUR VOIR',
                              style: TextStyle(color: Colors.amberAccent, fontWeight: FontWeight.bold, fontSize: 11),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Le Roi Lion (1994)',
                          style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          // 3. Movies List Section Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Films Disney Populaires',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '${filtered.length} films',
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
          // 4. TMDB Movies List with Posters
          filtered.isEmpty
              ? SliverFillRemaining(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.movie_filter_outlined, size: 60, color: Colors.grey),
                  const SizedBox(height: 12),
                  const Text(
                    'Aucun film trouvé',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Essayez une autre recherche.',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            ),
          )
              : SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  final movie = filtered[index];
                  return Card(
                    color: const Color(0xFF1E2638),
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => _openMovieDetail(movie),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Movie Poster Image
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                width: 80,
                                height: 115,
                                color: const Color(0xFF040714),
                                child: movie.imageUrl.isNotEmpty
                                    ? Image.network(
                                  movie.imageUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.movie_creation,
                                      color: Colors.white30,
                                      size: 40,
                                    );
                                  },
                                )
                                    : const Icon(
                                  Icons.movie_creation,
                                  color: Colors.white30,
                                  size: 40,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          movie.title,
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                      const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.star, color: Colors.amber, size: 16),
                                      const SizedBox(width: 4),
                                      Text(
                                        '${movie.rating} / 10',
                                        style: const TextStyle(
                                          color: Colors.amber,
                                          fontSize: 13,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Text(
                                        '${movie.year}',
                                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                                      ),
                                      const SizedBox(width: 12),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF0063E5).withOpacity(0.3),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          movie.category,
                                          style: const TextStyle(
                                            color: Color(0xFF0063E5),
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    movie.description,
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(color: Colors.white70, fontSize: 12, height: 1.3),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
                childCount: filtered.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
