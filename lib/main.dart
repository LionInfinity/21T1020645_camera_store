import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/cart_provider.dart';
import 'providers/user_provider.dart';

import 'screens/auth/login_screen.dart';
import 'screens/home/home_screen.dart';
import 'screens/cart/cart_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => UserProvider()),
      ],
      child: const CameraShopApp(),
    ),
  );
}

class CameraShopApp extends StatelessWidget {
  const CameraShopApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: ' Camera Shop',
      debugShowCheckedModeBanner: false,
      
      theme: ThemeData(
        useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFFF5F7FA), 
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF1A237E),
    primary: const Color(0xFF1A237E),   
    secondary: const Color(0xFFC6A700), 
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1A237E),
    foregroundColor: Colors.white,
    elevation: 0,
  ),
      ),

      initialRoute: '/login',

      routes: {
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const HomeScreen(),
        '/cart': (context) => const CartScreen(),
      },
    );
  }
}