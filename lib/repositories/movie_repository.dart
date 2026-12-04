// repositories/movie_repository.dart
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:southsea_cinema/models/movie.dart';

class MovieRepository {
  Future<List<Movie>> loadMovies() async {
    final String jsonString = await rootBundle.loadString(
      'assets/data/movies.json',
      cache: false,
    );
    return parseMovies(jsonString);
  }

  List<Movie> parseMovies(String jsonString) {
    final List<dynamic> data = jsonDecode(jsonString) as List<dynamic>;
    final List<Movie> movies = [];
    for (final item in data) {
      movies.add(Movie.fromJson(item as Map<String, dynamic>));
    }
    return movies;
  }

  Future<Movie?> getMovieById(String id) async {
    final List<Movie> movies = await loadMovies();
    for (final Movie movie in movies) {
      if (movie.id == id) {
        return movie;
      }
    }
    return null;
  }
}
