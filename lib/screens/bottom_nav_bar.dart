import 'package:flutter/material.dart';

import '../app_styles.dart';
import 'home_screen.dart';
import 'search_screen.dart';
import 'ticket_screens.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key});
  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  int selectedIndex = 0;
  int searchTab = 0;
  final searchScroll = ScrollController();

  void openFlightSearch() {
    if (searchScroll.hasClients) searchScroll.jumpTo(0);
    setState(() {
      selectedIndex = 1;
      searchTab = 0;
    });
  }

  @override
  void dispose() {
    searchScroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: IndexedStack(
            index: selectedIndex,
            children: [
              HomeScreen(onSearchFlights: openFlightSearch),
              SearchScreen(
                controller: searchScroll,
                selected: searchTab,
                onChanged: (index) => setState(() => searchTab = index),
              ),
              const TicketsTab(),
              const _ProfileScreen(),
            ],
          ),
        ),
      ),
    ),
    bottomNavigationBar: BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: (index) => setState(() => selectedIndex = index),
      type: BottomNavigationBarType.fixed,
      selectedItemColor: AppStyles.primary,
      unselectedItemColor: AppStyles.muted,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
        BottomNavigationBarItem(
          icon: Icon(Icons.confirmation_num_outlined),
          activeIcon: Icon(Icons.confirmation_num),
          label: 'Tickets',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    ),
  );
}

class _ProfileScreen extends StatelessWidget {
  const _ProfileScreen();
  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(24),
    children: [
      const Text('Profile', style: AppStyles.title),
      const SizedBox(height: 32),
      const CircleAvatar(radius: 38, child: Icon(Icons.person, size: 42)),
      const SizedBox(height: 18),
      const Text(
        'Zhang Jiaqian',
        textAlign: TextAlign.center,
        style: AppStyles.heading,
      ),
      const SizedBox(height: 6),
      const Text(
        'SSW3401 Mobile Application Development',
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 30),
      const ListTile(
        leading: Icon(Icons.school_outlined),
        title: Text('Lab 3'),
        subtitle: Text('Advanced Flutter GUI'),
      ),
      ListTile(
        leading: const Icon(Icons.info_outline),
        title: const Text('About Sky Tickets'),
        subtitle: const Text('Ticket and hotel interface demonstration'),
        onTap: () => showAboutDialog(
          context: context,
          applicationName: 'Sky Tickets',
          applicationVersion: '1.1.0',
          children: const [
            Text(
              'A Flutter GUI laboratory project. Flight, passenger and hotel records are sample data.',
            ),
          ],
        ),
      ),
    ],
  );
}
