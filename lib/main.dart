import 'package:flutter/material.dart';
import 'package:flutter_application_abizar_8/pages/home_pages.dart';
import 'package:flutter_application_abizar_8/providers/favorite_provider.dart';
import 'package:flutter_application_abizar_8/providers/product_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (_) => ProductProvider()),
      ChangeNotifierProvider(create: (_) => FavoriteProvider()),
    ],
    child: const MyApp(),
    )
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Product Catalog",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
        useMaterial3: true,
      ),
      home: const HomePages(),
    );
  }
}

