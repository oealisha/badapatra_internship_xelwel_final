//BEFORE JSON
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'login_page.dart';
// import './database/database_connection.dart';

// void main() {
//   runApp(
//     ChangeNotifierProvider(
//       create: (_) => DatabaseConnection()..initialize(), // Optional: init DB
//       child: const MyApp(),
//     ),
//   );
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Nagarik Badapatra',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.blue,
//         visualDensity: VisualDensity.adaptivePlatformDensity,
//       ),
//       home: const LoginPage(),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import './wara_badapatra_table.dart';

// Future<void> saveHeaderData() async {
//   final prefs = await SharedPreferences.getInstance();
//   await prefs.setString('userid', '7');
//   await prefs.setString('orgid', '22');
//   await prefs.setString('org_code', 'Bhanu8');
// }

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();
//   await saveHeaderData();
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Badapatra App',
//       debugShowCheckedModeBanner: false,
//       home: WaraBadapatraTable(),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'login_page.dart'; // Adjust if your login page is in a different folder

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nagarik Wada Patra',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const LoginPage(), // 👈 Always goes to LoginPage
    );
  }
}
