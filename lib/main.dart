import 'package:flutter/material.dart';
import 'pantallas/tours_screen.dart';
import 'pantallas/reviews_screen.dart';
import 'pantallas/cart_screen.dart';
import 'pantallas/account_screen.dart';

void main() => runApp(const LifeToursApp());

class LifeToursApp extends StatelessWidget {
  const LifeToursApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'LifeTours',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.greenAccent.shade700,
          primary: Colors.greenAccent.shade700,
        ),
      ),
      // Definición de Rutas
      initialRoute: '/',
      routes: {
        '/': (context) => const ToursScreen(),
        '/reviews': (context) => const ReviewsScreen(),
        '/cart': (context) => const CartScreen(),
        '/account': (context) => const AccountScreen(),
      },
    );
  }
}