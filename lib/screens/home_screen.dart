import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../app_media.dart';
import '../app_routes.dart';
import '../app_styles.dart';
import '../data/all_json.dart';
import '../widgets/common.dart';
import '../widgets/hotel_view.dart';
import '../widgets/ticket_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onSearchFlights});
  final VoidCallback onSearchFlights;

  @override
  Widget build(BuildContext context) => ListView(
    key: const PageStorageKey('home-scroll'),
    padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Good morning', style: AppStyles.body),
                SizedBox(height: 5),
                Text('Book Tickets', style: AppStyles.title),
              ],
            ),
          ),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              AppMedia.flight,
              width: 58,
              height: 58,
              fit: BoxFit.cover,
              semanticLabel: 'Aircraft above the clouds',
            ),
          ),
        ],
      ),
      const SizedBox(height: 24),
      Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onSearchFlights,
          child: const Padding(
            padding: EdgeInsets.all(14),
            child: Row(
              children: [
                Icon(Icons.search, color: AppStyles.muted),
                SizedBox(width: 12),
                Text('Search flights', style: AppStyles.caption),
              ],
            ),
          ),
        ),
      ),
      const SizedBox(height: 22),
      AppDoubleText(
        title: 'Upcoming Flights',
        onTap: () => Navigator.pushNamed(context, AppRoutes.allTickets),
      ),
      const SizedBox(height: 10),
      LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: ticketList
                .asMap()
                .entries
                .where((entry) => entry.value['previous'] == false)
                .take(2)
                .map(
                  (entry) => Padding(
                    padding: const EdgeInsets.only(right: 14),
                    child: SizedBox(
                      width: math.min(constraints.maxWidth * .92, 350),
                      child: TicketView(
                        ticket: entry.value,
                        onTap: () => Navigator.pushNamed(
                          context,
                          AppRoutes.ticketScreen,
                          arguments: entry.key,
                        ),
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
      ),
      const SizedBox(height: 22),
      AppDoubleText(
        title: 'Hotels',
        onTap: () => Navigator.pushNamed(context, AppRoutes.allHotels),
      ),
      const SizedBox(height: 10),
      SizedBox(
        height: 280,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: 2,
          separatorBuilder: (_, index) => const SizedBox(width: 14),
          itemBuilder: (context, index) => SizedBox(
            width: 210,
            child: HotelView(
              hotel: hotelList[index],
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.hotelDetail,
                arguments: index,
              ),
            ),
          ),
        ),
      ),
    ],
  );
}
