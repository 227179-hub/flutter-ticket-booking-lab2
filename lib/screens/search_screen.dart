import 'package:flutter/material.dart';

import '../app_media.dart';
import '../app_routes.dart';
import '../app_styles.dart';
import '../widgets/common.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({
    super.key,
    required this.controller,
    required this.selected,
    required this.onChanged,
  });
  final ScrollController controller;
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  bool get searchingFlights => widget.selected == 0;
  final departure = TextEditingController();
  final arrival = TextEditingController();
  final destination = TextEditingController();
  @override
  void dispose() {
    departure.dispose();
    arrival.dispose();
    destination.dispose();
    super.dispose();
  }

  void findResults() {
    FocusScope.of(context).unfocus();
    Navigator.pushNamed(
      context,
      searchingFlights ? AppRoutes.allTickets : AppRoutes.allHotels,
      arguments: searchingFlights
          ? '${departure.text.trim()}|${arrival.text.trim()}'
          : destination.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) => ListView(
    key: const PageStorageKey('search-scroll'),
    controller: widget.controller,
    padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
    children: [
      const Text(
        'What are\nyou looking for?',
        style: TextStyle(
          color: AppStyles.ink,
          fontSize: 34,
          height: 1.15,
          fontWeight: FontWeight.w700,
        ),
      ),
      const SizedBox(height: 26),
      AppTicketTabs(
        labels: const ['Airline tickets', 'Hotels'],
        selected: widget.selected,
        onChanged: widget.onChanged,
      ),
      const SizedBox(height: 24),
      if (searchingFlights) ...[
        _AppTextIcon(
          controller: departure,
          label: 'Departure',
          hint: 'e.g. NYC or New York',
          icon: Icons.flight_takeoff,
        ),
        const SizedBox(height: 14),
        _AppTextIcon(
          controller: arrival,
          label: 'Arrival',
          hint: 'e.g. LDN or London',
          icon: Icons.flight_land,
        ),
      ] else
        _AppTextIcon(
          controller: destination,
          label: 'Destination',
          hint: 'e.g. London',
          icon: Icons.hotel_outlined,
        ),
      const SizedBox(height: 20),
      FilledButton(
        onPressed: findResults,
        style: FilledButton.styleFrom(
          backgroundColor: AppStyles.primary,
          minimumSize: const Size(double.infinity, 54),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(searchingFlights ? 'Find tickets' : 'Find hotels'),
      ),
      const SizedBox(height: 24),
      AppDoubleText(
        title: 'Upcoming Flights',
        onTap: () => Navigator.pushNamed(context, AppRoutes.allTickets),
      ),
      const SizedBox(height: 12),
      IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.asset(
                        AppMedia.flight,
                        height: 135,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      '20% discount on early flight bookings',
                      style: AppStyles.body.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Stack(
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            color: const Color(0xFF3AB8B8),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Discount\nfor survey',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 19,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  'Take a travel survey and discover our offers.',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            top: -22,
                            right: -22,
                            child: Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xFF72D4D0),
                                  width: 16,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppStyles.orange,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const Text(
                      'Take love\nFly further',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      const Text(
        'Offers are sample content for this GUI demonstration.',
        style: AppStyles.caption,
      ),
    ],
  );
}

class _AppTextIcon extends StatelessWidget {
  const _AppTextIcon({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
  });
  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;
  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    textInputAction: TextInputAction.next,
    decoration: InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon, color: AppStyles.primary),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    ),
  );
}
