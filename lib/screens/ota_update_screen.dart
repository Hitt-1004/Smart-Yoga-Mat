import 'package:flutter/material.dart';

class OtaUpdateScreen extends StatelessWidget {
  const OtaUpdateScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Check for Updates')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Check for updates and perform the update
          },
          child: const Text('Check for Update'),
        ),
      ),
    );
  }
}
