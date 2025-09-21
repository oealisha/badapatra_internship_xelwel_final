// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:shared_preferences/shared_preferences.dart';
// import './api_service.dart';

// class ApiService {
//   static Future<List<Service>> fetchWaraBadapatra() async {
//     try {
//       final prefs = await SharedPreferences.getInstance();
//       final userid = prefs.getString('userid') ?? '';
//       final orgid = prefs.getString('orgid') ?? '';
//       final orgCode = prefs.getString('org_code') ?? '';

//       print('Sending Headers: userid=$userid, orgid=$orgid, org_code=$orgCode');

//       final response = await http.post(
//         Uri.parse('http://digitalbadapatra.com/api/v1/get_wara_badapatra'),
//         headers: {'userid': userid, 'orgid': orgid, 'org_code': orgCode},
//       );

//       print('Status Code: ${response.statusCode}');
//       print('Response Body: ${response.body}');

//       if (response.statusCode == 200) {
//         final decoded = jsonDecode(response.body);

//         if (decoded is! List) {
//           throw Exception('API response is not a valid list');
//         }

//         return decoded.map<Service>((json) => Service.fromJson(json)).toList();
//       } else {
//         throw Exception('Failed to load service: HTTP ${response.statusCode}');
//       }
//     } catch (e) {
//       print('EXCEPTION: $e');
//       throw Exception('Failed to load service: $e');
//     }
//   }
// }
