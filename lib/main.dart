import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Theme
import '/theme/theme.dart';

// Pages
import '/pages/intro_page.dart';
import '/pages/shop_page.dart';
import '/pages/cart_page.dart';

// Models
import 'models/shop.dart';

void main() async {
  runApp(
    ChangeNotifierProvider(create: (context) => Shop(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const IntroPage(),
      theme: lightMode,
      darkTheme: darkMode,
      routes: {
        '/intro': (context) => const IntroPage(),
        '/shop': (context) => const ShopPage(),
        '/cart': (context) => const CartPage(),
      },
    );
  }
}
