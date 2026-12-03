import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';

import 'features/booking/presentation/bloc/booking_bloc.dart';
import 'features/auth/presentation/pages/splash_screen.dart'; // Import your splash screen

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const EhgezlyApp());
}

class EhgezlyApp extends StatelessWidget {
  const EhgezlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookingBloc()..add(LoadCourts()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Ehgezly',
        theme: ThemeData(
          primarySwatch: Colors.green,
          useMaterial3: true,
        ),
        // FIX: The app entry point must be the Splash Screen
        home: const SplashScreen(), 
      ),
    );
  }
}
// Keep the MainWrapper as your Home structure
class MainWrapper extends StatelessWidget {
  const MainWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return const SplashScreen();
  }
}