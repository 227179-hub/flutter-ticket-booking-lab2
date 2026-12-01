import 'package:flutter/material.dart';

import 'app_routes.dart';
import 'app_styles.dart';
import 'screens/bottom_nav_bar.dart';

void main() => runApp(const TicketBookingApp());

class TicketBookingApp extends StatelessWidget {
  const TicketBookingApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Sky Tickets',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppStyles.background,
      colorScheme: ColorScheme.fromSeed(seedColor: AppStyles.primary),
      textTheme: const TextTheme(bodyMedium: AppStyles.body),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppStyles.background,
        foregroundColor: AppStyles.ink,
        surfaceTintColor: Colors.transparent,
      ),
    ),
    home: const BottomNavBar(),
    onGenerateRoute: AppRoutes.generate,
  );
}
