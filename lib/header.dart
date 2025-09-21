import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:async';

void main() => runApp(MaterialApp(home: HeaderPage()));

class HeaderPage extends StatefulWidget {
  @override
  _HeaderPageState createState() => _HeaderPageState();
}

class _HeaderPageState extends State<HeaderPage> {
  String _timeString = "";
  String _dateString = "";

  @override
  void initState() {
    super.initState();
    _updateTime();
    Timer.periodic(Duration(seconds: 1), (Timer t) => _updateTime());
  }

  void _updateTime() {
    final DateTime now = DateTime.now();
    setState(() {
      _timeString = DateFormat('HH:mm:ss').format(now);
      _dateString = DateFormat('EEEE, dd MMMM yyyy').format(now);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.white),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Top Header Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset('assets/logonepal.png', width: 100, height: 100),
                Column(
                  children: [
                    Text(
                      'भानु नगरपालिका\nनगर कार्यपालिकाको कार्यालय\nतनहुँ\nनागरिक बडापत्र',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(_dateString, style: TextStyle(fontSize: 16)),
                    Text(
                      _timeString,
                      style: TextStyle(fontSize: 16, color: Colors.blueAccent),
                    ),
                  ],
                ),
                Opacity(
                  opacity: 0.8, // Close to info section opacity
                  child: Image.asset('assets/flag1.gif', width: 100, height: 100),
                ),
              ],
            ),
            SizedBox(height: 20),
            // Contact Information Section
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.phone, color: Colors.red),
                SizedBox(width: 8),
                Text('०६५-४४४१०', style: TextStyle(fontSize: 16)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.language, color: Colors.blue),
                SizedBox(width: 8),
                Text('shuklagandakimun.gov.np', style: TextStyle(fontSize: 16)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.email, color: Colors.green),
                SizedBox(width: 8),
                Text('shuklagandaki@gmail.com', style: TextStyle(fontSize: 16)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.phone, color: Colors.purple),
                SizedBox(width: 8),
                Text('०६५-४१४०१८', style: TextStyle(fontSize: 16)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
