import 'package:flutter/material.dart';
import 'package:flutter_bluetooth_serial/flutter_bluetooth_serial.dart';
import 'package:wifi_iot/wifi_iot.dart';

class ConnectionScreen extends StatefulWidget {
  const ConnectionScreen({Key? key}) : super(key: key);

  @override
  State<ConnectionScreen> createState() => _ConnectionScreenState();
}

class _ConnectionScreenState extends State<ConnectionScreen> {
  bool isBluetoothConnected = false;
  bool isWifiConnected = false;

  // Bluetooth setup
  Future<void> connectToBluetooth() async {
    try {
      BluetoothState state = await FlutterBluetoothSerial.instance.state;
      if (state == BluetoothState.STATE_OFF) {
        await FlutterBluetoothSerial.instance.requestEnable();
      }

      // Discover and connect to a device
      final List<BluetoothDiscoveryResult> devices = [];
      await for (final result in FlutterBluetoothSerial.instance.startDiscovery()) {
        devices.add(result);
      }

      // For simplicity, attempt to connect to the first discovered device
      if (devices.isNotEmpty) {
        final BluetoothDevice device = devices.first.device; // This is the correct device object

        // Pass the whole device object to the connect method
        await FlutterBluetoothSerial.instance.connect(device).then((_) {
          setState(() {
            isBluetoothConnected = true;
          });
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Connected to ${device.name} via Bluetooth')),
          );
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No Bluetooth devices found')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Bluetooth connection failed: $e')),
      );
    }
  }

  void disconnectFromBluetooth() {
    FlutterBluetoothSerial.instance.disconnect();
    setState(() {
      isBluetoothConnected = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Disconnected from Bluetooth device')),
    );
  }

  // Wi-Fi setup
  Future<void> connectToWifi() async {
    try {
      // Add Wi-Fi connection logic here (e.g., connect to a specific SSID)
      const ssid = 'YogaMatWiFi';
      const password = 'password123';

      bool success = await WiFiForIoTPlugin.connect(
        ssid,
        password: password,
        joinOnce: true,
      );

      if (success) {
        setState(() {
          isWifiConnected = true;
        });
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Connected to Yoga Mat via Wi-Fi')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Wi-Fi connection failed')),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Wi-Fi connection failed: $e')),
      );
    }
  }

  void disconnectFromWifi() {
    WiFiForIoTPlugin.disconnect();
    setState(() {
      isWifiConnected = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Disconnected from Wi-Fi')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Connect to Mat'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Choose a connection method:',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: isBluetoothConnected
                  ? disconnectFromBluetooth
                  : connectToBluetooth,
              child: Text(
                  isBluetoothConnected ? 'Disconnect Bluetooth' : 'Connect via Bluetooth'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed:
                  isWifiConnected ? disconnectFromWifi : connectToWifi,
              child: Text(
                  isWifiConnected ? 'Disconnect Wi-Fi' : 'Connect via Wi-Fi'),
            ),
            const SizedBox(height: 40),
            Text(
              isBluetoothConnected
                  ? 'Status: Connected via Bluetooth'
                  : isWifiConnected
                      ? 'Status: Connected via Wi-Fi'
                      : 'Status: Not Connected',
              style: const TextStyle(fontSize: 16, color: Colors.blueGrey),
            ),
          ],
        ),
      ),
    );
  }
}
