import 'package:flutter/material.dart';
import 'screens/registration_screen.dart';
import 'screens/home_screen.dart';
import 'screens/offer_ride_screen.dart';
import 'screens/ride_map_screen.dart';
import 'screens/trip_details_screen.dart';
import 'screens/find_pillion_rides_screen.dart';
import 'screens/ride_results_screen.dart';
import 'screens/confirm_booking_screen.dart';
import 'screens/ride_tracking_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/history_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Phillion Ride',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0052CC)),
        useMaterial3: true,
      ),
      home: const RegistrationScreen(),
      routes: {
        '/registration': (context) => const RegistrationScreen(),
        '/home': (context) => const HomeScreen(),
        '/offer-ride': (context) => const OfferRideScreen(),
        '/ride-map': (context) => const RideMapScreen(),
        '/trip-details': (context) => const TripDetailsScreen(),
        '/find-pillion-rides': (context) => const FindPillionRidesScreen(),
        '/ride-results': (context) => const RideResultsScreen(),
        '/confirm-booking': (context) => const ConfirmBookingScreen(),
        '/ride-tracking': (context) => const RideTrackingScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/history': (context) => const HistoryScreen(),
      },
    );
  }
}
