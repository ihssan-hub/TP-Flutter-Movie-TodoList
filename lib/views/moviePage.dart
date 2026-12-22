import 'package:flutter/material.dart';
import '../models/movies.dart';
import '../routage/appRoute.dart';

class MoviesPage extends StatefulWidget {
  const MoviesPage({super.key});

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {
  final List<Map<String, String>> _movieData = [
    {
      'id': '1',
      'title': 'Le Roi Lion',
      'year': '1994',
      'rating': '8.5',
      'local': 'assets/images/movie1.jpeg',
      'tmdb': 'https://image.tmdb.org/t/p/w500/sKCr78MXSLixwmZ8DyJLrpMsdY5.jpg',
      'desc': 'Le jeune lion Simba doit surmonter la tragédie pour revendiquer sa place légitime de roi de la savane.',
      'cat': 'Disney Classique',
    },
    {
      'id': '2',
      'title': 'La Reine des Neiges',
      'year': '2013',
      'rating': '7.3',
      'local': 'assets/images/movie2.jpeg',
      'tmdb': 'https://image.tmdb.org/t/p/w500/kgwjIb2wWv7KyPh35gHJ6v1hN2z.jpg',
      'desc': 'Anna se lance dans un voyage épique avec un montagnard pour retrouver sa sœur Elsa dont les pouvoirs ont plongé le royaume dans un hiver éternel.',
      'cat': 'Disney Animation',
    },
    {
      'id': '3',
      'title': 'Encanto, la fantastique famille Madrigal',
      'year': '2021',
      'rating': '7.6',
      'local': 'assets/images/movie3.jpeg',
      'tmdb': 'https://image.tmdb.org/t/p/w500/4j0PFiWKL2nhUdEGBjCwBDQdYJX.jpg',
      'desc': 'Une jeune Colombienne doit faire face au fait d\'être la seule membre de sa famille à ne pas posséder de pouvoirs magiques.',
      'cat': 'Disney Animation',
    },
    {
      'id': '4',
      'title': 'Vaiana, la légende du bout du monde',
      'year': '2016',
      'rating': '7.6',
      'local': 'assets/images/movie3.jpeg',
      'tmdb': 'https://image.tmdb.org/t/p/w500/vZ2fR6Cdrj1bW9L6Yw1B9G8z6b.jpg',
      'desc': 'Une jeune fille téméraire s\'embarque dans une mission audacieuse pour sauver son peuple avec l\'aide du demi-dieu Maui.',
      'cat': 'Disney Animation',
    },
    {
      'id': '5',
      'title': 'Aladdin',
      'year': '1992',
      'rating': '8.0',
      'local': 'assets/images/movie5.jpeg',
      'tmdb': 'https://image.tmdb.org/t/p/w500/eSY24VAMFiwN3292ToCrTOpIWyL.jpg',
      'desc': 'Un gamin des rues trouve une lampe magique contenant un Génie qui peut exaucer trois vœux.',
      'cat': 'Disney Classique',
    },
    {
      'id': '6',
      'title': 'Zootopie',
      'year': '2016',
      'rating': '8.0',
      'local': 'assets/images/movie6.jpeg',
      'tmdb': 'https://image.tmdb.org/t/p/w500/hlK0e0wAQ3VLuJcsfIYPjE2wTio.jpg',
      'desc': 'Dans une ville peuplée d\'animaux, un lapin policier et un renard escroc doivent résoudre une conspiration.',
      'cat': 'Disney Animation',
    },
    {
      'id': '7',
      'title': 'Coco',
      'year': '2017',
      'rating': '8.4',
      'local': 'assets/images/movie7.jpeg',
      'tmdb': 'https://image.tmdb.org/t/p/w500/gGEsB9gK32D2yT6n8OtGl22iY2.jpg',
      'desc': 'Le jeune Miguel entre dans le Pays des Morts pour découvrir l\'histoire secrète de sa famille.',
      'cat': 'Disney Pixar',
    },
    {
      'id': '8',
      'title': 'Raiponce',
      'year': '2010',
      'rating': '7.7',
      'local': 'assets/images/movie8.jpeg',
      'tmdb': 'https://image.tmdb.org/t/p/w500/n3F4m45M8oJ9F45N62u8Q9kY7x.jpg',
      'desc': 'La princesse Raiponce aux cheveux magiques s\'échappe de sa tour avec un bandit recherché.',
      'cat': 'Disney Animation',
    },
  ];

  late final List<Movie> _movies = _movieData.map((d) {
    return Movie(
      id: d['id']!,
      title: d['title']!,
      year: int.parse(d['year']!),
      rating: double.parse(d['rating']!),
      imageUrl: d['local']!,
      description: d['desc']!,
      category: d['cat']!,
    );
  }).toList();

  int _selectedFilterIndex = 0; // 0: Tous, 1: À voir, 2: Vu

  void _toggleWatched(Movie movie) {
    setState(() {
      movie.isWatched = !movie.isWatched;
    });
  }

  void _showAddMovieDialog() {
    final titleController = TextEditingController();
    final yearController = TextEditingController();
    final descController = TextEditingController();

    showDialog<Movie>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E2638),
          title: const Text('Ajouter un film Disney', style: TextStyle(color: Colors.white)),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Titre du film *',
                    labelStyle: TextStyle(color: Colors.grey),
                  ),
                ),
                TextField(
                  controller: yearController,
                  keyboardType: TextInputType.number,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Année de sortie',
                    labelStyle: TextStyle(color: Colors.grey),
                  ),
                ),
                TextField(
                  controller: descController,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Description',
                    labelStyle: TextStyle(color: Colors.grey),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Annuler', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0063E5)),
              onPressed: () {
                final titleText = titleController.text.trim();
                if (titleText.isNotEmpty) {
                  final newMovie = Movie(
                    id: DateTime.now().millisecondsSinceEpoch.toString(),
                    title: titleText,
                    year: int.tryParse(yearController.text.trim()) ?? 2024,
                    rating: 8.0,
                    imageUrl: 'assets/images/movie1.jpeg',
                    description: descController.text.trim().isEmpty
                        ? 'Film Disney ajouté à la watchlist.'
                        : descController.text.trim(),
                    category: 'Disney',
                  );
                  Navigator.pop(context, newMovie);
                }
              },
              child: const Text('Ajouter', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    ).then((newMovie) {
      if (newMovie != null && mounted) {
        setState(() {
          _movies.add(newMovie);
        });
      }
      titleController.dispose();
      yearController.dispose();
      descController.dispose();
    });
  }

  Widget _buildMovieImage(String imageUrl, {double width = 70, double height = 100, required String title, String tmdbUrl = ''}) {
    Widget buildNetwork(String url) {
      return Image.network(
        url,
        width: width,
        height: height,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return Container(
            width: width,
            height: height,
            color: const Color(0xFF1E2638),
            child: const Center(
              child: SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: Color(0xFF0063E5),
                ),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) => _buildFallbackPoster(title, width: width, height: height),
      );
    }

    if (imageUrl.startsWith('assets/') || imageUrl.startsWith('lib/assets/')) {
      return Image.asset(
        imageUrl,
        width: width,
        height: height,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          final altPath = imageUrl.startsWith('assets/')
              ? 'lib/' + imageUrl
              : imageUrl.replaceFirst('lib/', '');
          return Image.asset(
            altPath,
            width: width,
            height: height,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) {
              if (tmdbUrl.isNotEmpty) {
                return buildNetwork(tmdbUrl);
              }
              return _buildFallbackPoster(title, width: width, height: height);
            },
          );
        },
      );
    } else if (imageUrl.startsWith('http')) {
      return buildNetwork(imageUrl);
    }

    if (tmdbUrl.isNotEmpty) {
      return buildNetwork(tmdbUrl);
    }

    return _buildFallbackPoster(title, width: width, height: height);
  }

  Widget _buildFallbackPoster(String title, {double width = 70, double height = 100}) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(4),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF0063E5), Color(0xFF040714)],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.movie_creation, color: Colors.white, size: 24),
          const SizedBox(height: 2),
          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 9,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Movie> filteredMovies = _movies;
    if (_selectedFilterIndex == 1) {
      filteredMovies = _movies.where((m) => !m.isWatched).toList();
    } else if (_selectedFilterIndex == 2) {
      filteredMovies = _movies.where((m) => m.isWatched).toList();
    }

    final watchedCount = _movies.where((m) => m.isWatched).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('TMDB Disney Watchlist'),
        backgroundColor: const Color(0xFF040714),
        foregroundColor: Colors.white,
      ),
      backgroundColor: const Color(0xFF141923),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF0063E5),
        foregroundColor: Colors.white,
        onPressed: _showAddMovieDialog,
        icon: const Icon(Icons.add),
        label: const Text('Ajouter un film'),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: const Color(0xFF1E2638),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.movie, color: Colors.amber, size: 28),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Disney Movies TMDB',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          '$watchedCount / ${_movies.length} films vus',
                          style: const TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                  ],
                ),
                CircularProgressIndicator(
                  value: _movies.isEmpty ? 0 : watchedCount / _movies.length,
                  backgroundColor: Colors.white12,
                  color: Colors.amber,
                ),
              ],
            ),
          ),
          // Filter Tabs
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            color: const Color(0xFF141923),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildFilterChip(0, 'Tous (${_movies.length})'),
                _buildFilterChip(1, '👀 À voir (${_movies.length - watchedCount})'),
                _buildFilterChip(2, '✅ Vu ($watchedCount)'),
              ],
            ),
          ),
          const Divider(height: 1, color: Colors.white10),
          Expanded(
            child: filteredMovies.isEmpty
                ? const Center(
              child: Text(
                'Aucun film dans cette liste !',
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredMovies.length,
              itemBuilder: (context, index) {
                final movie = filteredMovies[index];
                final originalIndex = _movies.indexOf(movie);
                final tmdbUrl = originalIndex >= 0 && originalIndex < _movieData.length
                    ? _movieData[originalIndex]['tmdb']!
                    : '';

                return Card(
                  color: const Color(0xFF1E2638),
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(
                      color: movie.isWatched ? Colors.green : Colors.transparent,
                      width: 1.5,
                    ),
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes.movieDetail,
                        arguments: movie,
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Movie Poster / Icon
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Container(
                              width: 70,
                              height: 100,
                              color: const Color(0xFF040714),
                              child: _buildMovieImage(
                                movie.imageUrl,
                                width: 70,
                                height: 100,
                                title: movie.title,
                                tmdbUrl: tmdbUrl,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          // Movie Info
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        movie.title,
                                        style: TextStyle(
                                          color: movie.isWatched ? Colors.grey : Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          decoration: movie.isWatched
                                              ? TextDecoration.lineThrough
                                              : null,
                                        ),
                                      ),
                                    ),
                                    Checkbox(
                                      value: movie.isWatched,
                                      activeColor: Colors.green,
                                      onChanged: (val) => _toggleWatched(movie),
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    const Icon(Icons.star, color: Colors.amber, size: 16),
                                    const SizedBox(width: 4),
                                    Text(
                                      '${movie.rating} / 10',
                                      style: const TextStyle(
                                        color: Colors.amber,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      '${movie.year}',
                                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  movie.description,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(color: Colors.white70, fontSize: 12),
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
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(int index, String label) {
    final isSelected = _selectedFilterIndex == index;
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedColor: const Color(0xFF0063E5),
      backgroundColor: const Color(0xFF1E2638),
      onSelected: (bool selected) {
        if (selected) {
          setState(() {
            _selectedFilterIndex = index;
          });
        }
      },
    );
  }
}
