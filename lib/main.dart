import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:vehicle_sharing/providers/app_provider.dart';
import 'package:vehicle_sharing/providers/auth_provider.dart';
import 'package:vehicle_sharing/screens/splash_screen.dart';
import 'package:vehicle_sharing/screens/auth/login_screen.dart';
import 'package:vehicle_sharing/screens/main_navigation.dart';
import 'package:vehicle_sharing/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => AppProvider()),
      ],
      child: MaterialApp(
        title: 'Rentify',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        home: const SplashScreen(),
        routes: {
          '/login': (context) => const LoginScreen(),
          '/home': (context) => const MainNavigation(),
        },
      ),
    );
  }
}
