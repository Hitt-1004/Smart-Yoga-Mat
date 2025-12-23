import 'package:flutter/material.dart';
import 'package:smart_yoga_mat_app/database/db_helper.dart';

class AnalyticsScreen extends StatefulWidget {
  const AnalyticsScreen({Key? key}) : super(key: key);

  @override
  _AnalyticsScreenState createState() => _AnalyticsScreenState();
}

class _AnalyticsScreenState extends State<AnalyticsScreen> {
  int sessionCount = 0;
  String functionUsed = '';

  @override
  void initState() {
    super.initState();
    _loadAnalytics();
  }

  Future<void> _loadAnalytics() async {
    final dbHelper = DatabaseHelper.instance;
    final analytics = await dbHelper.queryAnalytics();
    if (analytics != null) {
      setState(() {
        sessionCount = analytics['session_count'];
        functionUsed = analytics['function_used'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Analytics Overview')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Total Yoga Sessions: $sessionCount', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Text('Most Used Function: $functionUsed', style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
