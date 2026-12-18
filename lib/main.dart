import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/booking_bloc.dart';
import 'repositories/mock_booking_repository.dart';
import 'screens/booking_screen.dart';

void main() {
  runApp(const DoctorBookingApp());
}

class DoctorBookingApp extends StatelessWidget {
  const DoctorBookingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Live Doctor Appointment Booking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (_) => BookingBloc(
          repository: MockBookingRepository(),
        )..add(const BookingEvent.started()),
        child: const BookingScreen(),
      ),
    );
  }
}
