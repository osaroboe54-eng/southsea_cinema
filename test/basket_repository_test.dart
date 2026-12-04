// test/basket_repository_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';

const Movie testMovie1 = Movie(
  id: 'film-one',
  title: 'Film One',
  synopsis: 'First test film.',
  ageRating: '12A',
  screeningTime: 'Friday 18:00',
  price: 10.0,
  posterImagePath: 'images/solo_leveling.jpg',
);

const Movie testMovie2 = Movie(
  id: 'film-two',
  title: 'Film Two',
  synopsis: 'Second test film.',
  ageRating: 'PG',
  screeningTime: 'Saturday 14:00',
  price: 6.5,
  posterImagePath: 'images/solo_leveling.jpg',
);

void main() {
  setUp(() {
    BasketRepository.instance.clear();
  });

  group('BasketRepository tests', () {
    test('starts empty with zero totals', () {
      final BasketRepository basket = BasketRepository.instance;

      expect(basket.getItems(), isEmpty);
      expect(basket.getTotalTickets(), 0);
      expect(basket.getTotal(), 0.0);
    });

    test('adds tickets and calculates the total', () {
      final BasketRepository basket = BasketRepository.instance;

      basket.addItem(const BasketItem(movie: testMovie1, quantity: 2));
      basket.addItem(const BasketItem(movie: testMovie2, quantity: 1));

      expect(basket.getItems().length, 2);
      expect(basket.getTotalTickets(), 3);
      expect(basket.getTotal(), 26.5);
    });

    test('removes a ticket line by index', () {
      final BasketRepository basket = BasketRepository.instance;

      basket.addItem(const BasketItem(movie: testMovie1, quantity: 2));
      basket.addItem(const BasketItem(movie: testMovie2, quantity: 1));
      basket.removeItem(0);

      expect(basket.getItems().length, 1);
      expect(basket.getItems().first.movie.id, 'film-two');
      expect(basket.getTotal(), 6.5);
    });

    test('ignores an invalid index when removing', () {
      final BasketRepository basket = BasketRepository.instance;

      basket.addItem(const BasketItem(movie: testMovie1, quantity: 1));
      basket.removeItem(5);

      expect(basket.getItems().length, 1);
    });

    test('clear empties the basket', () {
      final BasketRepository basket = BasketRepository.instance;

      basket.addItem(const BasketItem(movie: testMovie1, quantity: 3));
      basket.clear();

      expect(basket.getItems(), isEmpty);
      expect(basket.getTotal(), 0.0);
    });
  });
}
