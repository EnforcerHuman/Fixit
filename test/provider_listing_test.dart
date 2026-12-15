import 'package:fixit/features/service_provider/domain/provider_listing_item.dart';
import 'package:fixit/features/service_provider/presentation/widgets/provider_confirm_card.dart';
import 'package:fixit/features/service_provider/presentation/widgets/provider_listing_body.dart';
import 'package:fixit/features/service_provider/presentation/widgets/provider_tile.dart';
import 'package:fixit/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _doc({
  String id = 'p1',
  String name = 'Stephen',
  String trade = 'Plumbing',
  String radius = '20+ k.m',
  String rate = '333',
  String experience = '2-4 years',
  String from = '09:40',
  String to = '23:29',
  bool verified = true,
}) {
  return <String, dynamic>{
    'id': id,
    'name': name,
    'serviceArea': trade,
    'serviceTypes': radius,
    'hourlyPay': rate,
    'experience': experience,
    'workingFrom': from,
    'workingTo': to,
    'isVerified': verified,
    'profileImage': '',
    'rating': 0,
  };
}

ProviderListingItem _item({
  int? completedJobs = 5,
  bool verified = true,
  String rate = '333',
}) {
  return ProviderListingItem.fromDocument(
    _doc(verified: verified, rate: rate),
    completedJobs: completedJobs,
  );
}

Future<void> _pump(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: buildFixitTheme(),
      home: Scaffold(
        body: SizedBox(width: 390, height: 800, child: child),
      ),
    ),
  );
}

