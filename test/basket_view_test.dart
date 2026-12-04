// test/widgets/test/basket_view_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:southsea_cinema/models/basket_item.dart';
import 'package:southsea_cinema/models/movie.dart';
import 'package:southsea_cinema/repositories/basket_repository.dart';
import 'package:southsea_cinema/views/basket_view.dart';

const Movie testMovie = Movie(
  id: 'film-one',
  title: 'Film One',
  synopsis: 'A test film.',
  ageRating: '12A',
  screeningTime: 'Friday 18:00',
  price: 10.0,
  posterImagePath: 'images/solo_leveling.jpg',
);

void main() {
  setUp(() {
    BasketRepository.instance.clear();
  });

  group('BasketView widget tests', () {
    testWidgets('shows an empty message when the basket is empty', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: BasketView()));

      expect(find.text('Your basket is empty'), findsOneWidget);
      expect(find.text('Checkout'), findsNothing);
    });

    testWidgets('shows items and removes one when delete is pressed', (
      WidgetTester tester,
    ) async {
      BasketRepository.instance.addItem(
        const BasketItem(movie: testMovie, quantity: 2),
      );

      await tester.pumpWidget(const MaterialApp(home: BasketView()));

      expect(find.text('Your basket'), findsOneWidget);
      expect(find.text('2 x Film One'), findsOneWidget);
      expect(find.text('£20.00'), findsWidgets);
      expect(find.text('Checkout'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.delete_outline));
      await tester.pump();

      expect(find.text('Your basket is empty'), findsOneWidget);
    });

    testWidgets('checkout clears the basket and shows a confirmation', (
      WidgetTester tester,
    ) async {
      BasketRepository.instance.addItem(
        const BasketItem(movie: testMovie, quantity: 1),
      );

      await tester.pumpWidget(const MaterialApp(home: BasketView()));

      await tester.tap(find.text('Checkout'));
      await tester.pump();

      expect(find.text('Your basket is empty'), findsOneWidget);
      expect(
        find.text('Thanks, your booking is confirmed'),
        findsOneWidget,
      );
      expect(BasketRepository.instance.getItems(), isEmpty);
    });
  });
}
