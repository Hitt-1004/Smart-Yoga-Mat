import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Smart Yoga Mat'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to Smart Yoga Mat!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            const Text(
              'Connect to your mat and explore features designed for your wellness.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/connection');
              },
              child: const Text('Connect to Mat'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigate to MusicScreen
                Navigator.pushNamed(context, '/music');
              },
              child: const Text('Go to Music Screen'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigate to AnalyticsScreen
                Navigator.pushNamed(context, '/analytics');
              },
              child: const Text('Go to Analytics Screen'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigate to ControlScreen
                Navigator.pushNamed(context, '/control');
              },
              child: const Text('Go to Control Screen'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigate to ProductScreen
                Navigator.pushNamed(context, '/products');
              },
              child: const Text('Go to Product Screen'),
            ),
          ],
        ),
      ),
    );
  }
}
