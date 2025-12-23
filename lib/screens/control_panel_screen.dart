import 'package:flutter/material.dart';

class ControlPanelScreen extends StatefulWidget {
  @override
  _ControlPanelScreenState createState() => _ControlPanelScreenState();
}

class _ControlPanelScreenState extends State<ControlPanelScreen> {
  String matStatus = "Idle";

  void startWarmUp() {
    setState(() {
      matStatus = "Warm-Up Mode Started";
    });
  }

  void startRelaxationMode() {
    setState(() {
      matStatus = "Relaxation Mode Started";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Control Panel"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              matStatus,
              style: TextStyle(fontSize: 24),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: startWarmUp,
              child: Text("Start Warm-Up"),
            ),
            ElevatedButton(
              onPressed: startRelaxationMode,
              child: Text("Start Relaxation Mode"),
            ),
          ],
        ),
      ),
    );
  }
}
