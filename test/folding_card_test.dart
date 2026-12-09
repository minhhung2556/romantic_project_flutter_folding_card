import 'package:flutter_folding_card/flutter_folding_card.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _host({
  required bool foldOut,
  List<(double, AnimationStatus)>? events,
  bool shadow = true,
  bool withBackground = true,
}) {
  return MaterialApp(
    home: Scaffold(
      body: SingleChildScrollView(
        child: FoldingCard(
          foldOut: foldOut,
          duration: const Duration(milliseconds: 600),
          listener: events == null
              ? null
              : (value, status) => events.add((value, status)),
          foldingShadowVisible: shadow,
          cover: const Text('cover'),
          coverBackground: withBackground ? const Text('background') : null,
          expandedCard: const SizedBox(height: 300, child: Text('expanded')),
          expandedHeight: 300,
          foldingHeight: 100,
        ),
      ),
    ),
  );
}

double _height(WidgetTester tester) =>
    tester.getSize(find.byType(FoldingCard)).height;

void main() {
  testWidgets('shows only the folded cover at start', (tester) async {
    await tester.pumpWidget(_host(foldOut: false));
    await tester.pumpAndSettle();

    expect(find.text('cover'), findsOneWidget);
    expect(_height(tester), lessThan(400));
  });

  testWidgets('renders fully expanded when foldOut starts true', (
    tester,
  ) async {
    await tester.pumpWidget(_host(foldOut: true));
    await tester.pumpAndSettle();

    expect(find.text('expanded'), findsOneWidget);
    expect(_height(tester), closeTo(400, 1));
  });

  testWidgets('folding out and back runs the animation without errors', (
    tester,
  ) async {
    final events = <(double, AnimationStatus)>[];
    await tester.pumpWidget(_host(foldOut: false, events: events));
    await tester.pumpAndSettle();
    final foldedHeight = _height(tester);

    await tester.pumpWidget(_host(foldOut: true, events: events));
    await tester.pump(const Duration(milliseconds: 300));
    final midHeight = _height(tester);
    await tester.pumpAndSettle();
    final expandedHeight = _height(tester);

    expect(events, isNotEmpty);
    expect(expandedHeight, closeTo(400, 1));
    expect(midHeight, greaterThan(foldedHeight - 1));
    expect(foldedHeight, lessThan(expandedHeight));

    await tester.pumpWidget(_host(foldOut: false, events: events));
    await tester.pumpAndSettle();
    expect(_height(tester), closeTo(foldedHeight, 1));
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'keeps the folding parts inside the card bounds while animating',
    (tester) async {
      await tester.pumpWidget(_host(foldOut: false));
      await tester.pumpAndSettle();
      await tester.pumpWidget(_host(foldOut: true));

      for (var i = 0; i < 12; i++) {
        await tester.pump(const Duration(milliseconds: 50));
        final cardBottom = tester.getRect(find.byType(FoldingCard)).bottom;
        for (final label in ['cover', 'background']) {
          final finder = find.text(label);
          if (finder.evaluate().isEmpty) continue;
          expect(
            tester.getRect(finder).bottom,
            lessThanOrEqualTo(cardBottom + 1),
            reason: '$label overflows the card at step $i',
          );
        }
      }
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('listener reports values from 0 to 1', (tester) async {
    final events = <(double, AnimationStatus)>[];
    await tester.pumpWidget(_host(foldOut: true, events: events));
    await tester.pumpWidget(_host(foldOut: false, events: events));
    await tester.pumpAndSettle();

    expect(events.every((e) => e.$1 >= 0 && e.$1 <= 1), isTrue);
    expect(events.last.$1, 1.0);
    expect(events.last.$2, AnimationStatus.completed);
  });

  testWidgets('shadow can be hidden and coverBackground is optional', (
    tester,
  ) async {
    await tester.pumpWidget(
      _host(foldOut: false, shadow: false, withBackground: false),
    );
    await tester.pumpAndSettle();
    await tester.pumpWidget(
      _host(foldOut: true, shadow: false, withBackground: false),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('background'), findsNothing);
  });

  test('asserts when expandedHeight is smaller than foldingHeight', () {
    expect(
      () => FoldingCard(
        cover: const SizedBox(),
        expandedCard: const SizedBox(),
        expandedHeight: 50,
        foldingHeight: 100,
      ),
      throwsAssertionError,
    );
  });
}
