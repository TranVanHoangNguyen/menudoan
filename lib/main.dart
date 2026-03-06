import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const String studentName = 'Trần Văn Hoàng Nguyên';
  static const String studentId = '2251061852';

  @override
  Widget build(BuildContext context) {
    final seed = ColorScheme.fromSeed(seedColor: Colors.orange);

    return MaterialApp(
      title: 'Menu Nấu Ăn',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: seed,
        useMaterial3: true,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: seed.primary,
            foregroundColor: seed.onPrimary,
          ),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: seed.primary,
          foregroundColor: seed.onPrimary,
        ),
        progressIndicatorTheme: ProgressIndicatorThemeData(color: seed.primary),
      ),
      home: const HomeScreen(studentName: studentName, studentId: studentId),
    );
  }
}

void main() {
  runApp(const MyApp());
}
