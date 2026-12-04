// test/movie_json_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/movie.dart';

void main() {
  group('Movie JSON', () {
    final Map<String, dynamic> sampleJson = {
      'id': 'test-movie',
      'title': 'Test Movie',
      'synopsis': 'A film used for testing.',
      'ageRating': '12A',
      'screeningTime': 'Friday 19:00',
      'price': 8.75,
      'posterImagePath': 'images/test.jpg',
    };

    test('fromJson reads every field', () {
      final movie = Movie.fromJson(sampleJson);

      expect(movie.id, 'test-movie');
      expect(movie.title, 'Test Movie');
      expect(movie.synopsis, 'A film used for testing.');
      expect(movie.ageRating, '12A');
      expect(movie.screeningTime, 'Friday 19:00');
      expect(movie.price, 8.75);
      expect(movie.posterImagePath, 'images/test.jpg');
    });

    test('fromJson turns a whole-number price into a double', () {
      final Map<String, dynamic> wholePriceJson = {...sampleJson, 'price': 10};

      final movie = Movie.fromJson(wholePriceJson);

      expect(movie.price, isA<double>());
      expect(movie.price, 10.0);
      expect(movie.formattedPrice, '£10.00');
    });

    test('toJson gives back the same map', () {
      final movie = Movie.fromJson(sampleJson);

      expect(movie.toJson(), sampleJson);
    });
  });
}
