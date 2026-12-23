// Basic widget tests for the RCFPAAU hymnbook app.
import 'package:flutter_test/flutter_test.dart';

import 'package:rcfpaau/main.dart';
import 'package:rcfpaau/data/hymns_data.dart';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await HymnLibrary.load();
  });

  testWidgets('App boots and shows the hymn home screen', (tester) async {
    await tester.pumpWidget(const RcfpauApp());

    expect(find.text('RCFPAAU'), findsWidgets);
    expect(find.text('Search hymns by number or title'), findsOneWidget);
  });

  test('search matches by title', () {
    final results = HymnLibrary.search('Immortal');
    expect(results.isNotEmpty, isTrue);
    expect(results.first.title, contains('Immortal'));
  });

  test('search matches by number', () {
    final results = HymnLibrary.search('2');
    expect(results.isNotEmpty, isTrue);
    expect(results.first.num, 2);
  });

  test('categories are discoverable', () {
    expect(HymnLibrary.categories, isNotEmpty);
    expect(HymnLibrary.byCategory('Praise & Worship'), isNotEmpty);
  });
}
