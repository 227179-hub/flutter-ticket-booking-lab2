import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ticket_booking_lab2/main.dart';
import 'package:flutter_ticket_booking_lab2/app_routes.dart';
import 'package:flutter_ticket_booking_lab2/data/all_json.dart';
import 'package:flutter_ticket_booking_lab2/screens/ticket_screens.dart';
import 'package:flutter_ticket_booking_lab2/screens/hotel_screens.dart';
import 'package:flutter_ticket_booking_lab2/widgets/ticket_view.dart';

void main() {
  Widget routed(Widget home) =>
      MaterialApp(home: home, onGenerateRoute: AppRoutes.generate);

  testWidgets('home opens all tickets and returns to the dashboard', (
    tester,
  ) async {
    await tester.pumpWidget(const TicketBookingApp());
    expect(find.text('Book Tickets'), findsOneWidget);
    await tester.tap(find.text('View all').first);
    await tester.pumpAndSettle();
    expect(find.text('All tickets'), findsOneWidget);
    expect(find.byType(TicketView), findsNWidgets(3));
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Book Tickets'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'home flight shortcut reopens the flight form after hotel search',
    (tester) async {
      await tester.pumpWidget(const TicketBookingApp());
      await tester.tap(find.text('Search flights'));
      await tester.pumpAndSettle();
      expect(find.text('Find tickets'), findsOneWidget);
      expect(find.text('All tickets'), findsNothing);
      await tester.enterText(
        find.widgetWithText(TextField, 'Departure'),
        'NYC',
      );
      await tester.tap(find.text('Hotels'));
      await tester.pumpAndSettle();
      expect(find.text('Find hotels'), findsOneWidget);
      await tester.drag(find.byType(ListView), const Offset(0, -400));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Search flights'));
      await tester.pumpAndSettle();
      expect(
        tester
            .widget<BottomNavigationBar>(find.byType(BottomNavigationBar))
            .currentIndex,
        1,
      );
      expect(find.text('Airline tickets').hitTestable(), findsOneWidget);
      expect(find.widgetWithText(TextField, 'NYC'), findsOneWidget);
      expect(find.text('Find tickets'), findsOneWidget);
    },
  );

  testWidgets('filtered ticket opens the original selected record', (
    tester,
  ) async {
    await tester.pumpWidget(routed(const AllTickets(query: 'Dhaka|Shanghai')));
    expect(find.byType(TicketView), findsOneWidget);
    await tester.tap(find.byType(TicketView));
    await tester.pumpAndSettle();
    expect(find.text('964101'), findsOneWidget);
    expect(find.text('09:00 AM'), findsOneWidget);
    expect(find.text('846859'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('flight search preserves departure and arrival direction', (
    tester,
  ) async {
    await tester.pumpWidget(routed(const AllTickets(query: 'London|New York')));
    expect(find.byType(TicketView), findsNothing);
    expect(find.textContaining('No matching flights'), findsOneWidget);
  });

  testWidgets('search form finds a flight and keeps input when returning', (
    tester,
  ) async {
    await tester.pumpWidget(const TicketBookingApp());
    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Departure'), 'NYC');
    await tester.enterText(find.widgetWithText(TextField, 'Arrival'), 'LDN');
    await tester.tap(find.text('Find tickets'));
    await tester.pumpAndSettle();
    expect(find.byType(TicketView), findsOneWidget);
    expect(find.text('NYC'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, 'NYC'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('previous tab changes the ticket record', (tester) async {
    await tester.pumpWidget(const TicketBookingApp());
    await tester.tap(find.text('Tickets').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Previous'));
    await tester.pumpAndSettle();
    expect(find.text('KUL'), findsOneWidget);
    expect(find.text('438207'), findsOneWidget);
    expect(find.text('846859'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('hotel filter preserves its index and detail text can expand', (
    tester,
  ) async {
    await tester.pumpWidget(routed(const AllHotels(query: 'Dubai')));
    await tester.tap(find.text('Tallest Building'));
    await tester.pumpAndSettle();
    expect(find.text('Dubai'), findsOneWidget);
    final description = find.text(hotelList[2]['description'] as String);
    expect(tester.widget<Text>(description).maxLines, 5);
    await tester.ensureVisible(find.byKey(const ValueKey('hotel-read-more')));
    await tester.tap(find.text('Show more'));
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(description).maxLines, isNull);
    await tester.ensureVisible(find.text('Show less'));
    await tester.tap(find.text('Show less'));
    await tester.pumpAndSettle();
    expect(tester.widget<Text>(description).maxLines, 5);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.text('All hotels'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final size in [const Size(320, 640), const Size(800, 1000)]) {
    testWidgets('main screens render without overflow at $size', (
      tester,
    ) async {
      await tester.binding.setSurfaceSize(size);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(const TicketBookingApp());
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      for (final label in ['Search', 'Tickets', 'Profile', 'Home']) {
        await tester.tap(find.text(label).last);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });
  }
}
