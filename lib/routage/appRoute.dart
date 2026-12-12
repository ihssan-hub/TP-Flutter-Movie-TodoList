import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/movies.dart';
import '../views/login.dart';
import '../views/moviePage.dart';
import '../views/MovieDetailPage.dart';
import '../views/todoPage.dart';
import '../views/profilePage.dart';
import 'HomePage.dart';

class AppRoutes {
  // Noms des routes (constantes)
  static const String login = '/login';
  static const String home = '/home';
  static const String movies = '/movies';
  static const String movieDetail = '/movie-detail';
  static const String todo = '/todo';
  static const String profile = '/profile';

  // Table des routes statiques
  static Map<String, WidgetBuilder> getRoutes() {
    return {
      login: (context) => const LoginPage(),
      home: (context) => const HomePage(),
      movies: (context) => const MoviesPage(),
      todo: (context) => const TodoPage(),
    };
  }

  // Gestionnaire des routes dynamiques avec arguments
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    if (settings.name == profile) {
      final user = settings.arguments as User?;
      if (user != null) {
        return MaterialPageRoute(
          builder: (context) => ProfilePage(user: user),
          settings: settings,
        );
      }
    } else if (settings.name == movieDetail) {
      final movie = settings.arguments as Movie?;
      if (movie != null) {
        return MaterialPageRoute(
          builder: (context) => MovieDetailPage(movie: movie),
          settings: settings,
        );
      }
    }
    return null;
  }
}
