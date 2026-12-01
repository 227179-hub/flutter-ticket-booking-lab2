import 'package:flutter/material.dart';

import 'data/all_json.dart';
import 'screens/hotel_screens.dart';
import 'screens/ticket_screens.dart';

class AppRoutes {
  static const allTickets = '/all_tickets';
  static const ticketScreen = '/ticket_screen';
  static const allHotels = '/all_hotels';
  static const hotelDetail = '/hotel_detail';

  static Route<dynamic> generate(RouteSettings settings) {
    final args = settings.arguments;
    final index = args is int ? args : 0;
    final Widget page;
    switch (settings.name) {
      case allTickets:
        page = AllTickets(query: args is String ? args : '');
      case ticketScreen:
        page = TicketScreen(
          index: index >= 0 && index < ticketList.length ? index : 0,
        );
      case allHotels:
        page = AllHotels(query: args is String ? args : '');
      case hotelDetail:
        page = HotelDetail(
          index: index >= 0 && index < hotelList.length ? index : 0,
        );
      default:
        page = const Scaffold(body: Center(child: Text('Page not found')));
    }
    return MaterialPageRoute<void>(settings: settings, builder: (_) => page);
  }
}