void main() {
  group('ProviderListingItem reads only what the document holds', () {
    test('a rate is formatted as rupees per hour', () {
      final ProviderListingItem item = _item(rate: '333');
      expect(item.hasRate, isTrue);
      expect(item.rateLabel, '₹333');
    });

    test('a missing or zero rate says so instead of showing a number', () {
      expect(_item(rate: '').hasRate, isFalse);
      expect(_item(rate: '').rateLabel, 'Rate on request');
      expect(_item(rate: '0').hasRate, isFalse);
      expect(_item(rate: 'not a number').hasRate, isFalse);
    });

    test('trade and travel radius form the meta line', () {
      expect(_item().metaLabel, 'Plumbing · 20+ km');
    });

    test('a place name in serviceArea is shown as stored, not corrected', () {
      final ProviderListingItem item = ProviderListingItem.fromDocument(
        <String, dynamic>{'id': 'x', 'name': 'Direct added', 'serviceArea': 'kannur'},
        completedJobs: 0,
      );
      expect(item.metaLabel, 'kannur');
      expect(item.hasRate, isFalse);
    });

    test('working hours are formatted to a 12 hour range', () {
      expect(_item().hours, '9:40 AM – 11:29 PM');
    });

    test('unparseable hours are dropped rather than half printed', () {
      final ProviderListingItem item = ProviderListingItem.fromDocument(
        _doc(from: '', to: '23:29'),
        completedJobs: 0,
      );
      expect(item.hours, isEmpty);
    });

    test('jobs count drives the trust line, and unknown is not zero', () {
      expect(_item(completedJobs: null).trustLabel, isEmpty);
      expect(_item(completedJobs: 0).trustLabel, 'New on Fixit · 2-4 years');
      expect(_item(completedJobs: 1).trustLabel, '1 job done · 2-4 years');
      expect(_item(completedJobs: 5).trustLabel, '5 jobs done · 2-4 years');
    });

    test('cheapest first puts providers without a rate last', () {
      final List<ProviderListingItem> sorted =
          ProviderListingItem.cheapestFirst(<ProviderListingItem>[
        _item(rate: ''),
        _item(rate: '333'),
        _item(rate: '120'),
      ]);
      expect(sorted.first.rateLabel, '₹120');
      expect(sorted.last.hasRate, isFalse);
    });
  });

  group('the tile', () {
    testWidgets('shows the verified chip only when verified', (
      WidgetTester tester,
    ) async {
      await _pump(tester, ProviderTile(provider: _item(), onTap: () {}));
      expect(find.text('Verified'), findsOneWidget);

      await _pump(
        tester,
        ProviderTile(provider: _item(verified: false), onTap: () {}),
      );
      expect(find.text('Verified'), findsNothing);
    });

    testWidgets('shows the rate and the unit when a rate exists', (
      WidgetTester tester,
    ) async {
      await _pump(tester, ProviderTile(provider: _item(rate: '120'), onTap: () {}));
      expect(find.text('₹120'), findsOneWidget);
      expect(find.text('/hour'), findsOneWidget);
    });

    testWidgets('says "Rate on request" and drops the unit when it does not', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        ProviderTile(provider: _item(rate: ''), onTap: () {}),
      );
      expect(find.text('Rate on request'), findsOneWidget);
      expect(find.text('/hour'), findsNothing);
    });

    testWidgets('prints the completed job count', (WidgetTester tester) async {
      await _pump(
        tester,
        ProviderTile(provider: _item(completedJobs: 5), onTap: () {}),
      );
      expect(find.textContaining('5 jobs done'), findsOneWidget);
    });

    testWidgets('calls a provider with no completed jobs new', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        ProviderTile(provider: _item(completedJobs: 0), onTap: () {}),
      );
      expect(find.textContaining('New on Fixit'), findsOneWidget);
      expect(find.textContaining('0 jobs'), findsNothing);
    });

    testWidgets('never draws a star row or a photo box', (
      WidgetTester tester,
    ) async {
      await _pump(tester, ProviderTile(provider: _item(), onTap: () {}));
      expect(find.byIcon(Icons.star_rounded), findsNothing);
      expect(find.byType(Image), findsNothing);
    });

    testWidgets('the tile carries no second action of its own', (
      WidgetTester tester,
    ) async {
      await _pump(tester, ProviderTile(provider: _item(), onTap: () {}));
      // The card is the tap. A Book label or a chevron here would only repeat
      // the tap and claim to do something it does not.
      expect(find.text('Book'), findsNothing);
      expect(find.byIcon(Icons.chevron_right_rounded), findsNothing);
    });

    testWidgets('the whole tile takes the tap', (WidgetTester tester) async {
      int taps = 0;
      await _pump(
        tester,
        ProviderTile(provider: _item(), onTap: () => taps++),
      );
      await tester.tap(find.text('Stephen'));
      expect(taps, 1);
    });
  });

  group('the single provider card', () {
    testWidgets('carries the facts a tile has no room for', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        SingleChildScrollView(
          child: ProviderConfirmCard(provider: _item(), onBook: () {}),
        ),
      );
      expect(find.text('Stephen'), findsOneWidget);
      expect(find.text('₹333'), findsOneWidget);
      expect(find.text('per hour'), findsOneWidget);
      expect(find.textContaining('2-4 years'), findsOneWidget);
      expect(find.textContaining('9:40 AM'), findsOneWidget);
      expect(find.text('Book Stephen'), findsOneWidget);
    });

    testWidgets('an unverified provider is stated, not glossed over', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        SingleChildScrollView(
          child: ProviderConfirmCard(
            provider: _item(verified: false),
            onBook: () {},
          ),
        ),
      );
      expect(find.textContaining('Not verified yet'), findsOneWidget);
    });

    testWidgets('the book button fires', (WidgetTester tester) async {
      int books = 0;
      await _pump(
        tester,
        SingleChildScrollView(
          child: ProviderConfirmCard(
            provider: _item(),
            onBook: () => books++,
          ),
        ),
      );
      await tester.tap(find.text('Book Stephen'));
      expect(books, 1);
    });
  });

  group('the trade always renders in full at phone width', () {
    // "Interior Designing" is the longest name in the Services collection, so
    // it is the one that has to fit without an ellipsis in a 173 wide tile.
    testWidgets('the longest real trade is not clipped', (
      WidgetTester tester,
    ) async {
      final List<ProviderListingItem> items = <ProviderListingItem>[
        ProviderListingItem.fromDocument(
          _doc(
            id: 'a',
            name: 'Aaaro',
            trade: 'Interior Designing',
            rate: '120',
          ),
          completedJobs: 5,
        ),
        ProviderListingItem.fromDocument(
          _doc(id: 'b', name: 'Melbin', trade: 'Appliance Service', rate: '230'),
          completedJobs: 0,
        ),
      ];
      await _pump(
        tester,
        ProviderListingBody(
          providers: items,
          trade: 'All providers',
          onOpen: (_) {},
          onBrowseOther: () {},
        ),
      );

      final RenderParagraph trade =
          tester.renderObject<RenderParagraph>(find.text('Interior Designing'));
      // Two lines are allowed; what must never happen is the trade being cut.
      expect(trade.didExceedMaxLines, isFalse);
      expect(trade.text.toPlainText(), 'Interior Designing');
      expect(trade.overflow, TextOverflow.ellipsis);
      expect(find.text('Travels 20+ km'), findsNWidgets(2));
    });
  });

  group('at 2.0 text scale the grid adapts', () {
    testWidgets('one column, taller tiles, and the trade still fits', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: buildFixitTheme(),
          home: Scaffold(
            body: MediaQuery(
              data: const MediaQueryData(
                size: Size(390, 900),
                textScaler: TextScaler.linear(2),
              ),
              child: SizedBox(
                width: 390,
                height: 900,
                child: ProviderListingBody(
                  providers: <ProviderListingItem>[
                    ProviderListingItem.fromDocument(
                      _doc(
                        id: 'a',
                        name: 'Aaaro',
                        trade: 'Interior Designing',
                        rate: '120',
                      ),
                      completedJobs: 5,
                    ),
                    ProviderListingItem.fromDocument(
                      _doc(
                        id: 'b',
                        name: 'Melbin',
                        trade: 'Appliance Service',
                        rate: '230',
                      ),
                      completedJobs: 0,
                    ),
                  ],
                  trade: 'All providers',
                  onOpen: (_) {},
                  onBrowseOther: () {},
                ),
              ),
            ),
          ),
        ),
      );

      final RenderParagraph trade =
          tester.renderObject<RenderParagraph>(find.text('Interior Designing'));
      // At 2.0 the grid drops to one column and the tile grows, so the longest
      // trade still renders in full. The ellipsis stays on the paragraph as the
      // backstop for anything beyond that: visible degradation, never a silent
      // cut.
      expect(trade.didExceedMaxLines, isFalse);
      expect(trade.overflow, TextOverflow.ellipsis);
      expect(
        ProviderTile.heightOf(
          tester.element(find.byType(ProviderTile).first),
        ),
        greaterThan(ProviderTile.baseHeight),
      );
      // Half-width tiles cannot hold a rate at this size, so the grid drops to
      // one column rather than clipping the price.
      final Offset first = tester.getTopLeft(find.byType(ProviderTile).first);
      final Offset second = tester.getTopLeft(find.byType(ProviderTile).last);
      expect(second.dx, first.dx);
      expect(second.dy, greaterThan(first.dy));
    });
  });

  group('the listing body picks a state from the count', () {
    testWidgets('no providers names the trade', (WidgetTester tester) async {
      await _pump(
        tester,
        ProviderListingBody(
          providers: const <ProviderListingItem>[],
          trade: 'Carpenter',
          onOpen: (_) {},
          onBrowseOther: () {},
        ),
      );
      expect(find.text('No providers for Carpenter yet'), findsOneWidget);
      expect(find.text('Browse other services'), findsOneWidget);
    });

    testWidgets('one provider is the confirmation card, not a grid', (
      WidgetTester tester,
    ) async {
      await _pump(
        tester,
        ProviderListingBody(
          providers: <ProviderListingItem>[_item()],
          trade: 'Plumbing',
          onOpen: (_) {},
          onBrowseOther: () {},
        ),
      );
      expect(find.byType(ProviderConfirmCard), findsOneWidget);
      expect(find.byType(ProviderTile), findsNothing);
      expect(find.text('Book Stephen'), findsOneWidget);
    });

    testWidgets('two or more providers is the grid, cheapest first', (
      WidgetTester tester,
    ) async {
      final List<ProviderListingItem> items = <ProviderListingItem>[
        ProviderListingItem.fromDocument(
          _doc(id: 'b', name: 'Test name', trade: 'Cleaning', rate: '250'),
          completedJobs: 1,
        ),
        ProviderListingItem.fromDocument(
          _doc(id: 'a', name: 'Aaaro', trade: 'Gardener', rate: '120'),
          completedJobs: 5,
        ),
        ProviderListingItem.fromDocument(
          _doc(id: 'c', name: 'Direct added', trade: 'kannur', rate: ''),
          completedJobs: 0,
        ),
      ];
      await _pump(
        tester,
        ProviderListingBody(
          providers: items,
          trade: 'All providers',
          onOpen: (_) {},
          onBrowseOther: () {},
        ),
      );
      expect(find.byType(ProviderTile), findsNWidgets(3));
      final Offset cheapest = tester.getTopLeft(find.text('Aaaro'));
      final Offset middle = tester.getTopLeft(find.text('Test name'));
      expect(cheapest.dy, lessThanOrEqualTo(middle.dy));
      expect(find.text('Rate on request'), findsOneWidget);
    });
  });
}
