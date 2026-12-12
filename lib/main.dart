import 'package:flutter/material.dart';
import 'routage/appRoute.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Disney TMDB Movies App',
      theme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF0063E5),
        scaffoldBackgroundColor: const Color(0xFF141923),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF0063E5),
          secondary: Colors.amber,
          surface: Color(0xFF1E2638),
        ),
        useMaterial3: true,
      ),
      initialRoute: AppRoutes.login,
      routes: AppRoutes.getRoutes(),
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
