import 'package:flutter/material.dart';
import 'package:finance_tracker/start_screen.dart';
import 'package:finance_tracker/dashboard_page.dart';
import 'package:finance_tracker/pengeluaran_page.dart';
import 'package:finance_tracker/pemasukan_page.dart';
import 'package:finance_tracker/saldo_page.dart';
import 'package:finance_tracker/riwayat_pengeluaran.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Keuangan',

      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: Colors.black),
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w700,
            fontSize: 18,
          ),
        ),
      ),

      // StartScreen di home 
      home: const StartScreen(),

      // Route lengkap:
      routes: {
        '/dashboard': (context) => const DashboardPage(),
        '/saldo': (context) => const TotalSaldoPage(),
        '/pengeluaran': (context) => const PengeluaranPage(),
        '/pemasukan': (context) => const PemasukanPage(),
        '/riwayat_pengeluaran': (context) => const RiwayatPengeluaranPage(),
      },
    );
  }
}
