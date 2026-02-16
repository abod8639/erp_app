import 'package:erp_app/views/pages/dashboard_screen/dashboard_screen.dart';
import 'package:erp_app/views/test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ERP Dashboard',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B1221),
        useMaterial3: true,
      ),
      home: const
      // HomeView()
       DashboardScreen(),
    );
  }
}
