// test/movie_loader_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/repositories/movie_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('MovieRepository JSON loading', () {
    test('parseMovies turns a JSON string into movies', () {
      const jsonString = '''
[
  {
    "id": "a",
    "title": "Film A",
    "synopsis": "First film.",
    "ageRating": "PG",
    "screeningTime": "Monday 18:00",
    "price": 7.5,
    "posterImagePath": "images/a.jpg"
  },
  {
    "id": "b",
    "title": "Film B",
    "synopsis": "Second film.",
    "ageRating": "15",
    "screeningTime": "Tuesday 20:00",
    "price": 9,
    "posterImagePath": "images/b.jpg"
  }
]
''';

      final movies = MovieRepository().parseMovies(jsonString);

      expect(movies.length, 2);
      expect(movies[0].title, 'Film A');
      expect(movies[1].price, 9.0);
    });

    test('loadMovies reads the movies from the JSON asset file', () async {
      final movies = await MovieRepository().loadMovies();

      expect(movies.length, 2);
      expect(movies[0].id, 'solo-leveling-reawakening');
      expect(movies[1].id, 'lost-echoes');
    });
  });
}
