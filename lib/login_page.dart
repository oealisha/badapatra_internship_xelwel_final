import 'package:bada_patra_task/components/header_section.dart';
import 'package:bada_patra_task/components/news_broadcast_page.dart';
import 'package:bada_patra_task/components/sidebar_widget.dart';
import 'package:bada_patra_task/grid_button.dart';
//import 'package:bada_patra_task/header.dart';
import 'package:bada_patra_task/wara_badapatra_table.dart';
import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import './home_page.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../config.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import './database/local_database.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  bool _isHovering = false;
  bool _isLoading = false;
  bool _isPasswordVisible = false; // Password visibility toggle

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showError(String message) {
    showDialog(
      context: context,
      builder:
          (_) => AlertDialog(
            title: const Text('Login Error'),
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
    );
  }

  void _login() async {
    if (_formKey.currentState?.validate() ?? false) {
      var connectivityResult = await Connectivity().checkConnectivity();
      if (connectivityResult == ConnectivityResult.none) {
        _showError('No internet connection. Please check your network.');
        return;
      }

      setState(() => _isLoading = true);
      final url = Uri.parse('$baseUrl/api/v1/login');

      try {
        final response = await http.post(
          url,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'email': _usernameController.text.trim(),
            'password': _passwordController.text.trim(),
          }),
        );

        print('Response status: ${response.statusCode}');
        print('Response body: ${response.body}');

        final jsonResponse = jsonDecode(response.body);

        if (response.statusCode == 200 && jsonResponse['status'] == 'success') {
          // Store auth token
          if (jsonResponse['token'] != null) {
            await _secureStorage.write(
              key: 'auth_token',
              value: jsonResponse['token'],
            );
          }

          // Store userid and orgid
          final userInfo = jsonResponse['user_info'];
          if (userInfo != null) {
            await _secureStorage.write(
              key: 'userid',
              value: userInfo['userid'].toString(),
            );
            await _secureStorage.write(
              key: 'orgid',
              value: userInfo['orgid'].toString(),
            );
          }

          //NAVIGATION:
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HeaderSection()),
          );
        } else {
          _showError(jsonResponse['message'] ?? 'Login failed. Try again.');
        }
      } catch (e) {
        print('Login error: $e');
        _showError('An error occurred. Please try again later.');
      } finally {
        setState(() => _isLoading = false);
      }
    }
  }

  Widget _buildLoginForm() {
    return Form(
      key: _formKey,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),
            Center(
              child: Column(
                children: [
                  Image.asset(
                    'assets/images/flag1.gif',
                    height: 80,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.flag,
                        size: 80,
                        color: Colors.grey,
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'नागरिक वडापत्र',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            const Center(
              child: Text(
                'Login',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Sign in to your account.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 32),

            const Text(
              'Username | Email',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextFormField(
              controller: _usernameController,
              decoration: InputDecoration(
                hintText: 'employee',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              validator:
                  (value) =>
                      value == null || value.isEmpty
                          ? 'Please enter your username or email'
                          : null,
            ),

            const SizedBox(height: 20),
            const Text(
              'Password',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // Password field with eye toggle
            TextFormField(
              controller: _passwordController,
              obscureText: !_isPasswordVisible, // false = show, true = hide
              decoration: InputDecoration(
                hintText: '........',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                suffixIcon: IconButton(
                  icon: Icon(
                    _isPasswordVisible
                        ? Icons
                            .visibility // eye open = password visible
                        : Icons.visibility_off, // eye closed = password hidden
                  ),
                  onPressed: () {
                    setState(() {
                      _isPasswordVisible = !_isPasswordVisible;
                    });
                  },
                ),
              ),
              validator:
                  (value) =>
                      value == null || value.isEmpty
                          ? 'Please enter your password'
                          : null,
            ),

            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                child: const Text(
                  'Forgot password? Click here to reset.',
                  style: TextStyle(color: Colors.blue),
                ),
              ),
            ),

            const SizedBox(height: 24),
            MouseRegion(
              onEnter: (_) => setState(() => _isHovering = true),
              onExit: (_) => setState(() => _isHovering = false),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  boxShadow:
                      _isHovering
                          ? [
                            BoxShadow(
                              color: Colors.blue.withOpacity(0.4),
                              blurRadius: 10,
                              offset: const Offset(0, 4),
                            ),
                          ]
                          : [],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _login,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Colors.blue,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child:
                        _isLoading
                            ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                color: Colors.white,
                                strokeWidth: 2,
                              ),
                            )
                            : const Text('Login'),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),
            const Divider(),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                'Tech Support: +977-9707379820',
                style: TextStyle(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Copyright ©Xelwell Innovation Pvt. Ltd. 2018-2025',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: _buildLoginForm(),
        ),
      ),
    );
  }
}

//LOGIN PAGE WITH API AND SQLITE: USING SHARED PREFERENCES

// import 'package:flutter/material.dart';
// import 'package:connectivity_plus/connectivity_plus.dart';
// import './home_page.dart' as home; // Aliased to avoid Service conflict
// import 'package:http/http.dart' as http;
// import 'dart:convert';
// import '../config.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../database/local_database.dart';
// import './badapatra_table.dart';
// import './models/tablemodel.dart' as model; // Aliased for correct Service usage
// import 'wara_badapatra_table.dart';

// class LoginPage extends StatefulWidget {
//   const LoginPage({super.key});

//   @override
//   State<LoginPage> createState() => _LoginPageState();
// }

// class _LoginPageState extends State<LoginPage> {
//   final _formKey = GlobalKey<FormState>();
//   final _usernameController = TextEditingController();
//   final _passwordController = TextEditingController();

//   bool _isHovering = false;
//   bool _isLoading = false;

//   @override
//   void dispose() {
//     _usernameController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }

//   void _showError(String message) {
//     showDialog(
//       context: context,
//       builder:
//           (_) => AlertDialog(
//             title: const Text('Login Error'),
//             content: Text(message),
//             actions: [
//               TextButton(
//                 onPressed: () => Navigator.pop(context),
//                 child: const Text('OK'),
//               ),
//             ],
//           ),
//     );
//   }

//   void _showSuccess(String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(message), backgroundColor: Colors.green),
//     );
//   }

//   Future<void> _login() async {
//     if (_formKey.currentState?.validate() ?? false) {
//       var connectivityResult = await Connectivity().checkConnectivity();
//       if (connectivityResult == ConnectivityResult.none) {
//         _showError('No internet connection. Please check your network.');
//         return;
//       }

//       setState(() => _isLoading = true);
//       final url = Uri.parse('$baseUrl/api/v1/login');

//       try {
//         final response = await http.post(
//           url,
//           headers: {'Content-Type': 'application/json'},
//           body: jsonEncode({
//             'email': _usernameController.text.trim(),
//             'password': _passwordController.text.trim(),
//           }),
//         );

//         final jsonResponse = jsonDecode(response.body);

//         if (response.statusCode == 200 && jsonResponse['status'] == 'success') {
//           final prefs = await SharedPreferences.getInstance();
//           await prefs.setString('email', _usernameController.text.trim());
//           await prefs.setString('password', _passwordController.text.trim());

//           final userInfo = jsonResponse['user_info'];
//           String? userId, orgId;
//           if (userInfo != null) {
//             userId = userInfo['userid'].toString();
//             orgId = userInfo['orgid'].toString();
//           }

//           if (jsonResponse['badapatradata'] != null) {
//             try {
//               await LocalDatabase.saveServices(jsonResponse['badapatradata']);
//               _showSuccess(
//                 'Successfully saved ${jsonResponse['badapatradata'].length} services locally',
//               );
//             } catch (e) {
//               _showError(
//                 'Failed to save data offline. Please check your storage.',
//               );
//               return;
//             }
//           }

//           if (userId != null && orgId != null) {
//             await _sendHeaderProtectedRequest(userId, orgId);
//           }

//           if (mounted) {
//             final services =
//                 (jsonResponse['badapatradata'] as List)
//                     .map((e) => model.Service.fromJson(e)) // ✅ Corrected usage
//                     .toList();

//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(builder: (context) => WaraBadapatraTable()),
//             );
//           }
//         } else {
//           _showError(
//             jsonResponse['message'] ?? 'Login failed. Please try again.',
//           );
//         }
//       } catch (e) {
//         _showError('An error occurred. Please try again later.');
//       } finally {
//         if (mounted) setState(() => _isLoading = false);
//       }
//     }
//   }

//   Future<void> _sendHeaderProtectedRequest(String userId, String orgId) async {
//     final url = Uri.parse(
//       'http://digitalbadapatra.com/api/v1/get_wara_badapatra',
//     );
//     try {
//       final response = await http.post(
//         url,
//         headers: {
//           'Content-Type': 'application/json',
//           'userid': userId,
//           'orgid': orgId,
//         },
//         body: jsonEncode({'userid': userId, 'orgid': orgId}),
//       );
//       debugPrint('Header-protected API status: ${response.statusCode}');
//       debugPrint('Header-protected API response: ${response.body}');
//     } catch (e) {
//       debugPrint('Header request error: $e');
//     }
//   }

//   Widget _buildLoginForm() {
//     return Form(
//       key: _formKey,
//       child: ConstrainedBox(
//         constraints: const BoxConstraints(maxWidth: 400),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 40),
//             Center(
//               child: Column(
//                 children: [
//                   Image.asset(
//                     'assets/images/flag1.gif',
//                     height: 80,
//                     errorBuilder:
//                         (_, __, ___) => const Icon(
//                           Icons.flag,
//                           size: 80,
//                           color: Colors.grey,
//                         ),
//                   ),
//                   const SizedBox(height: 12),
//                   const Text(
//                     'नागरिक वडापत्र',
//                     style: TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.black87,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             const SizedBox(height: 40),
//             const Center(
//               child: Text(
//                 'Login',
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//               ),
//             ),
//             const Center(
//               child: Text(
//                 'Sign in to your account.',
//                 style: TextStyle(fontSize: 16, color: Colors.grey),
//               ),
//             ),
//             const SizedBox(height: 32),
//             const Text(
//               'Username | Email',
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             TextFormField(
//               controller: _usernameController,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               validator:
//                   (value) =>
//                       (value == null || value.isEmpty)
//                           ? 'Please enter your username or email'
//                           : null,
//             ),
//             const SizedBox(height: 20),
//             const Text(
//               'Password',
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             TextFormField(
//               controller: _passwordController,
//               obscureText: true,
//               decoration: InputDecoration(
//                 border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//               ),
//               validator:
//                   (value) =>
//                       (value == null || value.isEmpty)
//                           ? 'Please enter your password'
//                           : null,
//             ),
//             const SizedBox(height: 8),
//             Align(
//               alignment: Alignment.centerRight,
//               child: TextButton(
//                 onPressed: () {},
//                 child: const Text(
//                   'Forgot password? Click here to reset.',
//                   style: TextStyle(color: Colors.blue),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 24),
//             MouseRegion(
//               onEnter: (_) => setState(() => _isHovering = true),
//               onExit: (_) => setState(() => _isHovering = false),
//               child: AnimatedContainer(
//                 duration: const Duration(milliseconds: 200),
//                 decoration: BoxDecoration(
//                   boxShadow:
//                       _isHovering
//                           ? [
//                             BoxShadow(
//                               color: Colors.blue.withOpacity(0.4),
//                               blurRadius: 10,
//                               offset: Offset(0, 4),
//                             ),
//                           ]
//                           : [],
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: _isLoading ? null : _login,
//                     style: ElevatedButton.styleFrom(
//                       padding: const EdgeInsets.symmetric(vertical: 16),
//                       backgroundColor: Colors.blue,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                     ),
//                     child:
//                         _isLoading
//                             ? const SizedBox(
//                               height: 20,
//                               width: 20,
//                               child: CircularProgressIndicator(
//                                 color: Colors.white,
//                                 strokeWidth: 2,
//                               ),
//                             )
//                             : const Text('Login'),
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(height: 40),
//             const Divider(),
//             const SizedBox(height: 16),
//             const Center(
//               child: Text(
//                 'Tech Support: +977-9707379820',
//                 style: TextStyle(color: Colors.grey),
//               ),
//             ),
//             const SizedBox(height: 8),
//             const Center(
//               child: Text(
//                 'Copyright ©Xelwell Innovation Pvt. Ltd. 2018-2025',
//                 style: TextStyle(color: Colors.grey, fontSize: 12),
//               ),
//             ),
//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
//           child: _buildLoginForm(),
//         ),
//       ),
//     );
//   }
// }
