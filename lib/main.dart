import 'package:flutter/material.dart';
import 'screens/auth_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/scan_ocr_screen.dart';
import 'screens/data_screen.dart';
import 'screens/profil_screen.dart';

void main() {
  runApp(const SmartPendudukApp());
}

class SmartPendudukApp extends StatelessWidget {
  const SmartPendudukApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Penduduk',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        fontFamily: 'Roboto',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const AuthScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/scan_ocr': (context) => const ScanOcrScreen(),
        '/data': (context) => const DataScreen(),
        '/profil': (context) => const ProfilScreen(), // Rute profil ditambahkan di sini
      },
    );
  }
}