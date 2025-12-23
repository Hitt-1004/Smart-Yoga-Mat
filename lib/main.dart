import 'package:flutter/material.dart';
import 'package:smart_yoga_mat_app/database/db_helper.dart';
import 'package:smart_yoga_mat_app/models/prod.dart';
import 'package:smart_yoga_mat_app/screens/conn_screen.dart';
import 'package:smart_yoga_mat_app/screens/control_panel_screen.dart';
import 'package:smart_yoga_mat_app/screens/music_screen.dart';
import 'package:smart_yoga_mat_app/screens/ota_update_screen.dart';
import 'package:smart_yoga_mat_app/screens/prod_showcase_screen.dart';
import 'screens/home_screen.dart';
import 'screens/analytics_screen.dart';

void main() {
  runApp(const MyApp());
  addInitialData();
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Yoga Mat',
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/connection': (context) => ConnectionScreen(),
        '/control': (context) => ControlPanelScreen(),
        '/music': (context) => const MusicScreen(),
        '/products': (context) => const ProductShowcaseScreen(),
        '/ota': (context) => const OtaUpdateScreen(),
        '/analytics': (context) => const AnalyticsScreen(),
      },
    );
  }
}

void addInitialData() async {
  // Example products
  Product product1 = Product(
    id: 1, // Unique ID for the product
    title: 'Yoga Mat',
    description: 'A comfortable yoga mat for your practice.',
    imageUrl: 'assets/images/yoga_mat.png', // Replace with your image URL
  );

  Product product2 = Product(
    id: 2,
    title: 'Smart Water Bottle',
    description: 'A water bottle that tracks your hydration levels.',
    imageUrl: 'assets/images/water_bottle.png',
  );

  Product product3 = Product(
    id: 3,
    title: 'Meditation Cushion',
    description: 'A cushion designed for long meditation sessions.',
    imageUrl: 'assets/images/meditation_cushion.png',
  );

  // Insert products into the database
  await DatabaseHelper.instance.insertProduct(product1);
  await DatabaseHelper.instance.insertProduct(product2);
  await DatabaseHelper.instance.insertProduct(product3);

  print("Initial data added successfully!");
}
