import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const MashinHesabApp());
}

/// اپ «ماشین حساب» — تم تیره با اکسنت بنفش نئونی و چیدمان کامل راست‌به‌چپ.
class MashinHesabApp extends StatelessWidget {
  const MashinHesabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ماشین حساب',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFBF00FF),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0A0A0F),
        fontFamily: 'Vazirmatn',
      ),
      // کل اپ راست‌به‌چپ است — مستقل از زبان سیستم
      builder: (context, child) {
        return Directionality(textDirection: TextDirection.rtl, child: child!);
      },
      home: const HomeScreen(),
    );
  }
}
