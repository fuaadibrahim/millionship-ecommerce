import 'package:flutter/material.dart';
import 'package:million_ship/viewmodel/home_view_model.dart';
import 'package:provider/provider.dart';

import 'home_screen.dart';
import 'cart_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => HomeViewModel(),
        ),
        ChangeNotifierProvider(
          create: (_) => CartProvider(),
        ),
      ],
      child: MaterialApp(
        title: 'Million Ship',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: const Color(0xFFF5F1E8),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFFF5F1E8),
            elevation: 0,
            iconTheme: IconThemeData(color: Color(0xFF6B5D4F)),
            titleTextStyle: TextStyle(
              color: Color(0xFF6B5D4F),
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        home:  HomeScreen(),
      ),
    );
  }
}
